#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Registers the number of a module, or removes it when the synchronized triggers are not active anymore.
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
 * [LOGIC, [], true] call ace_phone_fnc_moduleNumber
 *
 * Public: No
 */

params ["_logic", "", "_activated"];
TRACE_2("params",_logic,_activated);

if (!isServer) exitWith {};

private _number = _logic getVariable ["number", ""];

if (!_activated) exitWith {
    private _service = GVAR(services) get (_number call FUNC(sanitizeNumber));

    // Another module or script could have replaced it
    if (isNil "_service" || {!((_service get "args") isEqualType [])} || {((_service get "args") param [0, objNull]) isNotEqualTo _logic}) exitWith {};

    // Limited uses are not reset by a repeatable trigger
    _logic setVariable [QGVAR(remainingUses), _service get "uses"];
    [_number] call FUNC(unregisterNumber);
};

private _condition = _logic getVariable ["condition", ""];

private _isRegistered = [
    _number,
    {
        params ["_unit", "_callerNumber", "_number", "_args", "_text"];
        _args params ["_logic", "_code"];

        // Can be used in the condition of a trigger
        _logic setVariable [QGVAR(useCount), (_logic getVariable [QGVAR(useCount), 0]) + 1, true];

        [_unit, _callerNumber, _number, _logic, _text] call _code;
    },
    {
        params ["_unit", "_callerNumber", "_number", "_args", "_text"];
        _args params ["_logic", "", "_condition"];

        [_unit, _callerNumber, _number, _logic, _text] call _condition
    },
    [_logic, compile (_logic getVariable ["code", ""]), compile (["true", _condition] select (trim _condition != ""))],
    _logic getVariable ["trigger", TRIGGER_CALL],
    _logic getVariable ["keyword", ""],
    _logic getVariable [QGVAR(remainingUses), _logic getVariable ["uses", USES_UNLIMITED]],
    _logic getVariable ["cooldown", 0],
    _logic getVariable ["reply", ""],
    _logic getVariable ["sound", ""],
    _logic getVariable ["text", ""]
] call FUNC(registerNumber);

private _name = _logic getVariable ["contactName", ""];

if (!_isRegistered || {trim _name == ""} || {_logic getVariable [QGVAR(hasContact), false]}) exitWith {};

_logic setVariable [QGVAR(hasContact), true];

[_logic, _logic getVariable ["contactRecipients", RECIPIENTS_ALL], _name, _number] call FUNC(addModuleContact);
