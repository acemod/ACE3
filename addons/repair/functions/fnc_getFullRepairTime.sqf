#include "..\script_component.hpp"
/*
 * Author: LinkIsGrim
 * Calculates the Full Repair time based on the amount of repair steps
 *
 * Arguments:
 * 0: Engineer (not used) <OBJECT>
 * 1: Vehicle <OBJECT>
 *
 * Return Value:
 * Repair Time <NUMBER>
 *
 * Example:
 * [player, vehicle] call ace_repair_fnc_getFullRepairTime
 *
 * Public: No
 */

params ["", "_vehicle"];

([_vehicle] call FUNC(getFullRepairParts)) params ["", "_totalSteps"];

_totalSteps * GVAR(miscRepairTime) * GVAR(timeCoefficientFullRepair) // return
