#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if the unit can use a phone.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Can use a phone <BOOL>
 *
 * Example:
 * player call ace_phone_fnc_canOpen
 *
 * Public: No
 */

params ["_unit"];

alive _unit &&
{(_unit call FUNC(getPhones)) isNotEqualTo []} &&
{[_unit, objNull, ["isNotSwimming", "isNotInside", "isNotSitting", "notOnMap"]] call EFUNC(common,canInteractWith)} // return
