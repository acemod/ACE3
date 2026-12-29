#include "..\script_component.hpp"
/*
 * Author: Dystopian, Zorn
 * Returns the water capacity of an object from config (cached).
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 *
 * Return Value:
 * Water capacity in liters, -10 for infinite water, -1 if not a water source <NUMBER>
 *
 * Example:
 * cursorObject call ace_rewater_fnc_getWaterCargo
 *
 * Public: No
 */

params ["_source"];

(uiNamespace getVariable QGVAR(cacheWaterCargo)) getOrDefault [typeOf _source, WATER_DISABLED]
