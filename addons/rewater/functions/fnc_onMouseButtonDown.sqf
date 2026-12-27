#include "..\script_component.hpp"
/*
 * Author: Dystopian, Zorn
 * Mouse button down event.
 *
 * Arguments:
 * 0: Display (not used) <DISPLAY>
 * 1: Mouse button <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [displayNull, 0] call ace_rewater_fnc_onMouseButtonDown
 *
 * Public: No
 */

params ["", "_button"];

private _unit = ACE_player;
private _nozzle = _unit getVariable [QGVAR(nozzle), objNull];

if (_button > 1 || {isNull _nozzle}) exitWith {};

getCursorObjectParams params ["_cursorObject", "", "_distance"];

// RMB
if (_button == 1) exitWith {
    if (
        !isNull _cursorObject
        && {_distance < WATER_NOZZLE_ACTION_DISTANCE}
        && {[_unit, _cursorObject] call FUNC(canReturnNozzle)}
    ) then {
        [_unit, _cursorObject] call FUNC(returnNozzle);
    } else {
        [_unit, _nozzle] call FUNC(dropNozzle);
    };
};

// LMB
private _virtualPosASL = (eyePos _unit) vectorAdd (positionCameraToWorld [0, 0, 0.6]) vectorDiff (positionCameraToWorld [0, 0, 0]);

if (cameraView == "EXTERNAL") then {
    _virtualPosASL = _virtualPosASL vectorAdd ((positionCameraToWorld [0.3, 0, 0]) vectorDiff (positionCameraToWorld [0, 0, 0]));
};

if (
    !isNull _cursorObject
    && {_distance < WATER_NOZZLE_ACTION_DISTANCE}
    && {[_cursorObject, _nozzle] call FUNC(canConnectNozzle)}
    && {!lineIntersects [eyePos _unit, _virtualPosASL, _unit]}
) then {
    [_unit, _cursorObject, _virtualPosASL, _nozzle] call FUNC(connectNozzleAction);
};
