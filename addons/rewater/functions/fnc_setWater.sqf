#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Sets the remaining water of a water source. The water level is shared with field rations.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 * 1: Amount (in liters) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, 42] call ace_rewater_fnc_setWater
 *
 * Public: Yes
 */

params [["_source", objNull, [objNull]], ["_water", nil, [0]]];

// Ensure valid water quantity
if (!alive _source || {isNil "_water"}) exitWith {};

// Make sure this is actually a finite water source
private _capacity = _source call FUNC(getCapacity);

if (_capacity in [WATER_INFINITE, WATER_DISABLED]) exitWith {};

// Don't overfill or underfill tank
[_source, (_water min _capacity) max 0] call EFUNC(field_rations,setRemainingWater);
