#include "..\script_component.hpp"
/*
 * Author: QuantX, Zorn
 * Returns the water capacity of a water source.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 *
 * Return Value:
 * Water capacity in liters, -10 for infinite water, -1 if not a water source <NUMBER>
 *
 * Example:
 * cursorObject call ace_rewater_fnc_getCapacity
 *
 * Public: Yes
 */

params [["_source", objNull, [objNull]]];

if (!alive _source) exitWith {WATER_DISABLED};

private _capacity = _source getVariable QGVAR(capacity);

if (isNil "_capacity") then {
    _capacity = _source call FUNC(getWaterCargo);
};

if (_capacity in [WATER_INFINITE, WATER_DISABLED]) exitWith {_capacity};

// Water can be disabled or made infinite through field rations, e.g. terrain objects are infinite by default
private _water = _source call FUNC(getWater);

if (_water in [WATER_INFINITE, WATER_DISABLED]) exitWith {_water};

// Field rations has no limit, so a source can contain more than its capacity
_capacity max _water // return
