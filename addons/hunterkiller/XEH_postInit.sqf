#include "script_component.hpp"

[QGVAR(slew), LINKFUNC(slew)] call CBA_fnc_addEventHandler;

if (!hasInterface) exitWith {};

GVAR(mode) = 0;
GVAR(targetTurret) = [];

["CBA_settingsInitialized", {
    ["turret", LINKFUNC(turretChangedEH), true] call CBA_fnc_addPlayerEventHandler;
}] call CBA_fnc_addEventHandler;
