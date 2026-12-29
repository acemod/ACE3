#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Executes code once for the phone of every recipient selected in a module. Waits for phones that are not ready yet.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Recipients, see RECIPIENTS_ macros <NUMBER>
 * 1: Module for synchronized units, or numbers <OBJECT or ARRAY>
 * 2: Code <CODE>
 * - 0: Number of the phone <STRING>
 * - 1: Arguments <ANY>
 * 3: Arguments <ANY>
 * 4: Include players who become recipients later, e.g. because they join <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [1, objNull, {[_this select 0, "HQ", "5550100"] call ace_phone_fnc_addContact}, [], true] call ace_phone_fnc_forEachPhone
 *
 * Public: No
 */

params ["_recipients", "_source", "_code", "_args", "_includeLater"];

if (_recipients == RECIPIENTS_NOBODY) exitWith {};

private _finished = []; // Numbers
private _waiting = []; // Units without a phone in use

// Dead players keep their personal phone after respawning
{
    private _number = [_x] call FUNC(getNumber);

    if ([_x, _number, _recipients, _source] call FUNC(isRecipient)) then {
        if (_number == "") then {
            _waiting pushBack _x;
        } else {
            _finished pushBackUnique _number;
        };
    };
} forEach (allUnits + (allPlayers select {!alive _x}));

if (_includeLater || {_waiting isNotEqualTo []}) then {
    GVAR(phoneTasks) pushBack [_recipients, _source, _code, _args, _includeLater, _waiting, +_finished];
};

{
    [_x, _args] call _code;
} forEach _finished;
