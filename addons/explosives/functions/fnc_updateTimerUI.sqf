#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Updates the Explosive Timer UI: both displays and sliders, the note about the time multiplier and the layout.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_display] call ace_explosives_fnc_updateTimerUI
 *
 * Public: No
 */

params ["_display"];

([_display getVariable QGVAR(clockTime)] call FUNC(getTimerClockRange)) params ["_now", "_min", "_max"];
_display setVariable [QGVAR(clockTime), _now];

// Time of detonation is only available to units that can read the time. Time limits can also be too short to contain a full minute
private _hasClock = ACE_player call FUNC(hasClock);
private _canUseClock = _hasClock && {_min <= _max};

private _clockMode = _display getVariable QGVAR(clockMode);
private _value = _display getVariable QGVAR(timerValue);

if (_clockMode) then {
    if (_canUseClock) then {
        // Possible times move on with the clock
        _value = _value max _min min _max;
    } else {
        _clockMode = false;
        _value = ((_value - _now) * 60 / timeMultiplier) max GVAR(customTimerMin) min GVAR(customTimerMax);
        _display setVariable [QGVAR(clockMode), false];
    };

    _display setVariable [QGVAR(timerValue), _value];
};

// Time until detonation in real time
private _delay = if (_clockMode) then {
    (_value - _now) * 60 / timeMultiplier
} else {
    _value
};

// Countdown is shown in the time the timer runs in, just like on the screen of the explosive: a time of detonation always follows the in-game clock
private _inGameTime = _clockMode || {cbChecked (_display displayCtrl IDC_TIMER_ADJUST)};
private _factor = [1, timeMultiplier] select _inGameTime;
_display setVariable [QGVAR(countdownFactor), _factor];

private _countdown = round (_delay * _factor);
private _detonationTime = [_now + _delay * timeMultiplier / 60, _value] select _clockMode;

// Sliders, the one that was moved last is left alone unless its range changes, as it can still be dragged
private _fnc_updateSlider = {
    params ["_idc", "_range", "_position", "_isSelected"];

    private _slider = _display displayCtrl _idc;
    private _rangeChanged = sliderRange _slider isNotEqualTo _range;

    if (_rangeChanged) then {
        _slider sliderSetRange _range;
    };

    if (_rangeChanged || !_isSelected) then {
        _slider sliderSetPosition _position;
    };
};

private _minCountdown = ceil (GVAR(customTimerMin) * _factor);
[IDC_TIMER_SLIDER, [_minCountdown, _minCountdown max floor (GVAR(customTimerMax) * _factor)], _countdown, !_clockMode] call _fnc_updateSlider;

if (_canUseClock) then {
    [IDC_TIMER_CLOCK_SLIDER, [_min, _max], _detonationTime, _clockMode] call _fnc_updateSlider;
};

(_display displayCtrl IDC_TIMER_CLOCK_SLIDER) ctrlEnable _canUseClock;

// Digits, hours and minutes if there are too many minutes for two digits
private _shown = [_countdown, floor (_countdown / 60)] select (_countdown >= 6000);
[_display, floor (_shown / 60) min 99, _shown % 60] call FUNC(setTimerDigits);

// Minutes are negative if the clock was set back over midnight
private _minuteOfDay = (floor _detonationTime % MINUTES_PER_DAY + MINUTES_PER_DAY) % MINUTES_PER_DAY;
[_display, floor (_minuteOfDay / 60), _minuteOfDay % 60, TIMER_CLOCK_DIGIT_IDCs] call FUNC(setTimerDigits);

// The one that stays as it is, is brighter
{
    _x params ["_idcs", "_isSelected"];

    private _color = [[0.6, 0.05, 0.05, 1], [1, 0.05, 0.05, 1]] select _isSelected;

    {
        (_display displayCtrl _x) ctrlSetTextColor _color;
    } forEach _idcs;
} forEach [
    [TIMER_DIGIT_IDCs + [IDC_TIMER_SEPARATOR], !_clockMode],
    [TIMER_CLOCK_DIGIT_IDCs + [IDC_TIMER_CLOCK_SEPARATOR], _clockMode]
];

private _currentTime = if (_hasClock) then {
    [dayTime, "HH:MM:SS"] call BIS_fnc_timeToString
} else {
    LLSTRING(TimerNoClock)
};

(_display displayCtrl IDC_TIMER_NOW) ctrlSetText _currentTime;

// The one that was set last determines when the explosive detonates
private _mode = [LLSTRING(TimerCountdown), LLSTRING(TimerDetonationTime)] select _clockMode;
(_display displayCtrl IDC_TIMER_MODE) ctrlSetText format [LLSTRING(TimerMode), _mode];

