#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sets the countdown or the time of detonation in the Explosive Timer UI.
 * The one that was set last stays as it is, the other one is derived from it by ace_explosives_fnc_updateTimerUI.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 * 1: Set the time of detonation instead of the countdown <BOOL>
 * 2: Position of the respective slider: minutes of the day or seconds of the countdown as shown <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_display, false, 60] call ace_explosives_fnc_setTimerValue
 *
 * Public: No
 */

params ["_display", "_clockMode", "_value"];

_value = floor _value;

if (_clockMode) then {
    ([_display getVariable QGVAR(clockTime)] call FUNC(getTimerClockRange)) params ["", "_min", "_max"];

    _value = _value max _min min _max;
} else {
    // Countdown is stored in real time
    _value = (_value / (_display getVariable [QGVAR(countdownFactor), 1])) max GVAR(customTimerMin) min GVAR(customTimerMax);
};

_display setVariable [QGVAR(clockMode), _clockMode];
_display setVariable [QGVAR(timerValue), _value];
