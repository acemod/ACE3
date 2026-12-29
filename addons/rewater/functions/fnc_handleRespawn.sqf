#include "..\script_component.hpp"
/*
 * Author: Dystopian, Zorn
 * Cleans variables on unit respawn.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * player call ace_rewater_fnc_handleRespawn
 *
 * Public: No
 */

params ["_unit"];
TRACE_1("respawn",_unit);

if (isNull (_unit getVariable [QGVAR(nozzle), objNull])) exitWith {};

_unit setVariable [QGVAR(selectedWeapon), nil];
_unit setVariable [QGVAR(isCarryingNozzle), nil, true];
_unit setVariable [QGVAR(nozzle), nil, true];
_unit setVariable [QGVAR(hint), nil];
