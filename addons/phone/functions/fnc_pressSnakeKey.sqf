#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles pressing a key of the phone while playing Snake.
 *
 * Arguments:
 * 0: Key <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["2"] call ace_phone_fnc_pressSnakeKey
 *
 * Public: No
 */

params ["_key"];

if (_key == "select") exitWith {
    if (GVAR(snakeState) == SNAKE_RUNNING) then {
        GVAR(snakeState) = SNAKE_PAUSED;
    } else {
        call FUNC(startSnake);
    };
};

private _direction = switch (_key) do {
    case "2": {[0, -1]};
    case "8": {[0, 1]};
    case "4": {[-1, 0]};
    case "6": {[1, 0]};
    default {[]};
};

if (_direction isEqualTo [] || {GVAR(snakeState) != SNAKE_RUNNING} || {count GVAR(snakeTurns) >= SNAKE_TURNS_MAX}) exitWith {};

// The snake can only turn to the sides
private _lastDirection = GVAR(snakeTurns) param [count GVAR(snakeTurns) - 1, GVAR(snakeDirection)];

if ((_direction select 0) != 0 && {(_lastDirection select 0) != 0} || {(_direction select 1) != 0 && {(_lastDirection select 1) != 0}}) exitWith {};

GVAR(snakeTurns) pushBack _direction;
