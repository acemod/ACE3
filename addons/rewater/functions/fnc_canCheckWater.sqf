#include "..\script_component.hpp"
/*
 * Author: Jonpas, GitHawk, Zorn
 * Checks if unit can check the water level.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Water Source <OBJECT>
 *
 * Return Value:
 * Can check water level <BOOL>
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_canCheckWater
 *
 * Public: No
 */

params ["_unit", "_source"];

alive _unit &&
{_unit isKindOf "CAManBase"} &&
{alive _source} &&
{!((_source call FUNC(getCapacity)) in [WATER_INFINITE, WATER_DISABLED])} // return
