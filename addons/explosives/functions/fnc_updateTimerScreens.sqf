#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Updates the screens on all explosives with a running timer.
 * Removes the screens of explosives that are gone, and all screens if the setting is turned off.
 *
 * Arguments:
 * 0: Not used
 * 1: PFH ID <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [ace_explosives_fnc_updateTimerScreens, 0.25] call CBA_fnc_addPerFrameHandler
 *
 * Public: No
 */

params ["", "_pfhID"];

private _cameraPos = positionCameraToWorld [0, 0, 0];

GVAR(timerScreens) = GVAR(timerScreens) select {
    _x params ["_explosive", "_endTime", "_object", "_uiName", "_offset", "_placement", "_clockTarget"];

    // Detonated, defused or deleted, or the setting was turned off
    if (isNull _explosive || {!GVAR(showTimerScreen)}) then {
        deleteVehicle _object;
        GVAR(timerScreensUnused) pushBack _uiName;

        false
    } else {
        _x set [5, [_object, _explosive, _offset, _placement] call FUNC(placeTimerScreen)];

        // Display only exists once the texture has been rendered
        private _display = findDisplay _uiName;

        if (!isNull _display && {_object distance _cameraPos < TIMER_SCREEN_RANGE}) then {
            // Read off the in-game clock if the timer follows it, so that the screen only ticks faster or slower if the time multiplier changes
            private _timeLeft = if (_clockTarget isEqualTo []) then {
                _endTime - CBA_missionTime
            } else {
                _clockTarget call FUNC(getClockTimeLeft)
            };

            _timeLeft = ceil (_timeLeft max 0);

            // Hours and minutes if there are too many minutes for two digits
            if (_timeLeft >= 6000) then {
                _timeLeft = floor (_timeLeft / 60);
            };

            [_display, floor (_timeLeft / 60) min 99, _timeLeft % 60] call FUNC(setTimerDigits);

            displayUpdate _display;
        };

        true
    };
};

if (GVAR(timerScreens) isEqualTo []) then {
    _pfhID call CBA_fnc_removePerFrameHandler;
};
