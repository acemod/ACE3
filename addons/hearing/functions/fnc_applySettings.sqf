#include "..\script_component.hpp"
/*
 * Author: commy2, KoffeinFlummi, OverlordZorn
 * Applies combat deafness and earplugs settings, at mission start and when they are changed mid-mission.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_hearing_fnc_applySettings
 *
 * Public: No
 */

// Settings can change before postInit
if (isNil QGVAR(deafnessActive)) exitWith {};

TRACE_2("applySettings",GVAR(enableCombatDeafness),GVAR(alwaysAllowEarplugs));

// Handlers are only installed once needed and check the setting themselves afterwards
if (GVAR(enableCombatDeafness) && {!GVAR(deafnessActive)}) then {
    if (GVAR(deafnessInitialized)) then {
        // Units created while combat deafness was disabled did not get any earplugs
        if (isServer) then {
            {
                [_x] call FUNC(addEarPlugs);
            } forEach allUnits;
        };
    } else {
        GVAR(deafnessInitialized) = true;
        call FUNC(initDeafness);
    };
};

GVAR(deafnessActive) = GVAR(enableCombatDeafness);

if (!hasInterface) exitWith {};

if (EARPLUGS_ENABLED && {!GVAR(volumeInitialized)}) then {
    GVAR(volumeInitialized) = true;
    call FUNC(initVolume);
};

if (!GVAR(enableCombatDeafness)) then {
    GVAR(deafnessDV) = 0;
    GVAR(deafnessPrior) = 0;
    GVAR(time3) = 0;
};

UPDATE_HEARING call FUNC(updateHearingProtection);
true call FUNC(updateVolume);
