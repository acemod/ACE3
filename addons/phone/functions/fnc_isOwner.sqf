#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if a phone uses the personal contacts of a player.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * Unit is the owner <BOOL>
 *
 * Example:
 * ["ACE_Phone_1", player] call ace_phone_fnc_isOwner
 *
 * Public: No
 */

params ["_device", "_unit"];

private _owner = ([_device] call FUNC(getSim)) get "owner";

_owner != "" && {isPlayer _unit} && {getPlayerUID _unit == _owner} // return
