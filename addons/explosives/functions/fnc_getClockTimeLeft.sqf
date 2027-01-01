#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the in-game time left until a day and time of day.
 *
 * Arguments:
 * 0: Day number, see ace_explosives_fnc_getClockTime <NUMBER>
 * 1: Time of day in hours, can be more than 24 <NUMBER>
 *
 * Return Value:
 * In-game time left in seconds, negative if it has passed <NUMBER>
 *
 * Example:
 * (call ace_explosives_fnc_getClockTime) call ace_explosives_fnc_getClockTimeLeft
 *
 * Public: No
 */

params ["_targetDay", "_targetDayTime"];

(call FUNC(getClockTime)) params ["_day", "_dayTime"];

((_targetDay - _day) * 24 + _targetDayTime - _dayTime) * 3600 // return
