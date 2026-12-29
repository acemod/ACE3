#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Plays the sound of a conversation and shows its text. It continues when the phone is put away.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: ID <NUMBER>
 * 3: Name or number of the other side <STRING>
 * 4: Sound <STRING>
 * 5: Text <STRING>
 * 6: The player has called <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone_1", 1, "HQ", "", "Hello", false] call ace_phone_fnc_handleConversation
 *
 * Public: No
 */

params ["_unit", "_device", "_id", "_other", "_sound", "_text", "_isOutgoing", ["_voice", []]];
TRACE_4("params",_unit,_device,_id,_sound);

private _isOpen = GVAR(device) == _device;

// The unit or phone was changed or the player has hung up in the meantime
if (
    _unit != ACE_player ||
    {!(_device in GVAR(carried))} ||
    {_isOutgoing && {!_isOpen || {GVAR(state) != STATE_CALLING} || {GVAR(input) != _other}}}
) exitWith {
    [QGVAR(endConversation), [_id, false]] call CBA_fnc_serverEvent;
};

[false] call FUNC(hangUp); // Another phone

private _soundID = -1;

if (_sound != "") then {
    if !(isClass (missionConfigFile >> "CfgSounds" >> _sound) || {isClass (configFile >> "CfgSounds" >> _sound)}) then {
        _sound = _sound trim ["\", 1];

        if (!fileExists _sound) then {
            WARNING_1("Sound [%1] doesn't exist",_sound);
        };

        // Files of the mission need the complete path. With a leading backslash only addons are searched
        if (fileExists _sound && {!fileExists ("\" + _sound)}) then {
            _sound = getMissionPath _sound;
        };
    };

    _soundID = playSoundUI [_sound, 1];
};

private _lines = [[toArray _text, TEXT_COLUMNS] call FUNC(wrapText), []] select (_text == "");
GVAR(conversation) = [_device, _id, _other, _soundID, CBA_missionTime, _lines, _unit, _voice select [0, 2]];

if (_isOpen) then {
    stopSound GVAR(sound); // Dial tone
    call FUNC(goIdle);
    GVAR(state) = STATE_TALKING;
    call FUNC(updateDisplay);
};

[LINKFUNC(updateConversation), _id, CONVERSATION_INTERVAL] call CBA_fnc_waitAndExecute;

// Call with another player
if (_voice isNotEqualTo []) then {
    _voice params ["_system", "_linkID", "_partner", "_quality"];

    [_linkID, _partner, _quality] call ((GVAR(voiceSystems) get _system) get "onStart");
};
