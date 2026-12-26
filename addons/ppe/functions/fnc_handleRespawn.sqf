#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Removes all limits from a respawned unit.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player] call ace_ppe_fnc_handleRespawn
 *
 * Public: No
 */

params ["_unit"];

if (!local _unit || {isNil {_unit getVariable QGVAR(limits)}}) exitWith {};

_unit setVariable [QGVAR(limits), nil, true];

if (_unit isEqualTo GVAR(player)) then {
    [_unit] call FUNC(updatePlayerProtection);
};
