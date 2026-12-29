#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sets the highest reception of one or more phones, it can be lower in areas of ace_phone_fnc_addReceptionArea. Must be called on the server.
 * Phones without reception can't call, be called or send messages, and get messages later.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Bars from 0 (no reception) to 5 <NUMBER> (default: 5)
 *
 * Return Value:
 * Number of phones that have been changed <NUMBER>
 *
 * Example:
 * [player, 2] call ace_phone_fnc_setReception
 *
 * Public: Yes
 */

params [["_phones", "", ["", objNull, []]], ["_reception", RECEPTION_MAX, [0]]];

if (!isServer) exitWith {0};

if !(_phones isEqualType []) then {
    _phones = [_phones];
};

_reception = 0 max round _reception min RECEPTION_MAX;

private _numbers = (_phones apply {_x call FUNC(resolveNumber)}) select {_x in GVAR(sims) && {((GVAR(sims) get _x) getOrDefault ["maxReception", RECEPTION_MAX]) != _reception}};
_numbers = _numbers arrayIntersect _numbers;

{
    (GVAR(sims) get _x) set ["maxReception", _reception];
} forEach _numbers;

if (_numbers isNotEqualTo []) then {
    call FUNC(updateReception);
};

count _numbers // return
