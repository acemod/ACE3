#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles pressing a key while an alarm or the timer is open.
 *
 * Arguments:
 * 0: Key <STRING>
 * 1: CLOCK_ALARM, CLOCK_TIMER or CLOCK_REAL <NUMBER>
 *
 * Return Value:
 * Key was handled <BOOL>
 *
 * Example:
 * ["5", 0] call ace_phone_fnc_pressClockKey
 *
 * Public: No
 */

params ["_key", "_clock"];

private _isTimer = _clock == CLOCK_TIMER;
private _count = count GVAR(input);

if (_key == "clear") exitWith {
    GVAR(input) = GVAR(input) select [0, (_count - 1) max 0];

    _count > 0
};

if (_key == "select") exitWith {
    if (_count == 0) exitWith {
        switch (_clock) do {
            case CLOCK_ALARM: {GVAR(alarms) deleteAt GVAR(device)};
            case CLOCK_TIMER: {GVAR(timers) deleteAt GVAR(device)};
            case CLOCK_REAL: {[[]] call FUNC(setRealAlarm)};
        };

        true
    };

    private _total = 60 * parseNumber (GVAR(input) select [0, 2]) + parseNumber (GVAR(input) select [2]);

    if (_count < 4 || {_isTimer && {_total == 0}}) exitWith {true};

    if (_isTimer) then {
        GVAR(timers) set [GVAR(device), CBA_missionTime + _total];
    } else {
        private _isReal = _clock == CLOCK_REAL;
        (([date, systemTime] select _isReal) call FUNC(getDate)) params ["_day", "_minute"];

        // Tomorrow if the time has already passed today
        private _alarm = [_day + parseNumber (_total <= _minute), _total];

        if (_isReal) then {
            [_alarm] call FUNC(setRealAlarm);
        } else {
            GVAR(alarms) set [GVAR(device), _alarm];
        };
    };

    GVAR(input) = "";

    true
};

if (_count >= 4 || {!(_key in ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"])}) exitWith {false};

private _input = GVAR(input) + _key;
private _isValid = switch (true) do {
    case (_count == 2): {parseNumber _key < 6};
    case (_isTimer || {_count == 3}): {true};
    case (_count == 0): {parseNumber _key < 3};
    default {parseNumber _input < 24};
};

if (_isValid) then {
    GVAR(input) = _input;
};

true // return
