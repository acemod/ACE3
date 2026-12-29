#include "..\script_component.hpp"
/*
 * Author: Zorn
 * Stops the looped sound of a nozzle and plays the stop sound. Handled by the server.
 *
 * Arguments:
 * 0: Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call ace_refuel_fnc_stopSound
 *
 * Public: No
 */

params ["_nozzle"];

if (!isServer) exitWith {
    [QGVAR(stopSound), [_nozzle]] call CBA_fnc_serverEvent;
};

// Loop is deleted together with the nozzle, see FUNC(startSound)
if (isNull _nozzle) exitWith {};

TRACE_1("stopSound",_nozzle);

deleteVehicle (_nozzle getVariable [QGVAR(soundSource), objNull]);

if (!isNil {_nozzle getVariable QGVAR(soundID)}) then {
    _nozzle setVariable [QGVAR(soundID), (_nozzle getVariable QGVAR(soundID)) + 1];
};

[_nozzle, QGVAR(nozzle_stop), nil, true, true, true] call CBA_fnc_globalSay3D;
