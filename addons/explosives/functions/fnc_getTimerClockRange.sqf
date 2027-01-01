#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns which times of day (in full minutes) an explosive timer can currently be set to.
 * Takes the timer limits and the mission's time multiplier into account.
 *
 * Arguments:
 * 0: Current time of day that was returned last, in minutes <NUMBER>
 *
 * Return Value:
 * 0: Current time of day in minutes, continues from the last one if midnight has passed or the clock was set back <NUMBER>
 * 1: Earliest time of day in minutes <NUMBER>
 * 2: Latest time of day in minutes (lower than the earliest if there is no valid time) <NUMBER>
 *
 * Example:
 * [600] call ace_explosives_fnc_getTimerClockRange
 *
 * Public: No
 */

params ["_lastTime"];

// Slider of the UI holds minutes too, so they have to be counted on at midnight and back if the clock is set back over it
private _now = dayTime * 60;
_now = _now + MINUTES_PER_DAY * round ((_lastTime - _now) / MINUTES_PER_DAY);

private _minutesPerSecond = timeMultiplier / 60;

[
    _now,
    ceil (_now + GVAR(customTimerMin) * _minutesPerSecond),
    floor (_now + ((GVAR(customTimerMax) * _minutesPerSecond) min (MINUTES_PER_DAY - 1))) // no time of day may be ambiguous
] // return
