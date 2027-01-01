//#define DEBUG_MODE_FULL
#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#include "initSettings.inc.sqf"

GVAR(temperatureShiftAPI) = 0;
GVAR(temperatureShiftCount) = 0;

// Make sure this data is read before client/server postInit
call FUNC(getMapData);

if (hasInterface) then {
    #include "initKeybinds.inc.sqf"
};

ADDON = true;
