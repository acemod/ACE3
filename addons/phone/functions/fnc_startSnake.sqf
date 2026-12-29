#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Starts a new game of Snake or continues the current one.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_startSnake
 *
 * Public: No
 */

if (GVAR(snakeState) == SNAKE_OVER) then {
    private _head = floor (FIELD_ROWS / 2) * FIELD_COLUMNS + SNAKE_LENGTH;

    GVAR(snake) = [];
    for "_i" from 0 to SNAKE_LENGTH - 1 do {
        GVAR(snake) pushBack (_head - _i);
    };

    GVAR(snakeDirection) = [1, 0];
    GVAR(snakeTurns) = [];
    call FUNC(placeFood);
};

GVAR(snakeState) = SNAKE_RUNNING;
GVAR(snakeID) = GVAR(snakeID) + 1;

[LINKFUNC(stepSnake), GVAR(snakeID), SNAKE_INTERVAL] call CBA_fnc_waitAndExecute;
