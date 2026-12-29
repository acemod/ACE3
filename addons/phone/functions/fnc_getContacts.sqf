#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the contacts of a phone as they are shown to a unit.
 * Somebody who has taken a phone only sees contacts that exist in the current mission.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Contacts [name, number] <ARRAY>
 *
 * Example:
 * ["ACE_Phone_1", player] call ace_phone_fnc_getContacts
 *
 * Public: No
 */

params ["_device", "_unit"];

private _sim = [_device] call FUNC(getSim);
private _isOwner = [_device, _unit] call FUNC(isOwner);

private _contacts = (_sim get "contacts") select {
    _x params ["", "_number", "_isPersonal"];

    _isOwner || {!_isPersonal} || {_number in GVAR(sims)} || {_number in GVAR(services)}
};

// Personal contacts replace those of the mission
private _personal = (_contacts select {_x select 2}) apply {_x select 1};

(_contacts select {(_x select 2) || {!((_x select 1) in _personal)}}) apply {_x select [0, 2]} // return
