#include "script_component.hpp"

if (!hasInterface) exitWith {};

["CBA_settingsInitialized", {
    TRACE_1("settingsInitialized",1);

    GVAR(pfEH) = -1;
    ["visionMode", LINKFUNC(onLaserOn), true] call CBA_fnc_addPlayerEventHandler;
    ["ace_laserOn", {
        params ["", "_args"];
        _args params ["_object"];
        if !(_object getVariable [QGVAR(enabled), false]) exitWith {};
        _object setVariable [QGVAR(smoothing), []];
        _object setVariable [QGVAR(flashOffset), random 1]; // make flashes not synchronized

        [] call LINKFUNC(onLaserOn);
    }] call CBA_fnc_addEventHandler;
}] call CBA_fnc_addEventHandler;
