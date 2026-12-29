#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sends a message to a phone. It arrives after a random time, or once the phone can be reached.
 * Messages to the same phone stay in order. Must be called on the server.
 *
 * Arguments:
 * 0: Number of the phone <STRING>
 * 1: Number or name of the other side <STRING>
 * 2: Text <STRING>
 * 3: Number of the sender and ID of the message on their phone, if they get a delivery report <ARRAY> (default: [])
 *
 * Return Value:
 * None
 *
 * Example:
 * ["12345678", "HQ", "Return to base"] call ace_phone_fnc_queueMessage
 *
 * Public: No
 */

params ["_number", "_other", "_text", ["_sender", []]];

private _delay = random GVAR(deliveryTime);
private _message = [_other, _text, dayTime, _sender, CBA_missionTime + _delay];
private _isPhone = _number in GVAR(sims);

if (!(_number in GVAR(pending))) exitWith {
    if (_delay <= 0 && _isPhone && {[_number] call FUNC(isReachable)}) exitWith {
        [_number, _message] call FUNC(deliverMessage);
    };

    // Players could write to any number
    if (!_isPhone && {count GVAR(pending) >= PENDING_NUMBERS_MAX}) exitWith {
        WARNING_1("Too many undelivered messages - message to %1 is lost",_number);
    };

    GVAR(pending) set [_number, [CBA_missionTime + _delay, [_message]]];
};

private _messages = (GVAR(pending) get _number) select 1;
_messages pushBack _message;

// The phone couldn't store more either
if (count _messages > MESSAGES_MAX) then {
    _messages deleteAt 0;
};
