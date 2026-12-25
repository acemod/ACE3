#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if a unit can read the time of day: it wears a watch or has an item with the ace_explosives_showsTime config entry.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Unit has a clock <BOOL>
 *
 * Example:
 * [player] call ace_explosives_fnc_hasClock
 *
 * Public: No
 */

params ["_unit"];

(_unit getSlotItemName TYPE_WATCH) isKindOf ["ItemWatch", configFile >> "CfgWeapons"] ||
{((_unit call EFUNC(common,uniqueItems)) + assignedItems _unit) findIf {_x in GVAR(clocks)} != -1} // return
