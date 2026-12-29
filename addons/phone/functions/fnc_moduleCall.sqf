#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Calls the recipients of a module every time it is activated.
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
 * [LOGIC, [], true] call ace_phone_fnc_moduleCall
 *
 * Public: No
 */

params ["_logic", "", "_activated"];
TRACE_2("params",_logic,_activated);

if (!isServer || {!_activated}) exitWith {};

private _condition = _logic getVariable ["condition", ""];

[
    _logic,
    {
        params ["_phone", "_args"];
        _args params ["_logic", "_condition", "_code", "_endCode"];

        private _isAllowed = [(GVAR(sims) get _phone) get "holder", _phone, _logic] call _condition;

        if (isNil "_isAllowed" || {_isAllowed isNotEqualTo true}) exitWith {};

        // The condition could have changed the variables
        params ["_phone", "_args"];
        _args params ["_logic"];

        [
            _phone,
            _logic getVariable ["caller", ""],
            _logic getVariable ["sound", ""],
            _logic getVariable ["text", ""],
            {
                params ["_unit", "_number", "_caller", "_args"];
                _args params ["_logic", "", "_code"];

                // Can be used in the condition of a trigger
                _logic setVariable [QGVAR(useCount), (_logic getVariable [QGVAR(useCount), 0]) + 1, true];

                [_unit, _number, _caller, _logic] call _code;
            },
            _args,
            _logic getVariable ["attempts", 1],
            _logic getVariable ["pause", 30],
            {
                params ["_unit", "_number", "_caller", "_args", "_result"];
                _args params ["_logic", "", "", "_endCode"];

                [_unit, _number, _caller, _logic, _result] call _endCode;
            }
        ] call FUNC(callPhone);
    },
    [
        _logic,
        compile (["true", _condition] select (trim _condition != "")),
        compile (_logic getVariable ["code", ""]),
        compile (_logic getVariable ["endCode", ""])
    ],
    {_this in GVAR(sims)}
] call FUNC(runForRecipients);
