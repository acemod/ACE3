#define COMPONENT rewater
#define COMPONENT_BEAUTIFIED Rewater
#include "\z\ace\addons\main\script_mod.hpp"

// #define DRAW_HOOKS_POS
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_REWATER
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_REWATER
    #define DEBUG_SETTINGS DEBUG_SETTINGS_REWATER
#endif

#include "\z\ace\addons\main\script_macros.hpp"

#include "\z\ace\addons\rewater\defines.hpp"

#define INTERACT_EXCEPTIONS_NOZZLE "isNotInside", "isNotOnLadder", "isNotSwimming"
#define INTERACT_EXCEPTIONS INTERACT_EXCEPTIONS_NOZZLE, "isNotCarryingWaterNozzle"
