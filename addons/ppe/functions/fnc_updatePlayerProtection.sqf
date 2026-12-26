#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks the protection of the player and raises an event if it or the player unit changed.
 *
 * Arguments:
 * 0: Player <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player] call ace_ppe_fnc_updatePlayerProtection
 *
 * Public: No
 */

params ["_player"];

if (isNull _player) exitWith {
    GVAR(player) = objNull;
};

private _levels = ZONES apply {[_player, _x] call FUNC(getProtection)};

if (_player isEqualTo GVAR(player) && {_levels isEqualTo GVAR(playerLevels)}) exitWith {};

GVAR(player) = _player;
GVAR(playerLevels) = _levels;

TRACE_2("Protection changed",_player,_levels);
[QGVAR(protectionChanged), [_player, ZONES createHashMapFromArray _levels]] call CBA_fnc_localEvent;
