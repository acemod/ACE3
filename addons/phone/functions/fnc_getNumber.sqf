#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the number of the first phone a unit carries.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Number, empty if the unit has no phone in use <STRING>
 *
 * Example:
 * [player] call ace_phone_fnc_getNumber
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]]];

if (!isServer) exitWith {""};

private _phones = (items _unit) select {_x in GVAR(deviceNumbers)};

if (_phones isEqualTo []) exitWith {""};

GVAR(deviceNumbers) get (_phones select 0) // return
