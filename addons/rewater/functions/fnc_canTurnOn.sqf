#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Checks if a unit can start pumping.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Nozzle <OBJECT>
 *
 * Return Value:
 * Can turn on <BOOL>
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_canTurnOn
 *
 * Public: No
 */

params ["_unit", "_nozzle"];

if (
    !alive _unit ||
    {!alive _nozzle} ||
    {!(_unit isKindOf "CAManBase")} ||
    {_nozzle getVariable [QGVAR(isPumping), false]}
) exitWith {
    false // return
};

private _source = _nozzle getVariable [QGVAR(source), objNull];
private _sink = _nozzle getVariable [QGVAR(sink), objNull];

if (!alive _source || {!alive _sink}) exitWith {
    false // return
};

private _sinkCapacity = _sink call FUNC(getCapacity);

((_source call FUNC(getCapacity)) == WATER_INFINITE || {(_source call FUNC(getWater)) > 0}) && // Make sure the source has water
{!(_sinkCapacity in [WATER_INFINITE, WATER_DISABLED])} &&
{(_sink call FUNC(getWater)) < _sinkCapacity} // Make sure the sink isn't full
