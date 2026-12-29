#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Continues with the written text: Sends the message, saves the contact or asks for the number.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_confirmText
 *
 * Public: No
 */

if (trim toString GVAR(text) == "") exitWith {};

if (GVAR(recipient) == "") exitWith {
    [STATE_NUMBER] call FUNC(openScreen);
};

[GVAR(recipient)] call FUNC(confirmNumber);
