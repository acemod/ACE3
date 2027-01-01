#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Starts or pauses the timer of the wristwatch.
 *
 * Arguments:
 * 0: Beep and show the new state as a hint, for when it isn't done with the buttons of the watch <BOOL> (default: false)
 *
 * Return Value:
 * Timer is running <BOOL>
 *
 * Example:
 * true call ace_wristwatch_fnc_toggleTimer
 *
 * Public: No
 */

params [["_feedback", false, [false]]];

if (GVAR(timerEndTime) < 0) then {
    if (GVAR(timerRemaining) > 0) then {
        GVAR(timerEndTime) = CBA_missionTime + GVAR(timerRemaining);

        call FUNC(startMonitor);
    };
} else {
    GVAR(timerRemaining) = (GVAR(timerEndTime) - CBA_missionTime) max 0;
    GVAR(timerEndTime) = -1;
};

private _running = GVAR(timerEndTime) >= 0;

if (_feedback) then {
    if (!GVAR(muted)) then {
        [QPATHTO_R(sounds\button.ogg), BUTTON_DISTANCE] call FUNC(playSound);
    };

    private _hint = [LLSTRING(TimerStopHint), LLSTRING(TimerStartHint)] select _running;

    // Rounded up like on the LCD
    [[_hint, [ceil GVAR(timerRemaining), "H:MM:SS"] call CBA_fnc_formatElapsedTime]] call EFUNC(common,displayTextStructured);
};

_running
