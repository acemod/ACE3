#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Splits a text into lines. Words that are longer than a line are cut.
 *
 * Arguments:
 * 0: Character codes of the text <ARRAY>
 * 1: Characters per line <NUMBER>
 *
 * Return Value:
 * Lines <ARRAY>
 *
 * Example:
 * [toArray "Return to base", 10] call ace_phone_fnc_wrapText
 *
 * Public: No
 */

params ["_text", "_columns"];

private _lines = [];
private _line = [];
private _lastSpace = -1;

{
    if (_x == 13) then {continue};

    if (_x == 10) then {
        _lines pushBack _line;
        _line = [];
        _lastSpace = -1;
        continue;
    };

    if (count _line == _columns) then {
        // The space is where the line ends
        if (_x == 32) then {
            _lines pushBack _line;
            _line = [];
            _lastSpace = -1;
            continue;
        };

        if (_lastSpace == -1) then {
            _lines pushBack _line;
            _line = [];
        } else {
            _lines pushBack (_line select [0, _lastSpace]);
            _line = _line select [_lastSpace + 1];
            _lastSpace = -1;
        };
    };

    if (_x == 32) then {
        _lastSpace = count _line;
    };

    _line pushBack _x;
} forEach _text;

_lines pushBack _line;

_lines apply {toString _x} // return
