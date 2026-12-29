#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sends the written message.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_sendText
 *
 * Public: No
 */

params ["_number"];

GVAR(sending) = +GVAR(text);
GVAR(subject) = _number call FUNC(getName);
[QGVAR(submitMessage), [ACE_player, GVAR(device), _number, toString GVAR(text)]] call CBA_fnc_serverEvent;

call FUNC(goIdle);
GVAR(state) = STATE_SENDING;
GVAR(recipient) = _number call FUNC(sanitizeNumber); // The result has the same format
