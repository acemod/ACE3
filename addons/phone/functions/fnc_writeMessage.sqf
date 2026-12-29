#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Starts writing a message. Continues with the last one if it wasn't sent.
 *
 * Arguments:
 * 0: Number of the recipient, empty to select it later <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_writeMessage
 *
 * Public: No
 */

params ["_number"];

GVAR(isContact) = false;
GVAR(recipient) = _number;

GVAR(draft) params ["_draftNumber", "_draftText"];
GVAR(text) = [[], _draftText] select (_draftNumber == _number);

[STATE_TEXT] call FUNC(openScreen);
