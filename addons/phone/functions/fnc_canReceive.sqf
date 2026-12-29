#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if a message can be sent to a number, even if nobody has it at the moment.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * Can receive messages <BOOL>
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_canReceive
 *
 * Public: No
 */

params ["_number"];

// Personal numbers are always the same, so it could belong to a player who joins later
_number in GVAR(sims) || {
    GVAR(numberMode) == NUMBER_MODE_PERSONAL &&
    {!(_number in GVAR(services))} &&
    {_number regexMatch "[1-9][0-9]{7}"}
} // return
