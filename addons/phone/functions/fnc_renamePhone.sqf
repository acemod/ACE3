#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Shows the number of a phone in the inventory of the player.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: Number, empty if the SIM card is blocked <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1", "12345678"] call ace_phone_fnc_renamePhone
 *
 * Public: No
 */

params ["_device", "_number"];

if (isNil "CBA_fnc_renameInventoryItem") exitWith {};

[_device, format ["%1: %2", LLSTRING(DisplayName), PHONE_TITLE(_number)]] call CBA_fnc_renameInventoryItem;
