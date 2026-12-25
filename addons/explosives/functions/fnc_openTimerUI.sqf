#include "..\script_component.hpp"
/*
 * Author: mharis001
 * Opens the Explosive Timer UI for given explosive.
 *
 * Arguments:
 * 0: Explosive <OBJECT>
 *
 * Return Value:
 * True <BOOL>
 *
 * Example:
 * cursorObject call ace_explosives_fnc_openTimerUI
 *
 * Public: No
 */

params ["_explosive"];
TRACE_1("Opening timer UI",_explosive);

createDialog QGVAR(timerUI);
private _display = uiNamespace getVariable [QGVAR(timerDisplay), displayNull];

// Update slider speed to 1s
(_display displayCtrl IDC_TIMER_SLIDER) sliderSetSpeed [1, 1];
(_display displayCtrl IDC_TIMER_SLIDER) sliderSetRange [GVAR(customTimerMin), GVAR(customTimerMax)];
(_display displayCtrl IDC_TIMER_SLIDER) sliderSetPosition (GVAR(customTimerDefault) max GVAR(customTimerMin) min GVAR(customTimerMax));

// The mode button switches between a countdown and a time of day, the slider holds seconds or minutes of the day respectively
_display setVariable [QGVAR(clockMode), false];
_display setVariable [QGVAR(clockTime), dayTime * 60];

(_display displayCtrl IDC_TIMER_MODE) ctrlAddEventHandler ["ButtonClick", {
    params ["_button"];

    private _display = ctrlParent _button;
    private _slider = _display displayCtrl IDC_TIMER_SLIDER;
    private _clockMode = !(_display getVariable QGVAR(clockMode));

    ([_display getVariable QGVAR(clockTime)] call FUNC(getTimerClockRange)) params ["_now", "_min", "_max"];

    // Keep the selected point in time when switching
    private _value = sliderPosition _slider;

    if (_clockMode) then {
        _value = round (_now + _value * timeMultiplier / 60);
    } else {
        _value = round ((_value - _now) * 60 / timeMultiplier);
        _min = GVAR(customTimerMin);
        _max = GVAR(customTimerMax);
    };

    _slider sliderSetRange [_min, _max];
    _slider sliderSetPosition (_value max _min min _max);

    _display setVariable [QGVAR(clockMode), _clockMode];
    _button ctrlSetText ([LLSTRING(TimerUseClock), LLSTRING(TimerUseCountdown)] select _clockMode);
}];

// Add confirm button action
GVAR(explosive) = _explosive;

(_display displayCtrl IDC_TIMER_CONFIRM) ctrlAddEventHandler ["ButtonClick", {
    params ["_button"];

    private _display = ctrlParent _button;
    private _time = floor sliderPosition (_display displayCtrl IDC_TIMER_SLIDER);

    private _clockMode = _display getVariable QGVAR(clockMode);

    if (_clockMode) then {
        private _now = ([_display getVariable QGVAR(clockTime)] call FUNC(getTimerClockRange)) select 0;
        _time = ((_time - _now) * 60 / timeMultiplier) max GVAR(customTimerMin) min GVAR(customTimerMax);
    };

    private _explosive = GVAR(explosive);

    [
        ACE_player,
        getPosATL _explosive,
        _explosive getVariable QGVAR(direction),
        _explosive getVariable QGVAR(class),
        "Timer",
        [_time, _clockMode],
        _explosive
    ] call FUNC(placeExplosive);

    closeDialog 0;
}];

// Add EH to allow for changing values by scrolling
_display displayAddEventHandler ["MouseZChanged", {
    params ["_display", "_scroll"];

    private _change = round _scroll;

    if (cba_events_control) then {
        _change = _change * 10;
    };

    private _slider = _display displayCtrl IDC_TIMER_SLIDER;
    (sliderRange _slider) params ["_min", "_max"];
    _slider sliderSetPosition ((sliderPosition _slider + _change) max _min min _max);
}];

// Add PFH to update the digit display (delay of 0.1s)
// Done like this to avoid flicker that would happen when rapidly changing values through EH method
[{
    params ["_display", "_pfhID"];

    if (isNull _display || {!alive ACE_player}) exitWith {
        _pfhID call CBA_fnc_removePerFrameHandler;
    };

    // Make sure explosive still exists and is near player
    if (!alive GVAR(explosive) || {(ACE_player distance GVAR(explosive)) > 5}) exitWith {
        INFO_2("%1's explosive %2 became invalid",ACE_player,GVAR(explosive));

        _pfhID call CBA_fnc_removePerFrameHandler;

        closeDialog 0;
    };

    ([_display getVariable QGVAR(clockTime)] call FUNC(getTimerClockRange)) params ["_now", "_min", "_max"];
    _display setVariable [QGVAR(clockTime), _now];

    private _slider = _display displayCtrl IDC_TIMER_SLIDER;
    private _modeButton = _display displayCtrl IDC_TIMER_MODE;

    // A time of day can only be set by units that can read the time. Time limits can also be too short to contain a full minute
    private _hasClock = ACE_player call FUNC(hasClock);
    private _canUseClock = _hasClock && {_min <= _max};

    if (_display getVariable QGVAR(clockMode) && {!_canUseClock}) then {
        private _timeLeft = round ((sliderPosition _slider - _now) * 60 / timeMultiplier);

        _display setVariable [QGVAR(clockMode), false];
        _slider sliderSetRange [GVAR(customTimerMin), GVAR(customTimerMax)];
        _slider sliderSetPosition (_timeLeft max GVAR(customTimerMin) min GVAR(customTimerMax));
        _modeButton ctrlSetText LLSTRING(TimerUseClock);
    };

    _modeButton ctrlEnable _canUseClock;

    private _info = if (_display getVariable QGVAR(clockMode)) then {
        // Possible times move on with the clock
        if (sliderRange _slider isNotEqualTo [_min, _max]) then {
            private _position = sliderPosition _slider;
            _slider sliderSetRange [_min, _max];
            _slider sliderSetPosition (_position max _min min _max);
        };

        // Minutes are negative if the clock was set back over midnight
        private _time = floor sliderPosition _slider;
        private _minuteOfDay = (_time % MINUTES_PER_DAY + MINUTES_PER_DAY) % MINUTES_PER_DAY;
        [_display, floor (_minuteOfDay / 60), _minuteOfDay % 60] call FUNC(setTimerDigits);

        private _delay = ceil ((_time - _now) * 60 / timeMultiplier);
        format [LLSTRING(TimerDetonatesIn), format ["%1:%2", floor (_delay / 60), [_delay % 60, 2] call CBA_fnc_formatNumber]]
    } else {
        private _time = floor sliderPosition _slider;
        [_display, floor (_time / 60), _time % 60] call FUNC(setTimerDigits);

        if (!_hasClock) exitWith {""};

        format [LLSTRING(TimerDetonatesAt), [(dayTime + _time * timeMultiplier / 3600) % 24, "HH:MM:SS"] call BIS_fnc_timeToString]
    };

    (_display displayCtrl IDC_TIMER_INFO) ctrlSetText _info;

    private _currentTime = if (_hasClock) then {
        format [LLSTRING(TimerCurrentTime), [dayTime, "HH:MM:SS"] call BIS_fnc_timeToString]
    } else {
        LLSTRING(TimerNoClock)
    };

    (_display displayCtrl IDC_TIMER_NOW) ctrlSetText _currentTime;
}, 0.1, _display] call CBA_fnc_addPerFrameHandler;

true // return
