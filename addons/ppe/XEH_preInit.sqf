#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

GVAR(customLevels) = createHashMap;
GVAR(itemCache) = createHashMap;

// Last known state of the player, objNull until the first player unit is available
GVAR(player) = objNull;
GVAR(playerLevels) = [];

#include "initSettings.inc.sqf"

ADDON = true;
