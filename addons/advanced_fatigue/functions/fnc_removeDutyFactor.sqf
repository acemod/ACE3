#include "..\script_component.hpp"
/*
 * Author: BaerMitUmlaut
 * Removes a duty factor.
 *
 * Arguments:
 * 0: Factor ID <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ID"] call ace_advanced_fatigue_fnc_removeDutyFactor
 *
 * Public: No
 */
params [["_id", "", [""]]];

// Not available in older CBA versions
if (!isNil "CBA_fnc_removeModifier") exitWith {
    [QUOTE(ADDON), _id] call CBA_fnc_removeModifier;
};

GVAR(dutyList) deleteAt _id;
