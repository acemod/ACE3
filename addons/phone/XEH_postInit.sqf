#include "script_component.hpp"

[LINKFUNC(canDetonate)] call EFUNC(explosives,addDetonateHandler);

if (isServer) then {
    [QGVAR(requestDevice), LINKFUNC(requestDevice)] call CBA_fnc_addEventHandler;
    [QGVAR(dial), LINKFUNC(dial)] call CBA_fnc_addEventHandler;
    [QGVAR(hangUp), {
        params ["_unit"];

        [netId _unit] call FUNC(endCall);
    }] call CBA_fnc_addEventHandler;
    // Calls that have been silenced don't ring again, but new ones do
    [QGVAR(silence), {
        params ["_device"];

        private _number = GVAR(deviceNumbers) getOrDefault [_device, ""];

        {
            if ((_x select 2) == _number) then {
                _x set [3, true];
            };
        } forEach (values GVAR(calls));
    }] call CBA_fnc_addEventHandler;
    [QGVAR(requestPower), {
        params ["_device", "_isOn"];

        if (_device in GVAR(blockedDevices)) exitWith {
            (GVAR(blockedDevices) get _device) set ["isOn", _isOn];
            [QGVAR(power), [_device, _isOn]] call CBA_fnc_globalEvent;
        };

        [GVAR(deviceNumbers) getOrDefault [_device, ""], _isOn] call FUNC(setPower);
    }] call CBA_fnc_addEventHandler;
    [QGVAR(submitMessage), LINKFUNC(submitMessage)] call CBA_fnc_addEventHandler;
    [QGVAR(readMessage), {
        params ["_device", "_id"];

        private _messages = ([_device] call FUNC(getSim)) getOrDefault ["messages", []];
        private _index = _messages findIf {(_x select 0) == _id};

        if (_index != -1) then {
            (_messages select _index) set [4, MESSAGE_READ];
        };
    }] call CBA_fnc_addEventHandler;
    [QGVAR(deleteMessage), {
        params ["_device", "_id"];

        private _messages = ([_device] call FUNC(getSim)) getOrDefault ["messages", []];
        _messages deleteAt (_messages findIf {(_x select 0) == _id});
    }] call CBA_fnc_addEventHandler;
    [QGVAR(setContact), {
        params ["_unit", "_device", "_name", "_number", "_onCard"];

        if (_device in GVAR(deviceNumbers) || {_device in GVAR(blockedDevices)}) then {
            [_device, _name, _number, _onCard && {[_device, _unit] call FUNC(isOwner)}] call FUNC(setContact);
        };
    }] call CBA_fnc_addEventHandler;
    // Replaces everything from the card of the owner, but keeps contacts that are only on the phone
    [QGVAR(uploadContacts), {
        params ["_unit", "_device", "_personal"];

        if !(_device in GVAR(deviceNumbers) && {[_device, _unit] call FUNC(isOwner)}) exitWith {};

        private _sim = GVAR(sims) get (GVAR(deviceNumbers) get _device);
        private _contacts = _personal apply {[_x select 0, _x select 1, true]};

        // Contacts that have been removed from the card stay on the phone, e.g. after loading an older savegame
        private _old = _sim get "contacts";
        private _onPhone = _old select {!(_x select 2)};
        private _numbers = (_contacts + _onPhone) apply {_x select 1};
        _contacts append _onPhone;
        _contacts append ((_old select {!((_x select 1) in _numbers)}) apply {[_x select 0, _x select 1, false]});
        _sim set ["contacts", _contacts];

        [QGVAR(updateContacts), [_device, [_device, _unit] call FUNC(getContacts)], _unit] call CBA_fnc_targetEvent;
    }] call CBA_fnc_addEventHandler;

    // Contacts found in the mission are not saved in the profile
    [QGVAR(takeContact), {
        params ["_device", "_name", "_number"];

        if (_device in GVAR(blockedDevices)) exitWith {
            [_device, _name, _number, false] call FUNC(setContact);
        };

        [GVAR(deviceNumbers) getOrDefault [_device, ""], _name, _number] call FUNC(addContact);
    }] call CBA_fnc_addEventHandler;
    [QGVAR(addExplosives), {
        params ["_device", "_new"];

        private _explosives = ([_device] call FUNC(getSim)) getOrDefault ["explosives", []];

        {
            _explosives pushBackUnique _x;
        } forEach _new;
    }] call CBA_fnc_addEventHandler;
    // Message from Zeus
    [QGVAR(sendMessage), {
        params ["_units", "_text", "_sender", "_player"];

        [QGVAR(messagesSent), [[_units, _text, _sender] call FUNC(sendMessage)], _player] call CBA_fnc_targetEvent;
    }] call CBA_fnc_addEventHandler;
    [QGVAR(ready), LINKFUNC(handlePhoneTasks)] call CBA_fnc_addEventHandler;
    [QGVAR(takePhone), LINKFUNC(takePhone)] call CBA_fnc_addEventHandler;
    [QGVAR(answerCall), LINKFUNC(answerCall)] call CBA_fnc_addEventHandler;
    [QGVAR(endConversation), LINKFUNC(endConversation)] call CBA_fnc_addEventHandler;
    [QGVAR(voiceRooms), {
        params ["_owner", "_rooms"];

        GVAR(voiceRooms) set [_owner, _rooms];
    }] call CBA_fnc_addEventHandler;

    [LINKFUNC(deliverPending), 0] call CBA_fnc_addPerFrameHandler;
    [LINKFUNC(pingNetwork), 1] call CBA_fnc_addPerFrameHandler;
    [LINKFUNC(updateMissionCalls), 0.5] call CBA_fnc_addPerFrameHandler;
    [LINKFUNC(updatePlayerCalls), 0.5] call CBA_fnc_addPerFrameHandler;
    [{
        if (count GVAR(receptionAreas) > 0) then {
            call FUNC(updateReception);
        };
    }, RECEPTION_INTERVAL] call CBA_fnc_addPerFrameHandler;
    [LINKFUNC(updateTransmissions), TRANSMISSION_INTERVAL] call CBA_fnc_addPerFrameHandler;

    // Players request their phones themselves, AI units only get an identity for theirs if the mission has set a number
    {
        private _number = (_x getVariable [QGVAR(number), ""]) call FUNC(sanitizeNumber);

        if (!isPlayer _x && {_number != ""}) then {
            private _phones = (items _x) select {IS_PHONE(_x)};

            // Slots only get their own number, otherwise the player has to get the personal phone later
            if (_phones isNotEqualTo [] && {!(_x in playableUnits) || {!(_number in GVAR(sims)) && {!(_number in GVAR(services))}}}) then {
                private _device = [_x, _phones] call FUNC(assignDevice);

                if (_device != "") then {
                    private _sim = GVAR(sims) get (GVAR(deviceNumbers) get _device);
                    _sim set ["unit", _x];
                    _sim set ["holder", _x];

                    [_x, _phones select 0, _device] call FUNC(swapPhone);
                };
            };
        };
    } forEach allUnits;

    // The personal phone doesn't stay in the slot of a player who has left
    addMissionEventHandler ["HandleDisconnect", {
        params ["_unit", "", "_uid"];

        private _number = GVAR(personalNumbers) getOrDefault [_uid, ""];

        if (_number != "") then {
            private _sim = GVAR(sims) get _number;

            // The player could already be back in another unit
            {
                if ((_sim get _x) == _unit) then {
                    _sim set [_x, objNull];
                };
            } forEach ["unit", "holder"];

            // Corpses keep it, so that it can still be looted
            if (alive _unit) then {
                [_unit, _sim get "device", PHONE_CLASS] call FUNC(swapPhone);
            };
        };

        nil // The unit is handled as usual
    }];
};

