#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Removes a contact of the mission from one or more phones. Contacts the players have saved themselves stay.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Number of the contact <STRING>
 *
 * Return Value:
 * Number of phones that had the contact <NUMBER>
 *
 * Example:
 * [player, "555 0100"] call ace_phone_fnc_removeContact
 *
 * Public: Yes
 */

params [["_phones", "", ["", objNull, []]], ["_number", "", [""]]];

if (!isServer) exitWith {0};

_number = _number call FUNC(sanitizeNumber);

if !(_phones isEqualType []) then {
    _phones = [_phones];
};

private _numbers = (_phones apply {_x call FUNC(resolveNumber)}) select {
    _x in GVAR(sims) && {(((GVAR(sims) get _x) get "contacts") findIf {(_x select 1) == _number && {!(_x select 2)}}) != -1}
};
_numbers = _numbers arrayIntersect _numbers;

{
    [(GVAR(sims) get _x) get "device", "", _number, false, true] call FUNC(setContact);
} forEach _numbers;

count _numbers // return
