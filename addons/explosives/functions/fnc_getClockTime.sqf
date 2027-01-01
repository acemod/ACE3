#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the in-game day and time of day. The day is counted continuously over the years,
 * so that the time between two points in time can be told, also if the date was changed in between.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * 0: Day number <NUMBER>
 * 1: Time of day in hours <NUMBER>
 *
 * Example:
 * call ace_explosives_fnc_getClockTime
 *
 * Public: No
 */

private _date = date;
private _dayTime = dayTime;

// Every year has 365 days in game: a leap year has the 29th of February, but no 31st of December
// Rounded, as the date only has minutes and can disagree with the time of day about the day right at midnight
private _dayOfYear = round ((dateToNumber _date) * 365 - _dayTime / 24);

[365 * (_date select 0) + _dayOfYear, _dayTime] // return