// Time multiplier
private _showMultiplier = abs (timeMultiplier - 1) > 0.001;
private _multiplier = round (timeMultiplier * 100) / 100;

private _label = LLSTRING(TimerCountdown);

if (_showMultiplier) then {
    _label = [LLSTRING(TimerCountdownRealTime), LLSTRING(TimerCountdownInGameTime)] select _inGameTime;

    (_display displayCtrl IDC_TIMER_MULTIPLIER_TEXT) ctrlSetText format [LLSTRING(TimerMultiplier), _multiplier];
};

(_display displayCtrl IDC_TIMER_LABEL) ctrlSetText _label;

// Only a countdown can run in either time
(_display displayCtrl IDC_TIMER_ADJUST) ctrlEnable !_clockMode;
(_display displayCtrl IDC_TIMER_ADJUST_TEXT) ctrlSetTextColor [1, 1, 1, [1, 0.4] select _clockMode];

// Layout
private _layout = [_hasClock, _showMultiplier, _multiplier];

if (_layout isEqualTo (_display getVariable [QGVAR(layout), []])) exitWith {};

_display setVariable [QGVAR(layout), _layout];

// Only a countdown can be set without a clock, so there is no need to show the mode
{
    (_display displayCtrl _x) ctrlShow _hasClock;
} forEach [IDC_TIMER_CLOCK_GROUP, IDC_TIMER_MODE];

(_display displayCtrl IDC_TIMER_MULTIPLIER_GROUP) ctrlShow _showMultiplier;

(_display displayCtrl IDC_TIMER_MULTIPLIER_TEXT) ctrlSetTooltip format [LLSTRING(TimerMultiplier_Description), _multiplier, round (600 / timeMultiplier) / 10];

// Without a clock, the checkbox goes below the message
private _width = [13, 26] select _hasClock;
private _multiplierHeight = [2.8, 1.6] select _hasClock;
private _adjustX = [0.5, 13.5] select _hasClock;
private _adjustY = [1.5, 0.3] select _hasClock;
private _buttonWidth = (_width - 0.1) / 2;

// Relative to the header, as the dialog can be moved
(ctrlPosition (_display displayCtrl IDC_TIMER_HEADER)) params ["_left", "_top"];
private _buttonY = _top + (8.5 + ([0, _multiplierHeight] select _showMultiplier)) * GUI_GRID_H;

(_display displayCtrl IDC_TIMER_HEADER) ctrlSetPositionW (_width * GUI_GRID_W);
(_display displayCtrl IDC_TIMER_NOW) ctrlSetPositionX (_left + (_width - 13) * GUI_GRID_W);
(_display displayCtrl IDC_TIMER_BACKGROUND) ctrlSetPositionW (_width * GUI_GRID_W);
(_display displayCtrl IDC_TIMER_MULTIPLIER_GROUP) ctrlSetPositionW (_width * GUI_GRID_W);
(_display displayCtrl IDC_TIMER_MULTIPLIER_GROUP) ctrlSetPositionH (_multiplierHeight * GUI_GRID_H);
(_display displayCtrl IDC_TIMER_ADJUST) ctrlSetPositionX (_adjustX * GUI_GRID_W);
(_display displayCtrl IDC_TIMER_ADJUST) ctrlSetPositionY (_adjustY * GUI_GRID_H);
(_display displayCtrl IDC_TIMER_ADJUST_TEXT) ctrlSetPositionX ((_adjustX + 1) * GUI_GRID_W);
(_display displayCtrl IDC_TIMER_ADJUST_TEXT) ctrlSetPositionY (_adjustY * GUI_GRID_H);
(_display displayCtrl IDC_TIMER_CANCEL) ctrlSetPosition [_left, _buttonY, _buttonWidth * GUI_GRID_W, GUI_GRID_H];
(_display displayCtrl IDC_TIMER_CONFIRM) ctrlSetPosition [_left + (_buttonWidth + 0.1) * GUI_GRID_W, _buttonY, _buttonWidth * GUI_GRID_W, GUI_GRID_H];

{
    (_display displayCtrl _x) ctrlCommit 0;
} forEach [IDC_TIMER_HEADER, IDC_TIMER_NOW, IDC_TIMER_BACKGROUND, IDC_TIMER_MULTIPLIER_GROUP, IDC_TIMER_ADJUST, IDC_TIMER_ADJUST_TEXT, IDC_TIMER_CANCEL, IDC_TIMER_CONFIRM];
