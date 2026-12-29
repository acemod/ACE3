#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Converts a date to whole numbers, so that times on different days can be compared.
 *
 * Arguments:
 * 0: Year <NUMBER>
 * 1: Month <NUMBER>
 * 2: Day <NUMBER>
 * 3: Hour <NUMBER>
 * 4: Minute <NUMBER>
 *
 * Return Value:
 * 0: Day <NUMBER>
 * 1: Minute of the day <NUMBER>
 *
 * Example:
 * date call ace_phone_fnc_getDate
 *
 * Public: No
 */

params ["_year", "_month", "_day", "_hour", "_minute"];

private _years = _year - 1;
private _isLeapYear = _year % 4 == 0 && {_year % 100 != 0 || {_year % 400 == 0}};
private _days = _years * 365 + floor (_years / 4) - floor (_years / 100) + floor (_years / 400);
_days = _days + ([0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334] select (_month - 1)) + _day;

if (_isLeapYear && {_month > 2}) then {
    _days = _days + 1;
};

[_days, _hour * 60 + _minute] // return
