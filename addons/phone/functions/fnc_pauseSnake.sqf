#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Pauses Snake when the player leaves the game.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_pauseSnake
 *
 * Public: No
 */

if (GVAR(snakeState) == SNAKE_RUNNING) then {
    GVAR(snakeState) = SNAKE_PAUSED;
};
