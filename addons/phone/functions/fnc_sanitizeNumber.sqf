#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Removes everything from a phone number that can't be dialed.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * Number <STRING>
 *
 * Example:
 * "555 0123" call ace_phone_fnc_sanitizeNumber
 *
 * Public: No
 */

params [["_number", "", [""]]];

(_number regexReplace ["[^0-9*#]", ""]) select [0, NUMBER_MAX_LENGTH] // return
