#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Increases or decreases the value of the alarm or the timer that is being set. Values wrap around.
 *
 * Arguments:
 * 0: Direction, positive to increase, negative to decrease <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * 1 call ace_wristwatch_fnc_adjust
 *
 * Public: No
 */

params ["_direction"];

if (GVAR(setField) < 0 || {_direction == 0}) exitWith {};

private _change = [-1, 1] select (_direction > 0);

GVAR(lastAdjustTime) = diag_tickTime;

switch (GVAR(mode)) do {
    case MODE_ALARM: {
        private _limit = [24, 60] select GVAR(setField);

        GVAR(alarmTime) set [GVAR(setField), ((GVAR(alarmTime) select GVAR(setField)) + _change + _limit) % _limit];
    };
    case MODE_TIMER: {
        private _duration = GVAR(timerDuration);
        private _values = [floor (_duration / 3600), floor (_duration / 60) % 60, _duration % 60];
        private _limit = [24, 60, 60] select GVAR(setField);

        _values set [GVAR(setField), ((_values select GVAR(setField)) + _change + _limit) % _limit];
        _values params ["_hours", "_minutes", "_seconds"];

        GVAR(timerDuration) = _hours * 3600 + _minutes * 60 + _seconds;
        GVAR(timerRemaining) = GVAR(timerDuration);
    };
};
