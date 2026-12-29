#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Places the food for the snake in a random empty cell.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_placeFood
 *
 * Public: No
 */

private _cells = [];

for "_cell" from 0 to FIELD_COLUMNS * FIELD_ROWS - 1 do {
    if !(_cell in GVAR(snake)) then {
        _cells pushBack _cell;
    };
};

// The snake fills everything
GVAR(snakeFood) = if (_cells isEqualTo []) then {-1} else {selectRandom _cells};
