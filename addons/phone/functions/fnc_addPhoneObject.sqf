#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Hides a phone in an object of the world, e.g. on a table. Players can take it with an interaction.
 * Use ace_phone_fnc_addContents with the returned number to fill it. Must be called on the server.
 *
 * Arguments:
 * 0: Object <OBJECT>
 * 1: Number of the phone, empty for a random one <STRING> (default: "")
 * 2: Code, executed on the server when it is taken <CODE> (default: {})
 * - 0: Unit <OBJECT>
 * - 1: Number of the phone <STRING>
 * - 2: Object <OBJECT>
 * - 3: Arguments <ANY>
 * 3: Arguments <ANY> (default: [])
 * 4: Delete the object when the phone is taken <BOOL> (default: true)
 *
 * Return Value:
 * Number of the phone, empty if it could not be created <STRING>
 *
 * Example:
 * [cursorObject, "55501234", {hint "Found"}] call ace_phone_fnc_addPhoneObject
 *
 * Public: Yes
 */

params [["_object", objNull, [objNull]], ["_number", "", [""]], ["_code", {}, [{}]], ["_args", []], ["_deleteObject", true, [false]]];

if (!isServer || {isNull _object}) exitWith {""};

if (!isNil {_object getVariable QGVAR(phoneObject)}) exitWith {
    ERROR_1("%1 already has a phone",_object);

    "" // return
};

private _dialable = _number call FUNC(sanitizeNumber);

if (_dialable != _number regexReplace ["\s", ""] || {_dialable in GVAR(sims)} || {_dialable in GVAR(services)}) exitWith {
    ERROR_1("Number [%1] can't be dialed or is already in use",_number);

    "" // return
};

if (_dialable == "") then {
    _dialable = [""] call FUNC(generateNumber);
};

private _device = [_dialable] call FUNC(createDevice);

if (_device == "") exitWith {""};

_object setVariable [QGVAR(phoneObject), [_device, _dialable, _code, _args, _deleteObject]];
_object setVariable [QGVAR(hasPhone), true, true];

private _id = [QGVAR(addTakeAction), [_object]] call CBA_fnc_globalEventJIP;
[_id, _object] call CBA_fnc_removeGlobalEventJIP;

_dialable // return
