#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns what an alarm or the timer shows.
 *
 * Arguments:
 * 0: CLOCK_ALARM, CLOCK_TIMER or CLOCK_REAL <NUMBER>
 *
 * Return Value:
 * Content of the display, see FUNC(updateDisplay) <ARRAY>
 *
 * Example:
 * [0] call ace_phone_fnc_drawClock
 *
 * Public: No
 */

params ["_clock"];

private _isTimer = _clock == CLOCK_TIMER;
private _title = [LLSTRING(Alarm), LLSTRING(Timer), LLSTRING(RealTime)] select _clock;
private _time = [GVAR(device), _clock] call FUNC(getAlarmText);

// Shows the current time until an alarm is entered
if (_clock == CLOCK_REAL && {GVAR(input) == ""}) exitWith {
    systemTime params ["", "", "", "_hour", "_minute", "_second"];

    [
        _title,
        format ["%1:%2", [_hour * 60 + _minute] call FUNC(formatClock), [_second, 2] call CBA_fnc_formatNumber],
        format ["%1: %2", LLSTRING(Alarm), [_time, "__:__"] select (_time == "")],
        [LLSTRING(Delete), ""] select (_time == "")
    ]
};

if (GVAR(input) == "" && {_time != ""}) exitWith {
    [_title, _time, "", [LLSTRING(Delete), LLSTRING(Stop)] select _isTimer]
};

private _count = count GVAR(input);
private _digits = GVAR(input) + ("____" select [_count]);
private _isComplete = _count == 4 && {!_isTimer || {parseNumber GVAR(input) > 0}};

[
    _title,
    format ["%1:%2", _digits select [0, 2], _digits select [2]],
    [LLSTRING(Alarm_Format), LLSTRING(Timer_Format)] select _isTimer,
    ["", [LLSTRING(Save), LLSTRING(Start)] select _isTimer] select _isComplete,
    [LLSTRING(Delete), LLSTRING(Back)] select (_count == 0)
] // return
