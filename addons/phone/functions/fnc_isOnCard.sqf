#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if a contact of the open phone is on the card, which means that it is saved in the player profile.
 * Phones of other players never show what is on their card.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * Contact is on the card <BOOL>
 *
 * Example:
 * "5550100" call ace_phone_fnc_isOnCard
 *
 * Public: No
 */

params ["_number"];

(GVAR(carried) getOrDefault [GVAR(device), []]) param [4, false] &&
{(GVAR(contacts) findIf {(_x select 1) == _number}) != -1} // return
