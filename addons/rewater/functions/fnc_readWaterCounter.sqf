#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Shows how much water was pumped since the hose was connected.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Water Source <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_readWaterCounter
 *
 * Public: No
 */

params ["_unit", "_source"];

[[LSTRING(hint_WaterCounter), round (_source getVariable [QGVAR(waterCounter), 0])], 1.5, _unit] call EFUNC(common,displayTextStructured);
