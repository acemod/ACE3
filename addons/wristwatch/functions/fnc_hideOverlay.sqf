#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Hides the wristwatch at the edge of the screen.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_wristwatch_fnc_hideOverlay
 *
 * Public: No
 */

if (!GVAR(overlayShown)) exitWith {};

GVAR(overlayShown) = false;

QGVAR(overlay) cutText ["", "PLAIN", 0, true];
