#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Draws the field of a game with 20 x 9 cells and the walls around it.
 * Cells are numbered from 0 at the top left to 179 at the bottom right, row by row.
 *
 * Arguments:
 * 0: Filled cells <ARRAY of NUMBERs>
 * 1: Cells with a small dot <ARRAY of NUMBERs> (default: [])
 *
 * Return Value:
 * None
 *
 * Example:
 * [[84, 83, 82, 81], [100]] call ace_phone_fnc_drawField
 *
 * Public: No
 */

params [["_bigCells", [], [[]]], ["_smallCells", [], [[]]]];

private _display = PHONE_DISPLAY;
private _ctrlGroup = _display displayCtrl IDC_FIELD;

// Parts are only created once they are needed
private _parts = _ctrlGroup getVariable [QGVAR(parts), []];
private _fnc_createPart = {
    private _ctrlPart = _display ctrlCreate [QGVAR(fieldPart), -1, _ctrlGroup];
    _ctrlPart ctrlSetPosition _this;
    _ctrlPart ctrlCommit 0;

    _ctrlPart // return
};

// Whole pixels, otherwise the cells and the gaps between them would have different sizes
private _size = _ctrlGroup getVariable [QGVAR(size), 0];

if (_size == 0) then {
    (ctrlPosition _ctrlGroup) params ["_groupX", "_groupY", "_groupW", "_groupH"];

    _size = 3 max floor (_groupW / pixelW / (FIELD_COLUMNS + 0.4));
    private _wall = 1 max round (_size / 6);
    private _width = FIELD_COLUMNS * _size + 2 * _wall;
    private _height = FIELD_ROWS * _size + 2 * _wall;

    _ctrlGroup ctrlSetPosition [
        safeZoneX + round ((_groupX - safeZoneX + (_groupW - _width * pixelW) / 2) / pixelW) * pixelW,
        safeZoneY + round ((_groupY - safeZoneY + (_groupH - _height * pixelH) / 2) / pixelH) * pixelH,
        _width * pixelW,
        _height * pixelH
    ];
    _ctrlGroup ctrlCommit 0;
    _ctrlGroup setVariable [QGVAR(size), _size];
    _ctrlGroup setVariable [QGVAR(wall), _wall];

    {
        _x params ["_x1", "_y1", "_w1", "_h1"];

        [_x1 * pixelW, _y1 * pixelH, _w1 * pixelW, _h1 * pixelH] call _fnc_createPart;
    } forEach [
        [0, 0, _width, _wall],
        [0, _height - _wall, _width, _wall],
        [0, 0, _wall, _height],
        [_width - _wall, 0, _wall, _height]
    ];
};

private _wall = _ctrlGroup getVariable [QGVAR(wall), 0];
private _cells = _bigCells + _smallCells;
private _bigCount = count _bigCells;

while {count _parts < count _cells} do {
    _parts pushBack ([0, 0, 0, 0] call _fnc_createPart);
};

_ctrlGroup setVariable [QGVAR(parts), _parts];

{
    private _cell = _cells param [_forEachIndex, -1];
    private _isShown = _cell >= 0 && {_cell < FIELD_COLUMNS * FIELD_ROWS};
    _x ctrlShow _isShown;

    if (!_isShown) then {continue};

    private _margin = [0, 1 max round (_size / 4)] select (_forEachIndex >= _bigCount);
    private _partSize = _size - 1 - 2 * _margin;

    _x ctrlSetPosition [
        (_wall + (_cell % FIELD_COLUMNS) * _size + _margin) * pixelW,
        (_wall + floor (_cell / FIELD_COLUMNS) * _size + _margin) * pixelH,
        _partSize * pixelW,
        _partSize * pixelH
    ];
    _x ctrlCommit 0;
} forEach _parts;
