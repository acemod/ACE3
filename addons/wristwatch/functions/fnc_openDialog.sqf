#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Opens the wristwatch as a dialog, where its buttons can be pressed.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Dialog was opened <BOOL>
 *
 * Example:
 * call ace_wristwatch_fnc_openDialog
 *
 * Public: No
 */

if (!(call FUNC(canShow)) || {!isNull (uiNamespace getVariable [QGVAR(dialog), displayNull])}) exitWith {false};

call FUNC(hideOverlay);

if (isNull createDialog [QGVAR(dialog), true]) exitWith {false};

call FUNC(startDisplayLoop);

true
