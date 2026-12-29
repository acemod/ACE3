#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a key of the phone while writing.
 *
 * Arguments:
 * 0: Key <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["2"] call ace_phone_fnc_pressTextKey
 *
 * Public: No
 */

params ["_key"];

if (_key == "clear") exitWith {
    GVAR(tap) = [];

    if (GVAR(text) isEqualTo []) then {
        call FUNC(goBack);
    } else {
        GVAR(text) deleteAt (count GVAR(text) - 1);
    };
};

if (_key == "select") exitWith {
    call FUNC(confirmText);
};

if (_key == "#") exitWith {
    GVAR(textMode) = (GVAR(textMode) + 1) mod count GVAR(textModes);
    GVAR(tap) = [];
};

if (count _key != 1) exitWith {};

(GVAR(textModes) select GVAR(textMode)) params ["", "_layout", "_isUpper"];
private _characters = _layout getOrDefault [_key, toArray _key];

if (_isUpper) then {
    _characters = _characters apply {(toArray toUpper toString [_x]) select 0};
};

GVAR(tap) params [["_lastKey", ""], ["_index", -1]];

if (_key == _lastKey) then {
    // Same key again: Next character
    _index = (_index + 1) mod count _characters;
    GVAR(text) set [count GVAR(text) - 1, _characters select _index];
} else {
    GVAR(tap) = [];
    _index = 0;

    if (count GVAR(text) >= call FUNC(getTextLimit)) then {
        _characters = [];
    } else {
        GVAR(text) pushBack (_characters select 0);

        // Shares the array, so the draft always has the current text
        if (!GVAR(isContact)) then {
            GVAR(draft) = [GVAR(recipient), GVAR(text)];
        };
    };
};

if (count _characters < 2) exitWith {};

GVAR(tap) = [_key, _index, diag_tickTime];

[{
    if (GVAR(tap) isNotEqualTo _this) exitWith {};

    GVAR(tap) = [];
    call FUNC(updateDisplay);
}, +GVAR(tap), TAP_TIMEOUT] call CBA_fnc_waitAndExecute;
