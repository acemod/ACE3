#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Checks if a unit can take a nozzle.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Water Source or Nozzle <OBJECT>
 *
 * Return Value:
 * Can take nozzle <BOOL>
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_canTakeNozzle
 *
 * Public: No
 */

params ["_unit", "_object"];

alive _unit &&
{_unit isKindOf "CAManBase"} &&
{alive _object} &&
{isNull (_unit getVariable [QGVAR(nozzle), objNull])} && // Not already carrying a nozzle
{[_unit, _object, [INTERACT_EXCEPTIONS]] call EFUNC(common,canInteractWith)} && // Not carried by someone else
{!(_object getVariable [QGVAR(isConnected), false])} &&
{!(_unit getVariable [QGVAR(isCarryingNozzle), false])} &&
{
    typeOf _object == QGVAR(nozzle) || {
        // Make sure water source is close enough
        private _distance = selectMin ((_object call FUNC(getHooks)) apply {_unit distance (_object modelToWorld _x)});

        (_object getVariable [QGVAR(hoseLength), GVAR(hoseLength)]) >= _distance
    }
} // return
