#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Hides a phone with contents in one of the synchronized objects.
 *
 * Arguments:
 * 0: Module <OBJECT>
 * 1: Synchronized units <ARRAY>
 * 2: Activated <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [LOGIC, [], true] call ace_phone_fnc_moduleObject
 *
 * Public: No
 */

params ["_logic", "", "_activated"];
TRACE_2("params",_logic,_activated);

if (!isServer || {!_activated} || {_logic getVariable [QGVAR(isCreated), false]}) exitWith {};

_logic setVariable [QGVAR(isCreated), true];

// The mode of the numbers is a setting
[{
    params ["_logic"];

    private _objects = _logic call FUNC(getSyncedObjects);

    if (_objects isEqualTo []) exitWith {
        ERROR_1("No object is synchronized with %1",_logic);
    };

    private _number = [
        selectRandom _objects,
        _logic getVariable ["number", ""],
        {
            params ["_unit", "_number", "_object", "_args"];
            _args params ["_logic", "_code"];

            // Can be used in the condition of a trigger
            _logic setVariable [QGVAR(isFound), true, true];

            [_unit, _number, _object, _logic] call _code;
        },
        [_logic, compile (_logic getVariable ["code", ""])],
        _logic getVariable ["deleteObject", true]
    ] call FUNC(addPhoneObject);

    if (_number == "") exitWith {};

    [
        _number,
        ((_logic getVariable ["messages", ""]) call FUNC(parseEntries)) apply {[_x select 1, _x select 3, _x select 0, _x select 2]},
        ((_logic getVariable ["calls", ""]) call FUNC(parseEntries)) apply {[_x select 1, _x select 0, _x select 2]},
        ((_logic getVariable ["contacts", ""]) call FUNC(parseEntries)) apply {[_x select 1, _x select 3]}
    ] call FUNC(addContents);
}, [_logic]] call EFUNC(common,runAfterSettingsInit);
