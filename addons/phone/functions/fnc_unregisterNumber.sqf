#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Removes a phone number that was registered with ace_phone_fnc_registerNumber.
 * Must be called on the server, does nothing on clients.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * Number was removed <BOOL>
 *
 * Example:
 * ["5550123"] call ace_phone_fnc_unregisterNumber
 *
 * Public: Yes
 */

params [["_number", "", [""]]];

if (!isServer) exitWith {false};

!isNil {GVAR(services) deleteAt (_number call FUNC(sanitizeNumber))} // return
