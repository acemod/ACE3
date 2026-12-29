#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Saves or deletes a contact on the open phone. Contacts on the card are also saved for other missions.
 *
 * Arguments:
 * 0: Name, empty to delete the contact <STRING>
 * 1: Number <STRING>
 * 2: Save it on the card, only for the own phone <BOOL> (default: like before)
 *
 * Return Value:
 * None
 *
 * Example:
 * ["HQ", "5550100"] call ace_phone_fnc_saveContact
 *
 * Public: No
 */

private _wasOnCard = (_this select 1) call FUNC(isOnCard);
params ["_name", "_number", ["_onCard", _wasOnCard]];

[QGVAR(setContact), [ACE_player, GVAR(device), _name, _number, _onCard]] call CBA_fnc_serverEvent;

// Changes on the phone of somebody else stay in this mission
if (!(_onCard || _wasOnCard) || {!((GVAR(carried) get GVAR(device)) select 4)}) exitWith {};

GVAR(contacts) deleteAt (GVAR(contacts) findIf {(_x select 1) == _number});

if (_onCard && {_name != ""} && {count GVAR(contacts) < CONTACTS_MAX}) then {
    GVAR(contacts) pushBack [_name, _number];
};

profileNamespace setVariable [QGVAR(contacts), GVAR(contacts)];
saveProfileNamespace; // Would be lost if the game crashes
