#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sends the message of a module every time it is activated.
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
 * [LOGIC, [], true] call ace_phone_fnc_moduleMessage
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

        ([_phone] + _args) call FUNC(sendMessage);
    },
    [
        _logic getVariable ["text", ""],
        _logic getVariable ["sender", ""],
        compile (["true", _condition] select (trim _condition != "")),
        _logic
    ],
    {[_this] call FUNC(canReceive)}
] call FUNC(runForRecipients);
