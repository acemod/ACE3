#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns what Snake shows.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Content of the display, see FUNC(updateDisplay) <ARRAY>
 *
 * Example:
 * call ace_phone_fnc_drawSnake
 *
 * Public: No
 */

if (GVAR(snake) isEqualTo []) exitWith {
    [LLSTRING(Snake), call FUNC(getSnakeBest), "", LLSTRING(Snake_NewGame), LLSTRING(Back), [[]]]
};

([
    [LLSTRING(Snake_Over), LLSTRING(Snake_NewGame)],
    [LLSTRING(Snake_Pause), LLSTRING(Continue)],
    [LLSTRING(Snake), LLSTRING(Snake_Pause)]
] select GVAR(snakeState)) params ["_title", "_softkey"];

[format ["%1: %2", _title, SNAKE_SCORE], "", "", _softkey, LLSTRING(Back), [GVAR(snake), [GVAR(snakeFood)]]] // return
