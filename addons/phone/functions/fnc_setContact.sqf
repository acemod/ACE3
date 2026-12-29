#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds, renames or deletes a contact on a phone.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: Name, empty to delete the contact <STRING>
 * 2: Number <STRING>
 * 3: Is on the card of the owner <BOOL>
 * 4: Keep a contact on the card with the same number <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1", "HQ", "5550100", false] call ace_phone_fnc_setContact
 *
 * Public: No
 */

params ["_device", "_name", "_number", "_isPersonal", ["_keepPersonal", false]];

private _sim = [_device] call FUNC(getSim);

// Every number only has one name. Contacts of the mission are only hidden by personal ones, the slot could get another player
private _contacts = (_sim get "contacts") select {
    (_x select 1) != _number || {_keepPersonal && {_x select 2}} || {_isPersonal && {_name != ""} && {!(_x select 2)}}
};

// The copy on the phone gets the new name as well, unless it already had a different one
if (_isPersonal && {_name != ""}) then {
    private _oldName = ((_sim get "contacts") select {(_x select 1) == _number && {_x select 2}}) param [0, [""]] select 0;

    _contacts = _contacts apply {
        [_x, [_name, _number, false]] select ((_x select 1) == _number && {(_x select 0) == _oldName})
    };
};

if (_name != "" && {_number != ""} && {!_isPersonal || {({_x select 2} count _contacts) < CONTACTS_MAX}}) then {
    _contacts pushBack [_name, _number, _isPersonal];
};

_sim set ["contacts", _contacts];

private _holders = if (_device in GVAR(blockedDevices)) then {
    allUnits select {_x call EFUNC(common,isPlayer) && {_device in (items _x)}}
} else {
    [_sim get "number"] call FUNC(getHolders)
};

{
    [QGVAR(updateContacts), [_device, [_device, _x] call FUNC(getContacts)], _x] call CBA_fnc_targetEvent;
} forEach _holders;
