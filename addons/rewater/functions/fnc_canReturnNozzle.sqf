#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Checks if a unit can return a nozzle.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Water Source <OBJECT>
 *
 * Return Value:
 * Can return nozzle <BOOL>
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_canReturnNozzle
 *
 * Public: No
 */

params ["_unit", "_source"];

private _nozzle = _unit getVariable [QGVAR(nozzle), objNull];

!isNull _nozzle &&
{_source == (_nozzle getVariable [QGVAR(source), objNull])} // return
