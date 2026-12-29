#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the text for the best result in Snake.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Text <STRING>
 *
 * Example:
 * call ace_phone_fnc_getSnakeBest
 *
 * Public: No
 */

format ["%1: %2", LLSTRING(Snake_Best), GVAR(snakeBest)] // return
