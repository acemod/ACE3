#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Gives the phone in an object to a unit.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Object <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_phone_fnc_takePhone
 *
 * Public: No
 */

params ["_unit", "_object"];

private _phone = _object getVariable QGVAR(phoneObject);

// Somebody else could have been faster
if (isNil "_phone" || {!alive _unit}) exitWith {};

_object setVariable [QGVAR(phoneObject), nil];
_object setVariable [QGVAR(hasPhone), false, true];

_phone params ["_device", "_number", "_code", "_args", "_deleteObject"];

[QGVAR(addPhone), [_unit, _device], _unit] call CBA_fnc_targetEvent;

// API
[QGVAR(found), [_unit, _number, _object]] call CBA_fnc_localEvent;

[{
    params ["_arguments", "_code", "_deleteObject"];

    _arguments call _code;

    if (_this select 2) then {
        deleteVehicle ((_this select 0) select 2);
    };
}, [[_unit, _number, _object, _args], _code, _deleteObject]] call CBA_fnc_execNextFrame;
