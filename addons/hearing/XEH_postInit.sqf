#include "script_component.hpp"

GVAR(cacheAmmoLoudness) = createHashMap;

["CBA_settingsInitialized", {
    GVAR(deafnessInitialized) = false;
    GVAR(volumeInitialized) = false;
    GVAR(deafnessActive) = false;

    call FUNC(applySettings);
}] call CBA_fnc_addEventHandler;

if (!hasInterface) exitWith {};

#include "initKeybinds.inc.sqf"

GVAR(deafnessDV) = 0;
GVAR(deafnessPrior) = 0;
GVAR(volume) = 1;
GVAR(time3) = 0;
GVAR(damageCoefficent) = 1;
GVAR(volumeAttenuation) = 1;
GVAR(volumeApplied) = false;
GVAR(lastPlayerVehicle) = objNull;
GVAR(ehpTimeout) = -1;
