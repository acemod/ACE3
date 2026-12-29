#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds a contact to one or more phones for the current mission. Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Name, up to 14 characters <STRING>
 * 2: Number of the contact <STRING>
 *
 * Return Value:
 * Number of phones that have the contact now <NUMBER>
 *
 * Example:
 * [player, "HQ", "555 0100"] call ace_phone_fnc_addContact
 *
 * Public: Yes
 */

params [["_phones", "", ["", objNull, []]], ["_name", "", [""]], ["_number", "", [""]]];

if (!isServer) exitWith {0};

_name = trim toString ((toArray _name) select [0, CONTACT_NAME_MAX]);
_number = _number call FUNC(sanitizeNumber);

if (_name == "" || {_number == ""}) exitWith {
    ERROR_2("Contact [%1] with number [%2] is invalid",_name,_number);

    0 // return
};

if !(_phones isEqualType []) then {
    _phones = [_phones];
};

private _numbers = (_phones apply {_x call FUNC(resolveNumber)}) select {_x in GVAR(sims)};
_numbers = _numbers arrayIntersect _numbers;

{
    [(GVAR(sims) get _x) get "device", _name, _number, false, true] call FUNC(setContact);
} forEach _numbers;

count _numbers // return