if (!hasInterface) exitWith {};

[QGVAR(addContactAction), LINKFUNC(addContactAction)] call CBA_fnc_addEventHandler;
[QGVAR(addTakeAction), LINKFUNC(addTakeAction)] call CBA_fnc_addEventHandler;
[QGVAR(blocked), {
    params ["_device", "_contacts"];

    if !(_device in GVAR(carried)) exitWith {};

    if ((GVAR(conversation) param [0, ""]) == _device) then {
        [false] call FUNC(hangUp);
    };

    private _phone = GVAR(carried) get _device;
    _phone set [0, ""];
    _phone set [3, _contacts];
    _phone set [4, false];
    _phone set [6, 0];

    [_device, ""] call FUNC(renamePhone);

    if (_device == GVAR(device)) then {
        call FUNC(goIdle);
        call FUNC(updateDisplay);
    };
}] call CBA_fnc_addEventHandler;
[QEGVAR(explosives,addToSpeedDial), LINKFUNC(storeExplosives)] call CBA_fnc_addEventHandler;
[QGVAR(addPhone), {
    params ["_unit", "_device"];

    [_unit, _device] call EFUNC(common,addToInventory);
}] call CBA_fnc_addEventHandler;
[QGVAR(conversation), LINKFUNC(handleConversation)] call CBA_fnc_addEventHandler;
[QGVAR(stopConversation), {
    params ["_id"];

    if ((GVAR(conversation) param [1, -1]) == _id) then {
        [false] call FUNC(hangUp);
    };
}] call CBA_fnc_addEventHandler;
[QGVAR(voiceQuality), {
    params ["_linkID", "_quality"];

    (GVAR(conversation) param [7, []]) params [["_system", ""], ["_ownLinkID", ""]];

    if (_ownLinkID == _linkID && {_system != ""}) then {
        [_linkID, _quality] call ((GVAR(voiceSystems) get _system) get "onUpdate");
    };
}] call CBA_fnc_addEventHandler;
[QGVAR(deviceReady), LINKFUNC(handleDeviceReady)] call CBA_fnc_addEventHandler;
[QGVAR(callResult), LINKFUNC(handleCallResult)] call CBA_fnc_addEventHandler;
[QGVAR(incomingCall), {
    params ["_device", "_ringID", "_caller", ["_canAnswer", false]];

    // Has been given away or hung up before this client got to know about the call
    if (!(_device in GVAR(carried)) || {_ringID <= (GVAR(ringingStopped) getOrDefault [_device, -1])}) exitWith {};

    GVAR(incoming) set [_device, [_caller, _ringID, _canAnswer]];

    // An alarm continues after the call
    if (_device in GVAR(dueAlarms)) then {
        [QGVAR(stopRinging), [format ["%1_%2", _device, clientOwner], GVAR(alarmID)]] call CBA_fnc_globalEvent;
    };

    [true, false, _device, _ringID] call FUNC(playAlert);
    call FUNC(updateDisplay);
}] call CBA_fnc_addEventHandler;
[QGVAR(startRinging), LINKFUNC(startRinging)] call CBA_fnc_addEventHandler;
[QGVAR(vibrate), {
    params ["_unit"];

    // The owner has already heard it
    if (_unit != ACE_player) then {
        [_unit] call FUNC(playVibration);
    };
}] call CBA_fnc_addEventHandler;
[QGVAR(stopRinging), LINKFUNC(stopRinging)] call CBA_fnc_addEventHandler;
[QGVAR(missedCall), LINKFUNC(handleMissedCall)] call CBA_fnc_addEventHandler;
[QGVAR(updateLog), {
    params ["_device", "_log"];

    if (_device in GVAR(carried)) then {
        (GVAR(carried) get _device) set [1, _log];
        call FUNC(updateDisplay);
    };
}] call CBA_fnc_addEventHandler;
[QGVAR(power), {
    params ["_device", "_isOn"];

    if !(_device in GVAR(carried)) exitWith {};

    (GVAR(carried) get _device) set [5, _isOn];

    if (!_isOn) then {
        [_device] call FUNC(stopAlarm);
    };

    if (_device == GVAR(device)) then {
        stopSound GVAR(sound);
        [] call FUNC(playKeySound);
        call FUNC(goIdle);
        call FUNC(updateDisplay);
    };
}] call CBA_fnc_addEventHandler;
[QGVAR(updateReception), {
    params ["_device", "_reception"];

    if (_device in GVAR(carried)) then {
        (GVAR(carried) get _device) set [6, _reception];
        call FUNC(updateDisplay);
    };
}] call CBA_fnc_addEventHandler;
[QGVAR(message), LINKFUNC(handleMessage)] call CBA_fnc_addEventHandler;
[QGVAR(messageResult), LINKFUNC(handleMessageResult)] call CBA_fnc_addEventHandler;
[QGVAR(messageDelivered), {
    params ["_device", "_messageID"];

    if !(_device in GVAR(carried)) exitWith {};

    private _messages = (GVAR(carried) get _device) select 2;
    private _index = _messages findIf {(_x select 0) == _messageID};

    if (_index == -1) exitWith {};

    (_messages select _index) set [4, MESSAGE_DELIVERED];

    if (_device == GVAR(device) && {GVAR(state) == STATE_LIST} && {GVAR(list) == LIST_MESSAGES}) then {
        call FUNC(refreshEntries);
        call FUNC(updateDisplay);
    };
}] call CBA_fnc_addEventHandler;
[QGVAR(updateContacts), {
    params ["_device", "_contacts"];

    if (_device in GVAR(carried)) then {
        (GVAR(carried) get _device) set [3, _contacts];

        if (_device == GVAR(device)) then {
            // Keep the selected contact
            private _number = (GVAR(entries) param [GVAR(index), []]) param [1, ""];
            call FUNC(refreshEntries);

            if (GVAR(state) == STATE_LIST && {GVAR(list) in [LIST_CONTACTS, LIST_RECIPIENTS]}) then {
                private _index = GVAR(entries) findIf {(_x select 1) == _number};

                if (_index != -1) then {
                    GVAR(index) = _index;
                };
            };

            call FUNC(updateDisplay);
        };
    };
}] call CBA_fnc_addEventHandler;
[QGVAR(playSound), {playSoundUI _this}] call CBA_fnc_addEventHandler;

