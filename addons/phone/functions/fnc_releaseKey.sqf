#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a key of the phone being released.
 *
 * Arguments:
 * 0: DIK code or INPUT_MOUSE <NUMBER> (default: INPUT_MOUSE)
 *
 * Return Value:
 * None
 *
 * Example:
 * [3] call ace_phone_fnc_releaseKey
 *
 * Public: No
 */

params [["_input", INPUT_MOUSE]];

// Another key has been pressed in the meantime
if (_input != GVAR(holdInput)) exitWith {};

GVAR(holdID) = GVAR(holdID) + 1;

if (GVAR(heldArrow) == "") exitWith {};

GVAR(heldArrow) = "";

if (GVAR(state) != STATE_IDLE) exitWith {};

[STATE_LIST, LIST_QUICK] call FUNC(openScreen);
call FUNC(updateDisplay);
