#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Executes the code of a registered number, if it currently can be used.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit that calls or has sent the message <OBJECT>
 * 1: Number of the unit <STRING>
 * 2: Registered number <STRING>
 * 3: Text of the message <STRING> (default: "")
 * 4: Is a message instead of a call <BOOL> (default: false)
 *
 * Return Value:
 * Code will be executed <BOOL>
 *
 * Example:
 * [player, "12345678", "5550123"] call ace_phone_fnc_triggerNumber
 *
 * Public: No
 */

params ["_unit", "_callerNumber", "_number", ["_text", ""], ["_isMessage", false]];
TRACE_4("params",_unit,_callerNumber,_number,_isMessage);

private _service = GVAR(services) get _number;

if (isNil "_service") exitWith {false};

if !((_service get "trigger") in [TRIGGER_BOTH, [TRIGGER_CALL, TRIGGER_MESSAGE] select _isMessage]) exitWith {false};

private _keyword = _service get "keyword";

if (_isMessage && {_keyword != ""} && {toUpper trim _text != _keyword}) exitWith {false};

if ((_service get "uses") == 0 || {CBA_missionTime < (_service get "nextUse")}) exitWith {false};

private _allowed = [_unit, _callerNumber, _number, _service get "args", _text] call (_service get "condition");

if (isNil "_allowed" || {_allowed isNotEqualTo true}) exitWith {false};

// The condition is code from the mission, it could have changed the variables of this function or removed the number
params ["_unit", "_callerNumber", "_number", ["_text", ""]];
_service = GVAR(services) get _number;

if (isNil "_service") exitWith {false};

private _uses = _service get "uses";

if (_uses > 0) then {
    _service set ["uses", _uses - 1];
};

_service set ["nextUse", CBA_missionTime + (_service get "cooldown")];

private _reply = _service get "reply";

if (_reply != "") then {
    [_callerNumber, _number, _reply] call FUNC(queueMessage);
};

[_service get "code", [_unit, _callerNumber, _number, _service get "args", _text]] call CBA_fnc_execNextFrame;

true // return
