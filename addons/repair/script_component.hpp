#define COMPONENT repair
#define COMPONENT_BEAUTIFIED Repair
#include "\z\ace\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_REPAIR
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_REPAIR
    #define DEBUG_SETTINGS DEBUG_SETTINGS_REPAIR
#endif

#include "\z\ace\addons\main\script_macros.hpp"

#define TRACK_HITPOINTS ["hitltrack", "hitrtrack"]

#define DAMAGE_COLOR_SCALE ["#FFFFFF", "#FFFF7E", "#FFEC4D", "#FFD52C", "#FCB121", "#FF9916", "#FF7D16", "#FF4400", "#FF0000"]

#define IN_REPAIR_FACILITY_CACHE_EXPIRY 1

#define NEAR_REPAIR_VEHICLE_CACHE_EXPIRY 1

#define ANY_TOOLKIT_FAKECLASS QGVAR(anyToolKit)

#define PATCH_WHEEL_STEP_TIME 0.05

// Full repair: elements are hitpoint indexes or "glass", "era", "slat"
#define FULL_REPAIR_PART_NONE -2
// One step for the whole vehicle if only hitpoints without an element are damaged
#define FULL_REPAIR_PART_REST "rest"
// Less damage doesn't get a repair step of its own, the current or the last step repairs it too
#define FULL_REPAIR_MIN_DAMAGE 0.05
#define FULL_REPAIR_STEPS(damage) (1 + floor (((damage) - FULL_REPAIR_MIN_DAMAGE) / GVAR(fullRepairStepDamage)))
// Vehicles explode if their hull has 90% damage, so a hull with at least this damage is repaired first
#define FULL_REPAIR_HULL_DAMAGE 0.7

#define FULL_REPAIR_LOCK_TIME 3
#define FULL_REPAIR_RESERVATION_MARGIN 10
#define FULL_REPAIR_TIMEOUT 5
