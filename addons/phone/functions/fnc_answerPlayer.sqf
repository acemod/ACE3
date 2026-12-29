#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Answers or declines the call of another player.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: Number of the phone <STRING>
 * 3: Call was answered instead of declined <BOOL>
 * 4: Caller on the display <STRING> (default: "", any)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone_1", "12345678", true] call ace_phone_fnc_answerPlayer
 *
 * Public: No
 */

params ["_unit", "_device", "_number", "_isAnswered", ["_shownCaller", ""]];

if (_number in GVAR(conversations)) exitWith {};

// The oldest call is the one on the display
private _calls = [];

{
    _y params ["_callID", "_callerNumber", "_calledNumber", ["_isSilenced", false], ["_canAnswer", false]];

    if (_canAnswer && {_calledNumber == _number} && {!_isSilenced} && {_shownCaller in ["", _callerNumber]} && {!(_x in GVAR(missionCalls))}) then {
        _calls pushBack [_callID, _x];
    };
} forEach GVAR(calls);

// Has ended in the meantime
if (_calls isEqualTo []) exitWith {};

_calls sort true;
(_calls select 0) params ["_callID", "_netID"];
private _callerNumber = (GVAR(calls) get _netID) select 1;
private _caller = objectFromNetId _netID;
private _callerSim = GVAR(sims) get _callerNumber;

// Has lost the network in the meantime
if ((_callerSim get "reception") <= 0) exitWith {
    [_callID, _netID, _caller, _callerSim get "device", _callerNumber, _number] call FUNC(finishCall);
};

private _system = ["", [_caller, _unit] call FUNC(getVoiceSystem)] select _isAnswered;

private _isConnected = _system != "" && {[_caller, _callerNumber, _unit, _number, _system] call FUNC(startVoiceCall)};

if (_isAnswered && !_isConnected) then {
    // One of them can't talk anymore or there is no free line, so it counts as missed
    [_netID] call FUNC(endCall);
} else {
    GVAR(calls) deleteAt _netID;
    [QGVAR(stopRinging), [_device, GVAR(callCount)]] call CBA_fnc_globalEvent;
    [_number, _callerNumber, [CALL_MISSED, CALL_ANSWERED] select _isConnected] call FUNC(addToLog);

    // Somebody else could still be calling
    if (!_isConnected && {[_number] call FUNC(isCalled)}) then {
        [_number] call FUNC(ring);
    };
};

if (_isConnected) then {
    // Somebody could be calling the caller as well
    [QGVAR(stopRinging), [_callerSim get "device", GVAR(callCount)]] call CBA_fnc_globalEvent;
    [_callerNumber, _number, CALL_CONNECTED] call FUNC(addToLog);
} else {
    [QGVAR(callResult), [_caller, _callerSim get "device", _number, RESULT_BUSY], _caller] call CBA_fnc_targetEvent;
};

// API
[QGVAR(called), [_caller, _callerNumber, _number, [RESULT_BUSY, RESULT_CONNECTED] select _isConnected]] call CBA_fnc_localEvent;

if (_isConnected) then {
    [QGVAR(answered), [_unit, _number, _callerNumber]] call CBA_fnc_localEvent;
};