// Savegames contain the contacts from back then, saving another one would overwrite newer ones in the profile
addMissionEventHandler ["Loaded", {
    call FUNC(loadContacts);
    GVAR(snakeBest) = SAVED_SNAKE_BEST;
    call FUNC(loadRealAlarm);

    {
        if (_y select 4) then {
            [QGVAR(uploadContacts), [ACE_player, _x, GVAR(contacts)]] call CBA_fnc_serverEvent;
        };
    } forEach GVAR(carried);
}];

[LINKFUNC(checkAlarms), ALARM_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (GVAR(voiceOrder) isNotEqualTo []) then {
    [LINKFUNC(reportVoiceRooms), VOICE_ROOM_INTERVAL] call CBA_fnc_addPerFrameHandler;
};

["loadout", LINKFUNC(handleLoadout), true] call CBA_fnc_addPlayerEventHandler;

["unit", {
    params ["_unit"];

    PHONE_DISPLAY closeDisplay 0;

    // There is no loadout event if the new unit has the same loadout as the old one
    GVAR(carried) = createHashMap;
    GVAR(requestTimeout) = -1;
    _unit call FUNC(handleLoadout);
}] call CBA_fnc_addPlayerEventHandler;

// The vanilla arsenal only knows neutral phones: Only those can be removed there and other missions couldn't use the ones in saved loadouts
// As many phones as are left are given back once the arsenal is closed
[missionNamespace, "arsenalOpened", {
    isNil {
        GVAR(arsenalOpen) = true;
        GVAR(arsenalUnit) = missionNamespace getVariable ["BIS_fnc_arsenal_center", player];
        GVAR(arsenalPhones) = (items GVAR(arsenalUnit)) select {IS_PHONE(_x) && {_x != PHONE_CLASS}};

        {
            [GVAR(arsenalUnit), _x, PHONE_CLASS] call FUNC(swapPhone);
        } forEach GVAR(arsenalPhones);
    };
}] call BIS_fnc_addScriptedEventHandler;

[missionNamespace, "arsenalClosed", {
    isNil {
        {
            [GVAR(arsenalUnit), PHONE_CLASS, _x] call FUNC(swapPhone);
            GVAR(carried) deleteAt _x; // Get the call list again, there could be new calls
        } forEach GVAR(arsenalPhones);

        GVAR(arsenalPhones) = [];
        GVAR(arsenalOpen) = false;
    };
}] call BIS_fnc_addScriptedEventHandler;

// Show the numbers in ACE Arsenal
if (["ace_arsenal"] call EFUNC(common,isModLoaded)) then {
    [QEGVAR(arsenal,rightPanelFilled), {
        params ["_display", "_leftPanelIDC", "_rightPanelIDC"];

        if !(_leftPanelIDC in [2010, 2012, 2014] && {_rightPanelIDC == 38}) exitWith {};

        private _rightPanel = _display displayCtrl 15;

        for "_i" from 0 to (lnbSize _rightPanel select 0) - 1 do {
            private _item = _rightPanel lnbData [_i, 0];

            if (_item in GVAR(carried)) then {
                _rightPanel lnbSetText [[_i, 1], format ["%1: %2", LLSTRING(DisplayName), PHONE_TITLE((GVAR(carried) get _item) select 0)]];
            };
        };
    }] call CBA_fnc_addEventHandler;
};

// Same in the vanilla inventory
private _slots = ["CONTAINER"];
private _icon = QPATHTOEF(explosives,Data\UI\Cellphone_UI.paa);
[
    PHONE_CLASS, _slots, LLSTRING(Open), [], _icon,
    [{(_this select 0) call FUNC(canOpen)}, {(_this select 2) in GVAR(carried)}],
    {
        // The inventory has to be closed first
        [{_this call FUNC(openPhone)}, [_this select 2]] call CBA_fnc_execNextFrame;

        false
    }, false, [], QGVAR(open)
] call CBA_fnc_addItemContextMenuOption;

{
    _x params ["_isOn", "_name"];

    [
        PHONE_CLASS, _slots, _name, [], _icon,
        [{true}, {
            params ["", "", "_item", "", "_isOn"];

            _item in GVAR(carried) && {IS_ON(_item) isNotEqualTo _isOn}
        }],
        {
            params ["", "", "_item", "", "_isOn"];

            [QGVAR(requestPower), [_item, _isOn]] call CBA_fnc_serverEvent;

            false
        }, false, _isOn, format [QGVAR(power_%1), _isOn]
    ] call CBA_fnc_addItemContextMenuOption;
} forEach [[true, LLSTRING(SwitchOn)], [false, LLSTRING(SwitchOff)]];

// Put the phone away when the player can't use it anymore
private _fnc_close = {
    params ["_unit", "_state"];

    if (_state && {_unit == ACE_player}) then {
        PHONE_DISPLAY closeDisplay 0;
    };
};
["ace_unconscious", _fnc_close] call CBA_fnc_addEventHandler;
["ace_captiveStatusChanged", _fnc_close] call CBA_fnc_addEventHandler;
[QGVAR(killed), "Killed", {
    PHONE_DISPLAY closeDisplay 0;
}] call CBA_fnc_addBISPlayerEventHandler;

private _fnc_toggle = {
    if (!isNull PHONE_DISPLAY) exitWith {
        PHONE_DISPLAY closeDisplay 0;

        true
    };

    if !(ACE_player call FUNC(canOpen)) exitWith {false};

    [(ACE_player call FUNC(getPhones)) select 0] call FUNC(openPhone);

    true
};
["ACE3 Equipment", QGVAR(open), LLSTRING(Open), _fnc_toggle] call CBA_fnc_addKeybind; // Unbound

[
    LLSTRING(DisplayName),
    QPATHTOEF(explosives,Data\UI\Cellphone_UI.paa),
    {(ACE_player call FUNC(getPhones)) isNotEqualTo []},
    _fnc_toggle,
    {PHONE_DISPLAY closeDisplay 0}
] call EFUNC(common,deviceKeyRegisterNew);
