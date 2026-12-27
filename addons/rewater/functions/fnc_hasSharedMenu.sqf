#include "..\script_component.hpp"
/*
 * Author: Zorn
 * Checks if the rewater actions are part of the water menu of field rations.
 * If they aren't, the water source has its own rewater menu.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 *
 * Return Value:
 * Actions are in the menu of field rations <BOOL>
 *
 * Example:
 * cursorObject call ace_rewater_fnc_hasSharedMenu
 *
 * Public: No
 */

params ["_source"];

EXGVAR(field_rations,enabled) &&
{EXGVAR(field_rations,waterSourceActions) != 0} &&
{EXGVAR(field_rations,terrainObjectActions) || {!(_source call CBA_fnc_isTerrainObject)}} &&
{
    _source getVariable [QGVAR(hasSharedActions), false] ||
    {(_source call EFUNC(field_rations,getActionOffset)) isNotEqualTo [0, 0, 0]} // Uses the field rations helper
} // return
