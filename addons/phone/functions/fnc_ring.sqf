#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Lets a phone ring at all players that carry it.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number of the phone <STRING>
 * 1: Number of the caller, otherwise the first one that is still calling <STRING> (default: "")
 * 2: Unit that has just got the phone, the server could not know about the item yet <OBJECT> (default: objNull)
 *
 * Return Value:
 * None
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_ring
 *
 * Public: No
 */

params ["_number", ["_caller", ""], ["_unit", objNull]];

// Rings after the conversation if the caller is still waiting
if (_number in GVAR(conversations)) exitWith {};

private _holders = [_number] call FUNC(getHolders);

if (!isNull _unit) then {
    _holders pushBackUnique _unit;
};

if (_holders isEqualTo []) exitWith {};

if (_caller == "") then {
    // Same order as for the answer: calls of the mission, then the oldest one that can be answered
    private _calls = [];

    {
        _y params ["_callID", "_callerNumber", "_calledNumber", ["_isSilenced", false], ["_isAnswerable", false]];

        if (_calledNumber == _number && {_callerNumber != _number} && {!_isSilenced}) then {
            _calls pushBack [parseNumber !(_x in GVAR(missionCalls)), parseNumber !_isAnswerable, _callID, _callerNumber];
        };
    } forEach GVAR(calls);

    _calls sort true;
    _caller = (_calls param [0, []]) param [3, ""];
};

// Calls of other players can only be answered if both can talk
private _canAnswer = ((values GVAR(calls)) findIf {
    _x params ["", "_callerNumber", "_calledNumber", "", ["_isAnswerable", false]];

    _isAnswerable && {_calledNumber == _number} && {_callerNumber == _caller}
}) != -1;

// Must be higher than the one of the last stop
GVAR(callCount) = GVAR(callCount) + 1;

[QGVAR(incomingCall), [(GVAR(sims) get _number) get "device", GVAR(callCount), _caller, _canAnswer], _holders] call CBA_fnc_targetEvent;
