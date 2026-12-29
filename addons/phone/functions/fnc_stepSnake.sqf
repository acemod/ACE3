#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Moves the snake by one cell and continues until the game is over or paused.
 *
 * Arguments:
 * 0: ID of the game <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * 1 call ace_phone_fnc_stepSnake
 *
 * Public: No
 */

params ["_snakeID"];

if (_snakeID != GVAR(snakeID) || {GVAR(snakeState) != SNAKE_RUNNING}) exitWith {};

// Incoming calls and alarms are shown instead of the game
if ((call FUNC(getNotice)) isNotEqualTo []) exitWith {
    GVAR(snakeState) = SNAKE_PAUSED;
    call FUNC(updateDisplay);
};

if (GVAR(snakeTurns) isNotEqualTo []) then {
    GVAR(snakeDirection) = GVAR(snakeTurns) deleteAt 0;
};

GVAR(snakeDirection) params ["_directionX", "_directionY"];
private _head = GVAR(snake) select 0;
private _x = _head % FIELD_COLUMNS + _directionX;
private _y = floor (_head / FIELD_COLUMNS) + _directionY;
private _newHead = _y * FIELD_COLUMNS + _x;
private _isEating = _newHead == GVAR(snakeFood);

// The end of the snake moves out of the way, unless it grows
private _body = GVAR(snake) select [0, count GVAR(snake) - parseNumber !_isEating];
private _isOver = _x < 0 || {_x >= FIELD_COLUMNS} || {_y < 0} || {_y >= FIELD_ROWS} || {_newHead in _body};

if (!_isOver) then {
    GVAR(snake) = [_newHead] + _body;

    if (_isEating) then {
        [] call FUNC(playKeySound);
        call FUNC(placeFood);
        _isOver = GVAR(snakeFood) == -1;

        // Also counts if the game is never finished
        if (SNAKE_SCORE > GVAR(snakeBest)) then {
            GVAR(snakeBest) = SNAKE_SCORE;
            profileNamespace setVariable [QGVAR(snakeBest), GVAR(snakeBest)];
        };
    };
};

if (_isOver) then {
    GVAR(snakeState) = SNAKE_OVER;
} else {
    [LINKFUNC(stepSnake), _snakeID, SNAKE_INTERVAL] call CBA_fnc_waitAndExecute;
};

call FUNC(updateDisplay);
