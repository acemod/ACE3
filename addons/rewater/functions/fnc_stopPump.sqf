#include "..\script_component.hpp"
/*
 * Author: Zorn
 * Stops pumping and raises the API event. Handled by the server, so that the event is only raised once.
 *
 * Arguments:
 * 0: Nozzle <OBJECT>
 * 1: Reason ("full", "empty", "manual" or "disconnected") <STRING>
 * 2: Object being filled <OBJECT> (default: object the nozzle is connected to)
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, "manual"] call ace_rewater_fnc_stopPump
 *
 * Public: No
 */

params ["_nozzle", "_reason"];
TRACE_2("stopPump",_nozzle,_reason);

private _sink = param [2, _nozzle getVariable [QGVAR(sink), objNull]];

// Nozzle can already be disconnected when the server handles the event
if (!isServer) exitWith {
    [QGVAR(stopPump), [_nozzle, _reason, _sink]] call CBA_fnc_serverEvent;
};

// Already stopped by something else
if !(_nozzle getVariable [QGVAR(isPumping), false]) exitWith {};

_nozzle setVariable [QGVAR(isPumping), nil, true];

[_nozzle] call EFUNC(refuel,stopSound);

// API
[QGVAR(stopped), [_nozzle getVariable [QGVAR(source), objNull], _sink, _nozzle, _reason, _nozzle getVariable [QGVAR(waterCounter), 0]]] call CBA_fnc_globalEvent;
