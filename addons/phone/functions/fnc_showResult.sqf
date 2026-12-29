#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Shows a text until the next key is pressed.
 *
 * Arguments:
 * 0: Text <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["Saved"] call ace_phone_fnc_showResult
 *
 * Public: No
 */

params ["_text"];

call FUNC(goIdle);
GVAR(state) = STATE_RESULT;
GVAR(result) = _text;
