#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Shows if a message has been sent.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: Message was sent <BOOL>
 * 3: Number of the recipient <STRING>
 * 4: Phone had reception <BOOL> (default: true)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone_1", true, "12345678"] call ace_phone_fnc_handleMessageResult
 *
 * Public: No
 */

params ["_unit", "_device", "_isSent", "_number", ["_hasNetwork", true]];

// Keep the text if it couldn't be sent, or if it is open again or has been changed in the meantime
private _isWriting = !GVAR(isContact) && {GVAR(state) in [STATE_TEXT, STATE_NUMBER] || {GVAR(list) == LIST_RECIPIENTS}};

if (_isSent && {!_isWriting} && {(GVAR(draft) select 1) isEqualTo GVAR(sending)}) then {
    GVAR(draft) = ["", []];
};

if (_unit != ACE_player || {GVAR(state) != STATE_SENDING} || {GVAR(device) != _device} || {GVAR(recipient) != _number}) exitWith {};

[[[LLSTRING(NoNetwork), LLSTRING(Unavailable)] select _hasNetwork, LLSTRING(MessageSent)] select _isSent] call FUNC(showResult);
call FUNC(updateDisplay);
