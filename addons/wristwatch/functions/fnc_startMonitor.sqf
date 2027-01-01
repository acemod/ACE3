#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Watches the alarm and the timer and rings when one of them is due. Stops by itself once the alarm is off and the timer isn't running.
 * The alarm follows the time of day of the mission, the timer counts seconds of mission time.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_wristwatch_fnc_startMonitor
 *
 * Public: No
 */

if (GVAR(monitorPFH) != -1) exitWith {};

GVAR(lastDayTime) = dayTime;

GVAR(monitorPFH) = [{
    params ["", "_pfhID"];

    if (!GVAR(alarmEnabled) && {GVAR(timerEndTime) < 0}) exitWith {
        _pfhID call CBA_fnc_removePerFrameHandler;
        GVAR(monitorPFH) = -1;
    };

    if (GVAR(timerEndTime) >= 0 && {CBA_missionTime >= GVAR(timerEndTime)}) then {
        GVAR(timerEndTime) = -1;
        GVAR(timerRemaining) = GVAR(timerDuration);

        call FUNC(ring);
    };

    private _dayTime = dayTime;

    if (GVAR(alarmEnabled)) then {
        GVAR(alarmTime) params ["_hour", "_minute"];

        // Hours since the last check and from the last check to the alarm, both across midnight
        private _passed = (_dayTime - GVAR(lastDayTime) + 24) % 24;
        private _untilAlarm = (_hour + _minute / 60 - GVAR(lastDayTime) + 24) % 24;

        // A big step is a change of the date and not time passing, the alarm doesn't ring then
        if (_passed < 0.5 && {_untilAlarm > 0} && {_untilAlarm <= _passed}) then {
            call FUNC(ring);
        };
    };

    GVAR(lastDayTime) = _dayTime;
}, 0.2] call CBA_fnc_addPerFrameHandler;
