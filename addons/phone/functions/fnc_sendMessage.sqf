#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sends a message to one or more phones. Must be called on the server.
 * Every phone gets it after its own random time, or as soon as it can be reached.
 *
 * Arguments:
 * 0: Units, numbers or an array of them <OBJECT, STRING or ARRAY>
 * 1: Text, can have any length <STRING>
 * 2: Name or number of the sender. Only numbers can be called or answered, "0" or an empty string is an unknown sender <STRING> (default: "")
 * 3: Condition, checked for every recipient. They don't get the message if it doesn't return true <CODE> (default: {true})
 * - 0: Unit that has or had the phone, can be null <OBJECT>
 * - 1: Number of the recipient <STRING>
 * - 2: Text <STRING>
 * - 3: Arguments <ANY>
 * 4: Arguments <ANY> (default: [])
 *
 * Return Value:
 * Number of recipients, including personal numbers nobody has yet <NUMBER>
 *
 * Example:
 * [player, "Return to base", "HQ"] call ace_phone_fnc_sendMessage
 *
 * Public: Yes
 */

params [["_recipients", "", ["", objNull, []]], ["_text", "", [""]], ["_sender", "", [""]], ["_condition", {true}, [{}]], ["_args", []]];

if (!isServer || {_text == ""}) exitWith {0};

if !(_recipients isEqualType []) then {
    _recipients = [_recipients];
};

_sender = _sender call FUNC(cleanSender);

private _numbers = (_recipients apply {_x call FUNC(resolveNumber)}) select {[_x] call FUNC(canReceive)};
_numbers = _numbers arrayIntersect _numbers;

// The condition is code from the mission, it could change the variables of this function. So everything is prepared before
private _messages = _numbers apply {
    private _holder = (GVAR(sims) getOrDefault [_x, createHashMap]) getOrDefault ["holder", objNull];

    [[_x, _sender, _text], [_holder, _x, _text, _args], _condition]
};
_messages = _messages select {
    private _isAllowed = (_x select 1) call (_x select 2);

    !isNil "_isAllowed" && {_isAllowed isEqualTo true}
};

{
    (_x select 0) call FUNC(queueMessage);
} forEach _messages;

count _messages // return
