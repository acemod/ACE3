#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Numbers can be written with spaces, names stay as they are. "0" is an unknown sender.
 *
 * Arguments:
 * 0: Name or number <STRING>
 *
 * Return Value:
 * Name or number that can be dialed, empty if unknown <STRING>
 *
 * Example:
 * "555 0100" call ace_phone_fnc_cleanSender
 *
 * Public: No
 */

params ["_sender"];

private _number = _sender call FUNC(sanitizeNumber);

if (_number == "0" && {_number == trim _sender}) exitWith {""};

[_sender, _number] select (_number == _sender regexReplace ["\s", ""]) // return
