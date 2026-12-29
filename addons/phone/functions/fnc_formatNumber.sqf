#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Formats a phone number for displaying.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * Formatted number <STRING>
 *
 * Example:
 * "12345678" call ace_phone_fnc_formatNumber
 *
 * Public: No
 */

params ["_number"];

// Senders of messages can have a name instead
if !(_number regexMatch "[0-9]{8}") exitWith {_number};

format ["%1 %2", _number select [0, 4], _number select [4]] // return
