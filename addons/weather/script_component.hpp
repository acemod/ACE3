#define COMPONENT weather
#define COMPONENT_BEAUTIFIED Weather
#include "\z\ace\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_WEATHER
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_WEATHER
    #define DEBUG_SETTINGS DEBUG_SETTINGS_WEATHER
#endif

#include "\z\ace\addons\main\script_macros.hpp"

#define ABSOLUTE_ZERO_IN_CELSIUS -273.15
#define KELVIN(t) (t - ABSOLUTE_ZERO_IN_CELSIUS)
#define CELSIUS(t) (t + ABSOLUTE_ZERO_IN_CELSIUS)
#define UNIVERSAL_GAS_CONSTANT 8.314
#define WATER_VAPOR_MOLAR_MASS 0.018016
#define DRY_AIR_MOLAR_MASS 0.028964
#define SPECIFIC_GAS_CONSTANT_DRY_AIR 287.058
#define TO_CELSIUS(t) ((t - 32) / 1.8)
#define TO_FAHRENHEIT(t) (t * 1.8 + 32)

#define BREATH_TEMP_DRY 7 // Breath becomes visible below this temperature in dry air
#define BREATH_TEMP_HUMID 10 // Breath becomes visible below this temperature in humid air
#define BREATH_TEMP_MAX_EFFECT -15
#define BREATH_MAX_UNITS 20
#define BREATH_RECOVERY_TIME 60 // Seconds from exhausted to rested
#define BREATH_NOSE_EXERTION 0.3 // Units breathe through their nose below this exertion, walking is about 0.2
#define BREATH_SOUND_TIMEOUT 7.5 // Longer than the pause between two breathing sounds
