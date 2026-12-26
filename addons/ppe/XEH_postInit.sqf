#include "script_component.hpp"

[QGVAR(setLimit), LINKFUNC(setLimit)] call CBA_fnc_addEventHandler;

if (!hasInterface) exitWith {};

["CBA_settingsInitialized", {
    ["loadout", LINKFUNC(updatePlayerProtection)] call CBA_fnc_addPlayerEventHandler;
    ["unit", LINKFUNC(updatePlayerProtection), true] call CBA_fnc_addPlayerEventHandler;
}] call CBA_fnc_addEventHandler;
