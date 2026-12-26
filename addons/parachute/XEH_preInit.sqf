#include "script_component.hpp"
// Author: Garth 'L-H' de Wet
// Initialises the parachute system.

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#include "initSettings.inc.sqf"

if (hasInterface) then {
    #include "initKeybinds.inc.sqf"
};

ADDON = true;
