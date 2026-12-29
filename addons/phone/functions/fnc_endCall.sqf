#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Ends the call of a unit. Calls to other phones always end up as a missed call, because they can't be answered yet.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Net ID of the caller <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [netId player] call ace_phone_fnc_endCall
 *
 * Public: No
 */

params ["_netID"];

private _call = GVAR(calls) deleteAt _netID;

if (isNil "_call") exitWith {};

_call params ["", "_callerNumber", "_number"];

if (_number == _callerNumber || {!(_number in GVAR(sims))}) exitWith {};

private _device = (GVAR(sims) get _number) get "device";

private _isCalled = [_number] call FUNC(isCalled);

[QGVAR(stopRinging), [_device, GVAR(callCount)]] call CBA_fnc_globalEvent;

private _holders = [_number, _callerNumber, CALL_MISSED] call FUNC(addToLog);

if (_holders isNotEqualTo []) then {
    [QGVAR(missedCall), [_device, _callerNumber, _isCalled], _holders] call CBA_fnc_targetEvent;
};

// Ring again if somebody else is still calling
if (_isCalled) then {
    [_number] call FUNC(ring);
};
