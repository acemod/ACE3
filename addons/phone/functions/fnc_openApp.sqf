#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Opens an application.
 *
 * Arguments:
 * 0: Class name of the application <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Snake"] call ace_phone_fnc_openApp
 *
 * Public: No
 */

params ["_app"];

if !(_app in GVAR(apps)) exitWith {};

[STATE_APP] call FUNC(openScreen);
GVAR(app) = _app;

[] call ((GVAR(apps) get _app) get "onOpen");
