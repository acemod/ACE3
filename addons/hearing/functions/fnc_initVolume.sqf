#include "..\script_component.hpp"
/*
 * Author: commy2, KoffeinFlummi, OverlordZorn
 * Installs the volume updates. Called once, when combat deafness or earplugs without it are enabled for the first time.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_hearing_fnc_initVolume
 *
 * Public: No
 */

// Spawn volume updating process
[LINKFUNC(updateVolume), 1, false] call CBA_fnc_addPerFrameHandler;

// Raised when a loadout with hearing protection is applied
[QGVAR(updateVolume), {
    UPDATE_HEARING call FUNC(updateHearingProtection);
    _this call FUNC(updateVolume);
}] call CBA_fnc_addEventHandler;

// Reset deafness on respawn (or remote control player switch)
["unit", {
    GVAR(deafnessDV) = 0;
    GVAR(deafnessPrior) = 0;
    GVAR(time3) = 0;

    UPDATE_HEARING call FUNC(updateHearingProtection);
}, true] call CBA_fnc_addPlayerEventHandler;
