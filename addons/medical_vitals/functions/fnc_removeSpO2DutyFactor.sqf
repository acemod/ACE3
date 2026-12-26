#include "..\script_component.hpp"
/*
 * Author: BaerMitUmlaut
 * Removes a SpO2 duty factor.
 *
 * Arguments:
 * 0: Factor ID <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ID"] call ace_medical_vitals_fnc_removeSpO2DutyFactor
 *
 * Public: No
 */
params [["_id", "", [""]]];

// Not available in older CBA versions
if (!isNil "CBA_fnc_removeModifier") exitWith {
    [QGVAR(spo2), _id] call CBA_fnc_removeModifier;
};

GVAR(spo2DutyList) deleteAt _id;
