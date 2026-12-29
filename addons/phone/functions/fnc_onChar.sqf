#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles characters typed on the keyboard while writing.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 * 1: Character code <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [displayNull, 65] call ace_phone_fnc_onChar
 *
 * Public: No
 */

params ["", "_code"];

// Enter and backspace are handled as keys of the phone
if (!GVAR(directInput) || {GVAR(state) != STATE_TEXT} || {_code < 32} || {_code == 127}) exitWith {};

if (count GVAR(text) >= call FUNC(getTextLimit)) exitWith {};

GVAR(tap) = [];
GVAR(text) pushBack _code;

// Shares the array, so the draft always has the current text
if (!GVAR(isContact)) then {
    GVAR(draft) = [GVAR(recipient), GVAR(text)];
};

call FUNC(updateDisplay);
