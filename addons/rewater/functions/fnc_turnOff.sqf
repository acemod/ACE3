#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Stops pumping by hand.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_turnOff
 *
 * Public: No
 */

params ["_unit", "_nozzle"];

[_nozzle, "manual"] call FUNC(stopPump);

[LSTRING(hint_Stopped), 1.5, _unit] call EFUNC(common,displayTextStructured);
