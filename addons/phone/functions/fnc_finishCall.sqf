#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles what happens once a called number has been reached.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Call ID <NUMBER>
 * 1: Net ID of the unit, which could be gone by now <STRING>
 * 2: Unit <OBJECT>
 * 3: Class name of the phone <STRING>
 * 4: Number of the caller <STRING>
 * 5: Called number <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [1, netId player, player, "ACE_Phone_1", "12345678", "5550123"] call ace_phone_fnc_finishCall
 *
 * Public: No
 */

params ["_callID", "_netID", "_unit", "_device", "_callerNumber", "_number"];

// Caller has hung up or started another call
(GVAR(calls) getOrDefault [_netID, [-1, "", ""]]) params ["_currentID", "", "_reachedNumber", "", ["_canAnswer", false]];

if (_currentID != _callID) exitWith {};

[_netID] call FUNC(endCall);

if (!alive _unit) exitWith {};

private _result = RESULT_UNAVAILABLE;
private _announcement = ["", ""]; // Sound and text

switch (true) do {
    // Has lost the network in the meantime
    case (((GVAR(sims) get _callerNumber) get "reception") <= 0): {
        _result = RESULT_NO_NETWORK;
    };
    // Answered calls don't get here
    case (_number in GVAR(sims)): {
        _result = [[RESULT_BUSY, RESULT_NO_ANSWER] select _canAnswer, RESULT_UNREACHABLE] select (_reachedNumber == "");
    };
    case (_number in GVAR(services)): {
        private _service = GVAR(services) get _number;
        _announcement = [_service get "sound", _service get "text"];
        _result = [RESULT_BUSY, RESULT_CONNECTED] select ([_unit, _callerNumber, _number] call FUNC(triggerNumber));
    };
    // The number of a friend who is not here belongs to somebody
    case ((((GVAR(sims) get _callerNumber) get "contacts") findIf {(_x select 1) == _number}) != -1): {
        _result = RESULT_UNREACHABLE;
    };
};

// The condition is code from the mission, it could have changed the variables of this function
_this params ["", "", "_unit", "_device", "_callerNumber", "_number"];

TRACE_3("call",_callerNumber,_number,_result);

if (_result in [RESULT_CONNECTED, RESULT_UNAVAILABLE]) then {
    [_callerNumber, _number, [CALL_UNAVAILABLE, CALL_CONNECTED] select (_result == RESULT_CONNECTED)] call FUNC(addToLog);
};

if (_result == RESULT_CONNECTED && {_announcement isNotEqualTo ["", ""]}) then {
    ([_unit, _device, _callerNumber, _number] + _announcement + [{}, [], true]) call FUNC(startConversation);
} else {
    [QGVAR(callResult), [_unit, _device, _number, _result], _unit] call CBA_fnc_targetEvent;
};

// API
[QGVAR(called), [_unit, _callerNumber, _number, _result]] call CBA_fnc_localEvent;
