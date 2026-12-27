#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a press of one of the four buttons of the wristwatch.
 * Light: Switches on the light. Starts setting the alarm or the timer and selects the next value. Resets the stopped stopwatch.
 * Mode: Switches between time, date, alarm, timer and stopwatch. Ends setting a value.
 * Start: Starts and stops the timer or the stopwatch, switches the alarm on and off, switches through 12 and 24 hours with degrees Celsius and Fahrenheit, and between month-day and day-month. Increases the value that is being set.
 * Mute: Switches the beeps of the buttons off and on. While they are off, alarm and timer only give a single short beep.
 * A press that does more than switching on the light beeps, unless the watch is muted.
 *
 * Arguments:
 * 0: Button (0: light, 1: mode, 2: start, 3: mute) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * 1 call ace_wristwatch_fnc_buttonPressed
 *
 * Public: No
 */

params ["_button"];

// Any button silences the alarm
if (call FUNC(silence)) exitWith {};

if (_button == BUTTON_MUTE) exitWith {
    GVAR(muted) = !GVAR(muted);

    // Confirms that the buttons beep again
    if (!GVAR(muted)) then {
        [QPATHTO_R(sounds\button.ogg), BUTTON_DISTANCE] call FUNC(playSound);
    };
};

// Buttons beep, but the light button stays silent while it only switches on the light
private _beep = _button != BUTTON_LIGHT || {GVAR(setField) >= 0} || {
    switch (GVAR(mode)) do {
        case MODE_ALARM: {true};
        case MODE_TIMER: {GVAR(timerEndTime) < 0};
        case MODE_STOPWATCH: {GVAR(stopwatchStartTime) < 0};
        default {false};
    }
};

switch (_button) do {
    case BUTTON_LIGHT: {
        GVAR(lightEndTime) = CBA_missionTime + LIGHT_DURATION;

        // Select the next value, the alarm has hours and minutes, the timer has seconds too
        if (GVAR(setField) >= 0) exitWith {
            INC(GVAR(setField));

            if (GVAR(setField) >= [2, 3] select (GVAR(mode) == MODE_TIMER)) then {
                GVAR(setField) = -1;
            };
        };

        switch (GVAR(mode)) do {
            case MODE_ALARM: {
                GVAR(setField) = 0;
            };
            case MODE_TIMER: {
                if (GVAR(timerEndTime) < 0) then {
                    GVAR(timerRemaining) = GVAR(timerDuration);
                    GVAR(setField) = 0;
                };
            };
            case MODE_STOPWATCH: {
                if (GVAR(stopwatchStartTime) < 0) then {
                    GVAR(stopwatchElapsed) = 0;
                };
            };
        };
    };
    case BUTTON_MODE: {
        if (GVAR(setField) >= 0) exitWith {
            GVAR(setField) = -1;
        };

        GVAR(mode) = (GVAR(mode) + 1) % MODE_COUNT;
    };
    case BUTTON_START: {
        if (GVAR(setField) >= 0) exitWith {
            1 call FUNC(adjust);
        };

        switch (GVAR(mode)) do {
            case MODE_TIME: {
                // 24 h and Celsius, 12 h and Celsius, 24 h and Fahrenheit, 12 h and Fahrenheit
                GVAR(use24h) = !GVAR(use24h);

                if (GVAR(use24h)) then {
                    GVAR(useFahrenheit) = !GVAR(useFahrenheit);
                    profileNamespace setVariable [QGVAR(useFahrenheit), GVAR(useFahrenheit)];
                };

                profileNamespace setVariable [QGVAR(use24h), GVAR(use24h)];
            };
            case MODE_DATE: {
                GVAR(dayFirst) = !GVAR(dayFirst);
                profileNamespace setVariable [QGVAR(dayFirst), GVAR(dayFirst)];
            };
            case MODE_ALARM: {
                false call FUNC(toggleAlarm);
            };
            case MODE_TIMER: {
                false call FUNC(toggleTimer);
            };
            case MODE_STOPWATCH: {
                if (GVAR(stopwatchStartTime) < 0) then {
                    GVAR(stopwatchStartTime) = CBA_missionTime;
                } else {
                    GVAR(stopwatchElapsed) = GVAR(stopwatchElapsed) + CBA_missionTime - GVAR(stopwatchStartTime);
                    GVAR(stopwatchStartTime) = -1;
                };
            };
        };
    };
};

if (_beep && {!GVAR(muted)}) then {
    [QPATHTO_R(sounds\button.ogg), BUTTON_DISTANCE] call FUNC(playSound);
};
