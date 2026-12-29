#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds messages, calls and contacts to one or more phones without a sound, as if they were already there.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Messages, oldest first <ARRAY> (default: [])
 * - 0: Name or number of the other side <STRING>
 * - 1: Text <STRING>
 * - 2: Time of day from 0 to 24, -1 for the current one <NUMBER> (default: -1)
 * - 3: Was sent by this phone <BOOL> (default: false)
 * 2: Calls, oldest first. Every number is only listed once <ARRAY> (default: [])
 * - 0: Name or number of the other side <STRING>
 * - 1: Time of day from 0 to 24, -1 for the current one <NUMBER> (default: -1)
 * - 2: Was called by this phone, otherwise it is a missed call <BOOL> (default: false)
 * 3: Contacts [name, number] <ARRAY> (default: [])
 *
 * Return Value:
 * Number of phones <NUMBER>
 *
 * Example:
 * ["55501234", [["Boris", "The truck leaves at 5", 22.5]], [["5550100", 23]], [["Boris", "5550100"]]] call ace_phone_fnc_addContents
 *
 * Public: Yes
 */

params [["_phones", "", ["", objNull, []]], ["_messages", [], [[]]], ["_calls", [], [[]]], ["_contacts", [], [[]]]];

if (!isServer) exitWith {0};

if !(_phones isEqualType []) then {
    _phones = [_phones];
};

private _numbers = (_phones apply {_x call FUNC(resolveNumber)}) select {_x in GVAR(sims)};
_numbers = _numbers arrayIntersect _numbers;

private _sentType = [MESSAGE_SENT, MESSAGE_DELIVERED] select GVAR(deliveryReports);

{
    private _phone = _x;

    {
        _x params [["_other", "", [""]], ["_text", "", [""]], ["_time", -1, [0]], ["_isSent", false, [false]]];

        [_phone, _other call FUNC(cleanSender), _text, [MESSAGE_READ, _sentType] select _isSent, [_time, dayTime] select (_time < 0)] call FUNC(addMessage);
    } forEach _messages;

    {
        _x params [["_other", "", [""]], ["_time", -1, [0]], ["_isOutgoing", false, [false]]];

        [_phone, _other call FUNC(cleanSender), [CALL_MISSED, CALL_CONNECTED] select _isOutgoing, [_time, dayTime] select (_time < 0)] call FUNC(addToLog);
    } forEach _calls;

    {
        _x params [["_name", "", [""]], ["_number", "", [""]]];

        [_phone, _name, _number] call FUNC(addContact);
    } forEach _contacts;
} forEach _numbers;

count _numbers // return
