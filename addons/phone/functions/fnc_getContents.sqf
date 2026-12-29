#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the messages, calls and contacts of a phone. Must be called on the server.
 *
 * Arguments:
 * 0: Unit or number of the phone <OBJECT or STRING>
 *
 * Return Value:
 * [messages, calls, contacts] in the format of ace_phone_fnc_addContents, but newest first. Empty if there is no phone <ARRAY>
 *
 * Example:
 * [player] call ace_phone_fnc_getContents
 *
 * Public: Yes
 */

params [["_phone", "", ["", objNull]]];

if (!isServer) exitWith {[]};

private _sim = GVAR(sims) get (_phone call FUNC(resolveNumber));

if (isNil "_sim") exitWith {[]};

[
    (_sim get "messages") apply {
        _x params ["", "_other", "_text", "_time", "_type"];

        [_other, _text, _time, _type in [MESSAGE_SENT, MESSAGE_DELIVERED]]
    },
    (_sim get "log") apply {
        _x params ["_other", "_type", "_time"];

        [_other, _time, !(_type in [CALL_MISSED, CALL_ANSWERED])]
    },
    (_sim get "contacts") apply {_x select [0, 2]}
] // return
