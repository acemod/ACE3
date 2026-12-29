#include "..\script_component.hpp"
/*
 * Author: GitHawk, Jonpas, Zorn
 * Returns the nozzle back to the water source.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Water Source <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_returnNozzle
 *
 * Public: No
 */

params ["_unit", "_source"];

if !([_unit, _source] call FUNC(canReturnNozzle)) exitWith {};

[
    GVAR(progressDuration),
    [_unit, _source],
    {
        (_this select 0) params ["_unit"];

        [_unit getVariable [QGVAR(nozzle), objNull]] call FUNC(removeNozzle);
    },
    {},
    LLSTRING(returnAction),
    {
        ((_this select 0) call EFUNC(interaction,getInteractionDistance)) <= WATER_ACTION_DISTANCE &&
        {(_this select 0) call FUNC(canReturnNozzle)}
    },
    [INTERACT_EXCEPTIONS]
] call EFUNC(common,progressBar);
