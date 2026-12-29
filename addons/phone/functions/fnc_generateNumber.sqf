#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Generates an unused phone number with 8 digits.
 * With a UID the number is always the same, unless it is already taken.
 *
 * Arguments:
 * 0: UID, empty for a random number <STRING>
 *
 * Return Value:
 * Number <STRING>
 *
 * Example:
 * [getPlayerUID player] call ace_phone_fnc_generateNumber
 *
 * Public: No
 */

params ["_uid"];

private _number = "";

for "_try" from 0 to 100 do {
    private _high = floor random 9000;
    private _low = floor random 10000;

    // DO NOT CHANGE: Players keep their number across missions and servers, any change here gives everybody a new number
    if (_uid != "") then {
        _high = 0;
        _low = 0;

        // Two different primes, so that both halves are independent. Values stay small enough to be exact
        {
            _high = (_high * 37 + _x) mod 8999;
            _low = (_low * 41 + _x) mod 9973;
        } forEach toArray format ["%1/%2", _uid, _try];
    };

    // Never starts with 0
    _number = format ["%1%2", 1000 + _high, [_low, 4] call CBA_fnc_formatNumber];

    // Random numbers must not get the messages for a player who joins later
    if !(_number in GVAR(sims) || {_number in GVAR(services)} || {_uid == "" && {_number in GVAR(pending)}}) exitWith {};
};

_number // return
