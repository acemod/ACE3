#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a new message on a phone the player carries.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: Message [ID, other side, text, time, type] <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1", [1, "HQ", "Return to base", 12, 2]] call ace_phone_fnc_handleMessage
 *
 * Public: No
 */

params ["_device", "_message"];

if !(_device in GVAR(carried)) exitWith {};

private _messages = (GVAR(carried) get _device) select 2;
_messages insert [0, [_message]];
_messages resize (count _messages min MESSAGES_MAX);

if ((_message select 4) == MESSAGE_UNREAD) then {
    [false, false] call FUNC(playAlert);
};

// Keep the selected message, the first entry is "Write message"
if (_device == GVAR(device) && {GVAR(list) == LIST_MESSAGES}) then {
    if (GVAR(state) == STATE_LIST) then {
        if (GVAR(index) > 0) then {
            GVAR(index) = GVAR(index) + 1;
        };

        call FUNC(refreshEntries);
    } else {
        {
            if ((_x select 0) == STATE_LIST && {(_x select 2) > 0}) then {
                _x set [2, (_x select 2) + 1];
            };
        } forEach GVAR(history);
    };
};

call FUNC(updateDisplay);
