#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the protection level an item provides for a zone, regardless of who wears it.
 * Limits set on units (see ace_ppe_fnc_setLimit) are not considered.
 *
 * Arguments:
 * 0: Item class name <STRING>
 * 1: Zone ("eyes", "airways", "head" or "body") <STRING>
 *
 * Return Value:
 * Protection level (0: None, 1: Covered, 2: Dust and smoke, 3: Gas-tight) <NUMBER>
 *
 * Example:
 * ["G_Combat", "eyes"] call ace_ppe_fnc_getItemProtection
 *
 * Public: Yes
 */

params [["_item", "", [""]], ["_zone", "", [""]]];

(_item call FUNC(getItemLevels)) getOrDefault [toLowerANSI _zone, LEVEL_NONE]
