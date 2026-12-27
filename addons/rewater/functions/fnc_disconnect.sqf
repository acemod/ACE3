#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Disconnects a nozzle from the object it is filling.
 *
 * Arguments:
 * 0: Unit that carries the nozzle <OBJECT>
 * 1: Nozzle <OBJECT>
 * 2: Drop nozzle on ground <BOOL> (default: true)
 * 3: Position ASL to drop from <ARRAY> (default: nozzle's current position)
 *
 * Return Value:
 * None
 *
 * Example:
 * [objNull, cursorObject] call ace_rewater_fnc_disconnect
 *
 * Public: No
 */

params ["_unit", "_nozzle", ["_drop", true], "_dropPosition"];

if (_nozzle getVariable [QGVAR(isPumping), false]) then {
    [_nozzle, "disconnected"] call FUNC(stopPump);
};

private _sink = _nozzle getVariable [QGVAR(sink), objNull];

if (!isNull _sink) then {
    _sink setVariable [QGVAR(nozzle), nil, true];
};

_nozzle setVariable [QGVAR(sink), nil, true];
_nozzle setVariable [QGVAR(isConnected), false, true];

if (_drop) then {
    [_unit, _nozzle, _dropPosition] call FUNC(dropNozzle);
};
