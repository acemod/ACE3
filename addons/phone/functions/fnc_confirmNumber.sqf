#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sends the written message to a number or saves the contact with it.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_confirmNumber
 *
 * Public: No
 */

params ["_number"];

if (_number == "") exitWith {};

if (!GVAR(isContact)) exitWith {
    [_number] call FUNC(sendText);
};

GVAR(subject) = trim toString GVAR(text);

[trim toString GVAR(text), _number] call FUNC(saveContact);
[LLSTRING(Saved)] call FUNC(showResult);
