#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Drops the nozzle on client disconnect.
 *
 * Arguments:
 * 0: Player <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * player call ace_rewater_fnc_handleDisconnect
 *
 * Public: No
 */

params ["_unit"];
TRACE_1("disconnect",_unit);

if (isNull _unit) exitWith {};

private _nozzle = _unit getVariable [QGVAR(nozzle), objNull];

if (isNull _nozzle) exitWith {};

[_unit, _nozzle] call FUNC(dropNozzle);
[_unit, "forceWalk", QUOTE(ADDON), false] call EFUNC(common,statusEffect_set);
[_unit, "blockThrow", QUOTE(ADDON), false] call EFUNC(common,statusEffect_set);
