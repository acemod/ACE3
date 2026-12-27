#include "..\script_component.hpp"
/*
 * Author: GitHawk, Jonpas, johnb43, Zorn
 * Deletes the nozzle and the hose and resets the water source.
 *
 * Arguments:
 * 0: Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call ace_rewater_fnc_removeNozzle
 *
 * Public: No
 */

params ["_nozzle"];
TRACE_1("removeNozzle",_nozzle);

if (isNull _nozzle) exitWith {};

// Nozzle is either connected or carried by a unit
[objNull, _nozzle, false] call FUNC(disconnect);

private _unit = attachedTo _nozzle;

if (_unit isKindOf "CAManBase") then {
    _unit setVariable [QGVAR(nozzle), nil, true];
    _unit setVariable [QGVAR(isCarryingNozzle), nil, true];
};

[
    _nozzle getVariable [QGVAR(source), objNull],
    _nozzle getVariable [QGVAR(rope), objNull],
    _nozzle getVariable [QGVAR(helper), objNull]
] call FUNC(releaseSource);

detach _nozzle;
deleteVehicle _nozzle;
