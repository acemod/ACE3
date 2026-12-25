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
    _x params ["_explosive", "_endTime", "_object", "_uiName"];

    // Detonated, defused or deleted, or the setting was turned off
    if (isNull _explosive || {!GVAR(showTimerScreen)}) then {
        deleteVehicle _object;

        false
    } else {
        // Display only exists once the texture has been rendered
        private _display = findDisplay _uiName;

        if (!isNull _display && {_object distance _cameraPos < TIMER_SCREEN_RANGE}) then {
            private _timeLeft = ceil ((_endTime - CBA_missionTime) max 0);

            // Hours and minutes if there are too many minutes for two digits, the units are shown to tell it apart
            private _showHours = _timeLeft >= 6000;

            if (_showHours) then {
                _timeLeft = floor (_timeLeft / 60);
            };

            [_display, floor (_timeLeft / 60) min 99, _timeLeft % 60] call FUNC(setTimerDigits);

            (_display displayCtrl IDC_TIMER_UNIT_LEFT) ctrlShow _showHours;
            (_display displayCtrl IDC_TIMER_UNIT_RIGHT) ctrlShow _showHours;

            displayUpdate _display;
        };

        true
    };
};

if (GVAR(timerScreens) isEqualTo []) then {
    _pfhID call CBA_fnc_removePerFrameHandler;
};
