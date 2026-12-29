#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#include "initSettings.inc.sqf"

// Areas in which phones can't detonate explosives [area, source, has a source], the server could have sent them already
if (isNil QGVAR(blockedAreas)) then {
    GVAR(blockedAreas) = [];
};

// Connect players for calls, the one with the highest priority that both can use is taken. See the phone framework in the wiki
GVAR(voiceSystems) = createHashMap; // Class name -> HashMap with "priority" and the code from the config
GVAR(voiceOrder) = []; // Class names
{
    {
        private _config = _x;
        private _system = createHashMapFromArray [["priority", getNumber (_config >> "priority")]];

        {
            _system set [_x, compile getText (_config >> _x)];
        } forEach ["condition", "getRoom", "onStart", "onUpdate", "onStop", "onServerStart", "onServerUpdate", "onServerStop"];

        GVAR(voiceSystems) set [configName _config, _system];
        GVAR(voiceOrder) pushBackUnique configName _config;
    } forEach ("true" configClasses (_x >> "ACE_Phone_VoiceSystems"));
} forEach [configFile, missionConfigFile];
GVAR(voiceOrder) = [GVAR(voiceOrder), [], {(GVAR(voiceSystems) get _x) get "priority"}, "DESCEND"] call BIS_fnc_sortBy;

if (isServer) then {
    // Number -> HashMap with "device", "unit" (got it as their own phone), "holder" (had it last), "isOn", "reception" (bars), "nextPing" (mission time), "log",
    // "number", "messages", "contacts", "explosives" [name, number] and "owner" (UID of the player whose personal contacts it uses)
    GVAR(sims) = createHashMap;
    GVAR(deviceNumbers) = createHashMap; // Device class -> number
    GVAR(blockedDevices) = createHashMap; // Device class -> copy of the HashMap from when the number was moved to another phone
    GVAR(personalNumbers) = createHashMap; // UID -> number
    GVAR(foreignDevices) = createHashMap; // Device classes that somebody has brought along from another mission
    GVAR(services) = createHashMap; // Number -> HashMap with "code", "condition", "args", "trigger", "keyword", "uses", "cooldown", "nextUse" (mission time) and "reply"
    GVAR(phoneTasks) = []; // Code of modules for phones that are not ready yet, see FUNC(forEachPhone)
    GVAR(receptionAreas) = createHashMap; // ID -> [area, bars, blocks explosives, source, has a source]
    GVAR(receptionAreaCount) = 0;
    GVAR(missionCalls) = createHashMap; // ID, also used in GVAR(calls) -> HashMap, see FUNC(callPhone)
    GVAR(missionCallCount) = 0;
    GVAR(conversations) = createHashMap; // Number -> [ID, unit, other side, code for the end, arguments]
    GVAR(voiceLinks) = createHashMap; // ID of a conversation between players -> HashMap with "system", "linkID", "units", "numbers" and "qualities"
    GVAR(voiceRooms) = createHashMap; // Owner ID of a client -> HashMap: class name of the voice system -> room
    GVAR(calls) = createHashMap; // Net ID of the caller or ID of a mission call -> [call ID, number of the caller, called number, is silenced, can be answered, mission time of the next ringing (only calls of players)]
    GVAR(pending) = createHashMap; // Number -> [mission time of the next delivery, messages on their way, see FUNC(queueMessage)]
    GVAR(transmissions) = createHashMap; // Number -> unit that carries the phone, only while it transmits
    GVAR(shortTransmissions) = createHashMap; // Number -> mission time of the end
    GVAR(explosiveCalls) = createHashMap; // Number of the caller -> [unit, mission time from which on ACE Explosives knows if it is still calling]
    GVAR(lastPingInterval) = -1;
    GVAR(callCount) = 0;
    GVAR(messageCount) = 0;
    GVAR(isSaving) = false;
    // Continues in the next mission, so that phones in loadouts from this one don't have the same class as a phone in use
    GVAR(deviceCount) = profileNamespace getVariable [QGVAR(deviceCount), floor random PHONE_MAX_DEVICES];
};

