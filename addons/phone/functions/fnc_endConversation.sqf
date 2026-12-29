#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles the end of a conversation.
 * Must be called on the server.
 *
 * Arguments:
 * 0: ID <NUMBER>
 * 1: Was heard completely, otherwise the player has hung up <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [1, true] call ace_phone_fnc_endConversation
 *
 * Public: No
 */

params ["_id", "_isComplete"];

private _numbers = (keys GVAR(conversations)) select {((GVAR(conversations) get _x) select 0) == _id};

if (_numbers isEqualTo []) exitWith {};

private _result = ["ended", "completed"] select _isComplete;

{
    (GVAR(conversations) deleteAt _x) params ["", "_unit", "_other", "_endCode", "_args"];

    // API
    [QGVAR(conversationEnded), [_unit, _x, _other, _result]] call CBA_fnc_localEvent;
    [_endCode, [_unit, _x, _other, _args, _result]] call CBA_fnc_execNextFrame;
} forEach _numbers;

private _link = GVAR(voiceLinks) deleteAt _id;

if (isNil "_link") exitWith {};

// Both players, one of them could still think that the other one is there
[QGVAR(stopConversation), [_id], (_link get "units") select {!isNull _x}] call CBA_fnc_targetEvent;
[_link get "linkID", _link get "units"] call ((GVAR(voiceSystems) get (_link get "system")) get "onServerStop");
