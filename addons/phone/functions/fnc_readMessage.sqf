#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Opens a message.
 *
 * Arguments:
 * 0: ID of the message <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [1] call ace_phone_fnc_readMessage
 *
 * Public: No
 */

params ["_messageID"];

private _messages = (GVAR(carried) get GVAR(device)) select 2;
private _index = _messages findIf {(_x select 0) == _messageID};

if (_index == -1) exitWith {};

private _message = _messages select _index;
_message params ["", "_other", "_text", "_time", "_type"];

if (_type == MESSAGE_UNREAD) then {
    _message set [4, MESSAGE_READ];
    [QGVAR(readMessage), [GVAR(device), _messageID]] call CBA_fnc_serverEvent;
};

GVAR(target) = [_other, _messageID];
GVAR(lines) = ([toArray _text, TEXT_COLUMNS] call FUNC(wrapText)) + ["", [_time, "HH:MM"] call BIS_fnc_timeToString];

[STATE_READ] call FUNC(openScreen);
