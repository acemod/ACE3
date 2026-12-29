#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a player who answers or declines a call of the mission.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: Answers, otherwise the call is declined <BOOL>
 * 3: Caller on the display, a second key press must not affect the next caller <STRING> (default: "", any)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone_1", true] call ace_phone_fnc_answerCall
 *
 * Public: No
 */

params ["_unit", "_device", "_isAnswered", ["_shownCaller", ""]];

private _number = GVAR(deviceNumbers) getOrDefault [_device, ""];
private _ids = (keys GVAR(missionCalls)) select {
    private _call = GVAR(missionCalls) get _x;

    (_call get "number") == _number && {_call get "isRinging"} && {_shownCaller in ["", _call get "caller"]}
};

if (!alive _unit) exitWith {};

if (_ids isEqualTo []) exitWith {
    [_unit, _device, _number, _isAnswered, _shownCaller] call FUNC(answerPlayer);
};

private _id = _ids select 0;
private _call = GVAR(missionCalls) get _id;
private _caller = _call get "caller";

// It isn't a missed call
GVAR(calls) deleteAt _id;
[QGVAR(stopRinging), [_device, GVAR(callCount)]] call CBA_fnc_globalEvent;
[_number, _caller, [CALL_MISSED, CALL_ANSWERED] select _isAnswered] call FUNC(addToLog);

if (!_isAnswered) exitWith {
    [_id] call FUNC(handleUnansweredCall);

    // Somebody else could still be calling
    if ([_number] call FUNC(isCalled)) then {
        [_number] call FUNC(ring);
    };
};

GVAR(missionCalls) deleteAt _id;

private _args = _call get "args";
[_unit, _device, _number, _caller, _call get "sound", _call get "text", _call get "endCode", _args] call FUNC(startConversation);

// API
[QGVAR(answered), [_unit, _number, _caller]] call CBA_fnc_localEvent;
[_call get "code", [_unit, _number, _caller, _args]] call CBA_fnc_execNextFrame;
