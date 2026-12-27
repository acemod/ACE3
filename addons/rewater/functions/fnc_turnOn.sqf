#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Starts pumping and raises the API event. Handled by the server, so that the event is only raised once.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_turnOn
 *
 * Public: No
 */

params ["_unit", "_nozzle"];

if (!isServer) exitWith {
    [QGVAR(turnOn), [_unit, _nozzle]] call CBA_fnc_serverEvent;
};

// Already started or disconnected by someone else
if (_nozzle getVariable [QGVAR(isPumping), false] || {!(_nozzle getVariable [QGVAR(isConnected), false])}) exitWith {};

_nozzle setVariable [QGVAR(user), _unit, true];
_nozzle setVariable [QGVAR(isPumping), true, true];

[QEGVAR(common,displayTextStructured), [LSTRING(hint_Started), 1.5, _unit], _unit] call CBA_fnc_targetEvent;
[_nozzle] call EFUNC(refuel,startSound);

// API
[QGVAR(started), [_nozzle getVariable [QGVAR(source), objNull], _nozzle getVariable [QGVAR(sink), objNull], _nozzle, _unit]] call CBA_fnc_globalEvent;