if (hasInterface) then {
    GVAR(carried) = createHashMap; // Device class -> [number (empty if the SIM card is blocked), log, messages, contacts, is own phone, is switched on, reception, explosives], only for phones the player carries
    GVAR(unread) = createHashMap; // Device class -> callers of the missed calls that were not looked at
    GVAR(ringing) = createHashMap; // Device class -> IDs of the looped sounds this client plays for it
    GVAR(incoming) = createHashMap; // Device class -> [number of the caller, ID of the ringing, can be answered]
    GVAR(conversation) = []; // [device class, ID, other side, sound ID, mission time of the start, lines of the text, unit, [class name of the voice system, link ID] or []]
    GVAR(ownVoiceRooms) = createHashMap; // Class name of the voice system -> room
    GVAR(ringingStopped) = createHashMap; // Device class -> ID of the newest ringing that has ended
    GVAR(requestTimeout) = -1; // Mission time until which no new request is sent
    GVAR(arsenalOpen) = false; // Vanilla arsenal
    GVAR(arsenalUnit) = objNull;
    GVAR(arsenalPhones) = [];
    GVAR(waitForArsenal) = false;

    GVAR(device) = "";
    GVAR(lastDevice) = ""; // Opened last, also if it is not carried anymore
    GVAR(caller) = objNull; // Unit that started the last call
    GVAR(state) = STATE_IDLE;
    GVAR(input) = "";
    GVAR(index) = 0;
    GVAR(entries) = []; // Entries of the open list [title, number, details, message ID, symbol], options [name, option] or the menu [name, list]
    GVAR(list) = ""; // Open list
    GVAR(history) = []; // Screens to go back to
    GVAR(target) = ["", -1]; // Number and message ID the options are for
    GVAR(lines) = []; // Lines of the open message
    GVAR(text) = []; // Character codes of the text that is being written
    GVAR(textMode) = 0;
    GVAR(isContact) = false; // Writing the name of a contact instead of a message
    GVAR(recipient) = ""; // Number the message or contact is for
    GVAR(draft) = ["", []]; // Recipient and text of the last message that was not sent
    GVAR(sending) = [];
    GVAR(tap) = []; // Key, character and time of the last press, while the same key would change the character
    GVAR(holdID) = 0;
    GVAR(holdInput) = INPUT_MOUSE; // DIK code or mouse, whichever was pressed last
    GVAR(heldArrow) = ""; // "up" or "down" on the start screen, until it is released or changes the volume
    GVAR(mouse) = [false, -1]; // Left button is down, frame in which that changed
    GVAR(result) = "";
    GVAR(subject) = ""; // Name or number a call, a message or a result is about
    GVAR(sound) = -1;
    GVAR(keysDown) = [];
    GVAR(clearState) = ""; // State in which the last key was pressed

    GVAR(app) = ""; // Open application
    GVAR(apps) = createHashMap; // Class name -> HashMap with "name", "directionKeys" and the code from the config
    GVAR(appOrder) = []; // Class names
    {
        {
            private _config = _x;
            private _app = createHashMapFromArray [
                ["name", getText (_config >> "displayName")],
                ["directionKeys", getNumber (_config >> "directionKeys") == 1]
            ];

            {
                _x params ["_property", "_default"];

                private _code = getText (_config >> _property);
                _app set [_property, compile ([_code, _default] select (_code == ""))];
            } forEach [["condition", "true"], ["detail", "''"], ["onOpen", ""], ["onKey", "false"], ["onDraw", "[]"], ["onClose", ""]];

            GVAR(apps) set [configName _config, _app];
            GVAR(appOrder) pushBackUnique configName _config;
        } forEach ("true" configClasses (_x >> "ACE_Phone_Apps"));
    } forEach [configFile, missionConfigFile];

    GVAR(alarms) = createHashMap; // Device class -> [day, minute] of the mission, see FUNC(getDate)
    GVAR(timers) = createHashMap; // Device class -> mission time
    call FUNC(loadRealAlarm);
    GVAR(dueAlarms) = createHashMap; // Device class -> [title, time, ID, sound file or ""], until the player confirms it
    GVAR(alarmID) = 0;

    GVAR(snake) = []; // Cells from head to tail
    GVAR(snakeState) = SNAKE_OVER;
    GVAR(snakeDirection) = [1, 0];
    GVAR(snakeTurns) = []; // Directions of the next steps
    GVAR(snakeFood) = -1; // Cell
    GVAR(snakeID) = 0; // Increases when a game starts or continues, so that older steps are ignored
    GVAR(snakeBest) = SAVED_SNAKE_BEST;

    #include "initKeys.inc.sqf"
    #include "initText.inc.sqf"

    call FUNC(loadContacts);

    GVAR(ringtones) = ("true" configClasses (configFile >> "ACE_Phone_Ringtones")) apply {configName _x};
    (profileNamespace getVariable [QGVAR(alertSettings), []]) params [["_ringtone", "", [""]], ["_volume", 3, [0]]];
    GVAR(alertSettings) = [
        [GVAR(ringtones) select 0, _ringtone] select (_ringtone in GVAR(ringtones)),
        VOLUME_SILENT max round _volume min VOLUME_MAX
    ];
};

ADDON = true;
