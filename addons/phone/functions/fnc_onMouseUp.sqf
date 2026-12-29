#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a mouse button being released.
 *
 * Arguments:
 * 0: Key or display <CONTROL or DISPLAY> (not used)
 * 1: Mouse button <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_ctrlKey, 0] call ace_phone_fnc_onMouseUp
 *
 * Public: No
 */

params ["", "_button"];

if (_button != 0) exitWith {};

GVAR(mouse) = [false, diag_frameNo];
[INPUT_MOUSE] call FUNC(releaseKey);
