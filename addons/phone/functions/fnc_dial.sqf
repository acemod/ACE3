#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Starts a call.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: Number to call <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone_1", "5550123"] call ace_phone_fnc_dial
 *
 * Public: No
 */

params ["_unit", "_device", "_number"];
TRACE_3("params",_unit,_device,_number);

private _caller = GVAR(deviceNumbers) get _device;

if (_device in GVAR(blockedDevices)) exitWith {
    [QGVAR(callResult), [_unit, _device, _number, RESULT_NO_NETWORK], _unit] call CBA_fnc_targetEvent;
};

if (isNil "_caller" || {!alive _unit}) exitWith {};

_number = _number call FUNC(sanitizeNumber);

if (_number == "" || {!((GVAR(sims) get _caller) get "isOn")}) exitWith {};

if (((GVAR(sims) get _caller) get "reception") <= 0) exitWith {
    [_caller, _number, CALL_FAILED] call FUNC(addToLog);
    [QGVAR(callResult), [_unit, _device, _number, RESULT_NO_NETWORK], _unit] call CBA_fnc_targetEvent;

    // API
    [QGVAR(called), [_unit, _caller, _number, RESULT_NO_NETWORK]] call CBA_fnc_localEvent;
};

// Explosives have their own handling of the call
if (
    !(_number in GVAR(sims)) &&
    {!(_number in GVAR(services))} &&
    {_number in (missionNamespace getVariable [QEGVAR(explosives,cellphoneIEDs), createHashMap])}
) exitWith {
    // ACE Explosives keeps the numbers of explosives that are gone and can only handle one call at a time
    private _isFailed = isNull ((EGVAR(explosives,cellphoneIEDs) get _number) select 0) || {_unit getVariable [QEGVAR(explosives,dialing), false]};
    [_caller, _number, [CALL_CONNECTED, CALL_FAILED] select _isFailed] call FUNC(addToLog);
    [QGVAR(callResult), [_unit, _device, _number, RESULT_EXPLOSIVE], _unit] call CBA_fnc_targetEvent;

    // The client needs a moment to start the call
    GVAR(explosiveCalls) set [_caller, [_unit, CBA_missionTime + TRANSMISSION_SHORT]];
};

// Changed at the end of the call if it is connected or nobody has this number
[_caller, _number, CALL_FAILED] call FUNC(addToLog);

// Only the newest call of a unit counts
private _netID = netId _unit;
[_netID] call FUNC(endCall);

private _delay = CALL_DELAY;
private _isPhone = _number in GVAR(sims) && {_number != _caller};
private _isReachable = !_isPhone || {[_number] call FUNC(isReachable)};
private _isRinging = _isPhone && _isReachable;
private _canAnswer = false;

if (_isRinging) then {
    // Busy during a conversation or if this phone is calling somebody as well
    _canAnswer = !(_number in GVAR(conversations)) &&
        {(values GVAR(calls)) findIf {(_x select 1) == _number} == -1} &&
        {([_unit, [_number] call FUNC(getCarrier)] call FUNC(getVoiceSystem)) != ""};
    _delay = [RING_DURATION, PLAYER_CALL_DURATION] select _canAnswer;

    // The phone is already ringing if somebody else is calling, and doesn't ring during a conversation
    _isRinging = !(_number in GVAR(conversations) || {[_number] call FUNC(isCalled)});
};

GVAR(callCount) = GVAR(callCount) + 1;
private _callID = GVAR(callCount);
GVAR(calls) set [_netID, [_callID, _caller, ["", _number] select _isReachable, false, _canAnswer, CBA_missionTime + RING_DURATION]]; // A phone that can't be reached doesn't get to know about the call

if (_isRinging) then {
    [_number, _caller] call FUNC(ring);
};

[LINKFUNC(finishCall), [_callID, _netID, _unit, _device, _caller, _number], _delay] call CBA_fnc_waitAndExecute;
