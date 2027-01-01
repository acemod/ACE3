#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if a unit is alive and wears the wristwatch.
 *
 * Arguments:
 * 0: Unit <OBJECT> (default: ACE_player)
 *
 * Return Value:
 * Unit wears the wristwatch <BOOL>
 *
 * Example:
 * [player] call ace_wristwatch_fnc_hasWatch
 *
 * Public: Yes
 */

params [["_unit", ACE_player, [objNull]]];

alive _unit && {(_unit getSlotItemName TYPE_WATCH) isKindOf ["ACE_Wristwatch", configFile >> "CfgWeapons"]}
