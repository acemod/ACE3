#define COMPONENT wristwatch
#define COMPONENT_BEAUTIFIED Wristwatch
#include "\z\ace\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_WRISTWATCH
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_WRISTWATCH
    #define DEBUG_SETTINGS DEBUG_SETTINGS_WRISTWATCH
#endif

#include "\z\ace\addons\main\script_macros.hpp"

#include "\a3\ui_f\hpp\defineDIKCodes.inc"

// In the order of the mode button
#define MODE_TIME 0
#define MODE_DATE 1
#define MODE_ALARM 2
#define MODE_TIMER 3
#define MODE_STOPWATCH 4
#define MODE_COUNT 5

#define BUTTON_LIGHT 0
#define BUTTON_MODE 1
#define BUTTON_START 2
#define BUTTON_MUTE 3

// Seconds the backlight stays on after the light button was pressed
#define LIGHT_DURATION 3
// Seconds the alarm rings, if no button is pressed
#define RING_DURATION 10
// Metres the alarm can be heard
#define RING_DISTANCE 15
// Metres the beep of a button can be heard
#define BUTTON_DISTANCE 5

// Where others hear the watch of a unit: in front of its chest, where it holds the watch to operate it with the other hand
#define WATCH_POSITION(unit) (unit modelToWorldVisualWorld ((unit selectionPosition "Spine3") vectorAdd [ARR_3(0,0.3,0)]))

#define IDC_BACKGROUND 100
#define IDC_LIGHT 101
#define IDC_HOUR_1 110
#define IDC_HOUR_2 111
#define IDC_MINUTE_1 112
#define IDC_MINUTE_2 113
#define IDC_SECOND_1 114
#define IDC_SECOND_2 115
#define IDC_DAY_1 116
#define IDC_DAY_2 117
#define IDC_COLON 118
#define IDC_LABEL 120
#define IDC_BELL 121
#define IDC_TIMER 122
#define IDC_FORMAT_PM 123
#define IDC_FORMAT_24H 124
#define IDC_MUTE 125
#define IDC_STOPWATCH 126
#define IDC_YEAR_1 130
#define IDC_YEAR_2 131
#define IDC_YEAR_3 132
#define IDC_YEAR_4 133
#define IDC_TEMPERATURE_1 134
#define IDC_TEMPERATURE_2 135
#define IDC_TEMPERATURE_MINUS 136
#define IDC_TEMPERATURE_UNIT 137
#define IDC_TEMPERATURE_HUNDRED 138
