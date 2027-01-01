#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Shows or hides the wristwatch at the edge of the screen. Looking at the watch silences a ringing alarm and switches on the light.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_wristwatch_fnc_toggleOverlay
 *
 * Public: No
 */

private _ringing = call FUNC(silence);

// A ringing watch that is already shown is only silenced
if (GVAR(overlayShown)) exitWith {
    if (!_ringing) then {
        call FUNC(hideOverlay);
    };
};

if (!(call FUNC(canShow)) || {!isNull (uiNamespace getVariable [QGVAR(dialog), displayNull])}) exitWith {};

GVAR(overlayShown) = true;
GVAR(lightEndTime) = CBA_missionTime + LIGHT_DURATION;

QGVAR(overlay) cutRsc [QGVAR(overlay), "PLAIN", 0, true];

call FUNC(startDisplayLoop);
