#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Saves a message on a phone that can be reached and tells the phone of the sender about it.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number of the phone <STRING>
 * 1: Message, see fnc_queueMessage.sqf <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["12345678", ["HQ", "Return to base", 12, [], 0]] call ace_phone_fnc_deliverMessage
 *
 * Public: No
 */

params ["_number", "_message"];
_message params ["_other", "_text", "_time", "_sender"];

[_number, _other, _text, MESSAGE_UNREAD, _time] call FUNC(addMessage);
[_number] call FUNC(transmit);

if (_sender isEqualTo [] || {!GVAR(deliveryReports)}) exitWith {};

_sender params ["_senderNumber", "_messageID"];

private _sim = GVAR(sims) get _senderNumber;
private _messages = _sim get "messages";
private _index = _messages findIf {(_x select 0) == _messageID};

// Could be deleted already
if (_index == -1) exitWith {};

(_messages select _index) set [4, MESSAGE_DELIVERED];

private _holders = [_senderNumber] call FUNC(getHolders);

if (_holders isNotEqualTo []) then {
    [QGVAR(messageDelivered), [_sim get "device", _messageID], _holders] call CBA_fnc_targetEvent;
};
