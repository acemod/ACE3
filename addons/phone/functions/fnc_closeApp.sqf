#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Lets the open application know that it is closed.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_closeApp
 *
 * Public: No
 */

if (GVAR(app) == "") exitWith {};

private _app = GVAR(apps) get GVAR(app);
GVAR(app) = ""; // The application could go to another screen itself

[] call (_app get "onClose");
