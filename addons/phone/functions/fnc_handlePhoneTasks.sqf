#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Executes the code of modules that were waiting for a phone, see fnc_forEachPhone.sqf.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Number of their phone <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "12345678"] call ace_phone_fnc_handlePhoneTasks
 *
 * Public: No
 */

params ["_unit", "_number"];

// Phones taken from somebody else don't get anything that is meant for the unit
private _isOwn = ((GVAR(sims) get _number) get "unit") == _unit;

{
    _x params ["_recipients", "_source", "_code", "_args", "_includeLater", "_waiting", "_finished"];

    if (
        !(_number in _finished) &&
        {_isOwn || {_recipients == RECIPIENTS_NUMBERS}} &&
        {_unit in _waiting || {_includeLater && {[_unit, _number, _recipients, _source] call FUNC(isRecipient)}}}
    ) then {
        _finished pushBack _number;
        [_number, _args] call _code;
    };
} forEach GVAR(phoneTasks);
