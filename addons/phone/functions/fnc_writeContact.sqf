#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Starts writing the name of a contact.
 *
 * Arguments:
 * 0: Number of the contact, empty to enter it later <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_writeContact
 *
 * Public: No
 */

params ["_number"];

GVAR(isContact) = true;
GVAR(recipient) = _number;

private _contacts = (GVAR(carried) get GVAR(device)) select 3;
private _index = _contacts findIf {(_x select 1) == _number};
GVAR(text) = if (_index == -1) then {[]} else {toArray ((_contacts select _index) select 0)};

[STATE_TEXT] call FUNC(openScreen);
