#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Prepares Snake. A game that is not over yet can be continued.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_openSnake
 *
 * Public: No
 */

if (GVAR(snakeState) == SNAKE_OVER) then {
    GVAR(snake) = [];
} else {
    GVAR(snakeState) = SNAKE_PAUSED;
};
