#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the number of a unit or a number without any characters that can't be dialed.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit or number <OBJECT or STRING>
 *
 * Return Value:
 * Number, empty if there is none <STRING>
 *
 * Example:
 * player call ace_phone_fnc_resolveNumber
 *
 * Public: No
 */

params [["_recipient", "", ["", objNull]]];

if (_recipient isEqualType objNull) exitWith {
    [_recipient] call FUNC(getNumber) // return
};

_recipient call FUNC(sanitizeNumber) // return
