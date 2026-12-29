#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Shows the remaining water and the capacity of a water source.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Water Source <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_checkWater
 *
 * Public: No
 */

params ["_unit", "_source"];

[
    GVAR(progressDuration) * 2,
    [_unit, _source],
    {
        (_this select 0) params ["_unit", "_source"];

        private _water = _source call FUNC(getWater);

        if (_water > 0) then {
            [[LSTRING(hint_RemainingWater), round _water, round (_source call FUNC(getCapacity))], 2, _unit] call EFUNC(common,displayTextStructured);
        } else {
            [LSTRING(hint_Empty), 2, _unit] call EFUNC(common,displayTextStructured);
        };
    },
    {},
    LLSTRING(checkWaterAction),
    {
        ((_this select 0) call EFUNC(interaction,getInteractionDistance)) <= WATER_ACTION_DISTANCE &&
        {(_this select 0) call FUNC(canCheckWater)}
    },
    [INTERACT_EXCEPTIONS]
] call EFUNC(common,progressBar);
