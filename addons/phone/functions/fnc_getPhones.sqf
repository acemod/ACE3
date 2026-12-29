#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the phones the player carries and that are ready to be used.
 * The first one is the phone that was opened last, otherwise the own one.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Class names <ARRAY>
 *
 * Example:
 * player call ace_phone_fnc_getPhones
 *
 * Public: No
 */

params ["_unit"];

private _phones = (_unit call EFUNC(common,uniqueItems)) select {_x in GVAR(carried)};

if (count _phones < 2) exitWith {_phones};

private _first = if (GVAR(lastDevice) in _phones) then {
    GVAR(lastDevice)
} else {
    private _index = _phones findIf {(GVAR(carried) get _x) select 4};

    // Phones with a blocked SIM card are the last choice
    if (_index == -1) then {
        _index = _phones findIf {((GVAR(carried) get _x) select 0) != ""};
    };

    _phones select (_index max 0)
};

[_first] + (_phones - [_first]) // return
