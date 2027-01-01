#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

GVAR(cachedTags) = [];
GVAR(itemActions) = createHashMap;

#include "initSettings.inc.sqf"

if (hasInterface) then {
    #include "initKeybinds.inc.sqf"
};

ADDON = true;
