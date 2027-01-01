#define COMPONENT ppe
#define COMPONENT_BEAUTIFIED PPE
#include "\z\ace\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_PPE
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_PPE
    #define DEBUG_SETTINGS DEBUG_SETTINGS_PPE
#endif

#include "\z\ace\addons\main\script_macros.hpp"

// Order matters, it is used by the custom items setting. Only add new zones at the end.
#define ZONES ["eyes", "airways", "head", "body"]

#define LEVEL_NONE 0
#define LEVEL_COVERED 1
#define LEVEL_PARTICLES 2
#define LEVEL_SEALED 3
