#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Moves a number with all its data to a new phone. The SIM card of the old one is blocked, but it keeps a copy of everything that is not on the card.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * Class name of the new phone, empty if there are no more phones available <STRING>
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_moveNumber
 *
 * Public: No
 */

params ["_number"];

private _sim = GVAR(sims) get _number;
private _oldDevice = _sim get "device";
private _device = [_number] call FUNC(createDevice);

if (_device == "") exitWith {""};

TRACE_3("moved",_number,_oldDevice,_device);

private _copy = +_sim;
_copy set ["device", _oldDevice];
_copy set ["owner", ""];
_copy set ["contacts", (_copy get "contacts") select {!(_x select 2)}];

GVAR(deviceNumbers) deleteAt _oldDevice;
GVAR(blockedDevices) set [_oldDevice, _copy];

// The new phone is switched on, even if somebody has switched off the old one
_sim set ["isOn", true];
_sim set ["holder", objNull];

{
    private _call = GVAR(calls) get _x;

    if (!isNil "_call" && {(_call select 1) == _number}) then {
        [_x] call FUNC(endCall);
    };
} forEach (keys GVAR(calls));

if (_number in GVAR(conversations)) then {
    [(GVAR(conversations) get _number) select 0, false] call FUNC(endConversation);
};

[QGVAR(stopRinging), [_oldDevice, GVAR(callCount)]] call CBA_fnc_globalEvent;
[QGVAR(blocked), [_oldDevice, (_copy get "contacts") apply {_x select [0, 2]}]] call CBA_fnc_globalEvent;

_device // return
