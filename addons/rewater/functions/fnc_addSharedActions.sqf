#include "..\script_component.hpp"
/*
 * Author: Zorn
 * Adds the rewater actions to the water menu that field rations adds to objects without an offset.
 * Objects with an offset use the field rations helper, which gets the actions in XEH_postInit.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * cursorObject call ace_rewater_fnc_addSharedActions
 *
 * Public: No
 */

params ["_source"];

if (
    !EXGVAR(field_rations,enabled)
    || {_source getVariable [QGVAR(hasSharedActions), false]}
    || {(_source call EFUNC(field_rations,getActionOffset)) isNotEqualTo [0, 0, 0]}
) exitWith {};

_source setVariable [QGVAR(hasSharedActions), true];

// Field rations adds the parent action when the interaction menu is opened
{
    [_source, 0, ["ACE_MainActions", QEGVAR(field_rations,waterSource)], _x] call EFUNC(interact_menu,addActionToObject);
} forEach GVAR(sharedActions);
