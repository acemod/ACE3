#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Saves a message on a phone and sends it to everybody who carries it.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number of the phone <STRING>
 * 1: Number or name of the other side <STRING>
 * 2: Text <STRING>
 * 3: Type, see MESSAGE_ macros <NUMBER>
 * 4: Time of day it was sent at <NUMBER> (default: dayTime)
 *
 * Return Value:
 * Message ID <NUMBER>
 *
 * Example:
 * ["12345678", "HQ", "Return to base", 2] call ace_phone_fnc_addMessage
 *
 * Public: No
 */

params ["_number", "_other", "_text", "_type", ["_time", dayTime]];

GVAR(messageCount) = GVAR(messageCount) + 1;

private _sim = GVAR(sims) get _number;
private _message = [GVAR(messageCount), _other, _text, _time, _type];
private _messages = _sim get "messages";

// Newest message first
_messages insert [0, [_message]];
_messages resize (count _messages min MESSAGES_MAX);

private _holders = [_number] call FUNC(getHolders);

if (_holders isNotEqualTo []) then {
    [QGVAR(message), [_sim get "device", +_message], _holders] call CBA_fnc_targetEvent;
};

_message select 0 // return
