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

GVAR(explosive) = _explosive;

// Countdown is stored in seconds, time of detonation in minutes of the day. Whichever was set last is stored and determines the other one
_display setVariable [QGVAR(clockTime), dayTime * 60];
_display setVariable [QGVAR(clockMode), false];
_display setVariable [QGVAR(timerValue), GVAR(customTimerDefault) max GVAR(customTimerMin) min GVAR(customTimerMax)];

// Keep the dialog in the center if only its left half is shown
if !(ACE_player call FUNC(hasClock)) then {
    {
        _x ctrlSetPositionX ((ctrlPosition _x select 0) + 6.5 * GUI_GRID_W);
        _x ctrlCommit 0;
    } forEach ((allControls _display) select {isNull ctrlParentControlsGroup _x});
};

{
    private _slider = _display displayCtrl _x;

    // Update slider speed to 1s / 1min
    _slider sliderSetSpeed [1, 1];

    // Not raised if the position is set by script
    _slider ctrlAddEventHandler ["SliderPosChanged", {
        params ["_slider", "_position"];

        [ctrlParent _slider, ctrlIDC _slider == IDC_TIMER_CLOCK_SLIDER, _position] call FUNC(setTimerValue);
    }];
} forEach [IDC_TIMER_SLIDER, IDC_TIMER_CLOCK_SLIDER];

// Add confirm button action
(_display displayCtrl IDC_TIMER_CONFIRM) ctrlAddEventHandler ["ButtonClick", {
    params ["_button"];

    private _display = ctrlParent _button;
    private _clockMode = _display getVariable QGVAR(clockMode);
    private _time = _display getVariable QGVAR(timerValue);

    if (_clockMode) then {
        private _now = ([_display getVariable QGVAR(clockTime)] call FUNC(getTimerClockRange)) select 0;
        _time = ((_time - _now) * 60 / timeMultiplier) max GVAR(customTimerMin) min GVAR(customTimerMax);
    };

    // A countdown in in-game time has to follow the in-game clock too. Without a time multiplier there is nothing to adjust for
    private _adjust = cbChecked (_display displayCtrl IDC_TIMER_ADJUST) && {ctrlShown (_display displayCtrl IDC_TIMER_MULTIPLIER_GROUP)};
    private _explosive = GVAR(explosive);

    [
        ACE_player,
        getPosATL _explosive,
        _explosive getVariable QGVAR(direction),
        _explosive getVariable QGVAR(class),
        "Timer",
        [_time, _clockMode || _adjust],
        _explosive
    ] call FUNC(placeExplosive);

    closeDialog 0;
}];

// Add EH to allow for changing values by scrolling, changes the side of the dialog the mouse is on
_display displayAddEventHandler ["MouseZChanged", {
    params ["_display", "_scroll"];

    private _change = round _scroll;

    if (cba_events_control) then {
        _change = _change * 10;
    };

    private _clockGroup = _display displayCtrl IDC_TIMER_CLOCK_GROUP;
    private _isClock = ctrlShown _clockGroup && {(ctrlMousePosition _clockGroup select 0) >= 0};
    private _slider = _display displayCtrl ([IDC_TIMER_SLIDER, IDC_TIMER_CLOCK_SLIDER] select _isClock);

    if (!ctrlEnabled _slider) exitWith {};

    (sliderRange _slider) params ["_min", "_max"];
    private _position = (floor sliderPosition _slider + _change) max _min min _max;

    _slider sliderSetPosition _position;
    [_display, _isClock, _position] call FUNC(setTimerValue);
}];

// Add PFH to update the UI (delay of 0.1s)
// Done like this to avoid flicker that would happen when rapidly changing values through EH method
[_display] call FUNC(updateTimerUI);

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

    [_display] call FUNC(updateTimerUI);
}, 0.1, _display] call CBA_fnc_addPerFrameHandler;

true // return
