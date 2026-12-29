#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Switches one or more phones on or off. Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Switch on <BOOL> (default: true)
 *
 * Return Value:
 * Number of phones that have been switched <NUMBER>
 *
 * Example:
 * [player, false] call ace_phone_fnc_setPower
 *
 * Public: Yes
 */

params [["_phones", "", ["", objNull, []]], ["_isOn", true, [true]]];

if (!isServer) exitWith {0};

if !(_phones isEqualType []) then {
    _phones = [_phones];
};

private _numbers = (_phones apply {_x call FUNC(resolveNumber)}) select {_x in GVAR(sims) && {((GVAR(sims) get _x) get "isOn") isNotEqualTo _isOn}};
_numbers = _numbers arrayIntersect _numbers;

{
    private _number = _x;
    private _sim = GVAR(sims) get _number;
    private _device = _sim get "device";
    private _holders = [_number] call FUNC(getHolders);
    _sim set ["isOn", _isOn];

    if (_holders isNotEqualTo []) then {
        [QGVAR(power), [_device, _isOn], _holders] call CBA_fnc_targetEvent;
    };

    if (!_isOn) then {
        {
            private _call = GVAR(calls) get _x;

            if (isNil "_call") then {continue};

            if ((_call select 1) == _number) then {
                [_x] call FUNC(endCall);
            } else {
                // Somebody is calling this phone, it still gets a missed call
                if ((_call select 2) == _number) then {
                    _call set [3, true];
                };
            };
        } forEach (keys GVAR(calls));

        [QGVAR(stopRinging), [_device, GVAR(callCount)]] call CBA_fnc_globalEvent;
    };

    // Connects to the network or leaves it
    [_number] call FUNC(transmit);

    // API
    [QGVAR(powered), [_number, _isOn]] call CBA_fnc_localEvent;
} forEach _numbers;

count _numbers // return
