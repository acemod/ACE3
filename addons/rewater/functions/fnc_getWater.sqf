#include "..\script_component.hpp"
/*
 * Author: GitHawk, Jonpas, Zorn
 * Returns the remaining water of a water source. The water level is shared with field rations.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 *
 * Return Value:
 * Remaining water in liters, -10 for infinite water, -1 if not a water source <NUMBER>
 *
 * Example:
 * cursorObject call ace_rewater_fnc_getWater
 *
 * Public: Yes
 */

params [["_source", objNull, [objNull]]];

if (!alive _source) exitWith {0};

private _water = _source call EFUNC(field_rations,getRemainingWater);

// Field rations only knows its own config entry, so fill sources that are only defined by ours
if (_water == WATER_DISABLED && {_source isNil QEGVAR(field_rations,currentWaterSupply)}) then {
    _water = _source call FUNC(getWaterCargo);

    if (_water != WATER_DISABLED) then {
        [_source, _water] call EFUNC(field_rations,setRemainingWater);
    };
};

_water // return
