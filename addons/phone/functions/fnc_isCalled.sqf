#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if somebody else is calling a number at the moment.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * Number is being called <BOOL>
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_isCalled
 *
 * Public: No
 */

params ["_number"];

((values GVAR(calls)) findIf {
    _x params ["", "_callerNumber", "_calledNumber", ["_isSilenced", false]];

    _calledNumber == _number && {_callerNumber != _number} && {!_isSilenced}
}) != -1 // return
