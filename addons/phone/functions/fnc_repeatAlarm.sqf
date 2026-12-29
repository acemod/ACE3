#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Rings for the alarm or timer, until it was silenced or has rung often enough. The display keeps showing it.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: ID of the alarm <NUMBER>
 * 2: Rings that are left <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1", 1, 3] call ace_phone_fnc_repeatAlarm
 *
 * Public: No
 */

params ["_device", "_alarmID", "_rings"];

if (((GVAR(dueAlarms) getOrDefault [_device, []]) param [2, -1]) != _alarmID) exitWith {};

// Separate from calls, which have IDs of the server. Other players could have carried the phone before
private _key = format ["%1_%2", _device, clientOwner];
[QGVAR(stopRinging), [_key, GVAR(alarmID)]] call CBA_fnc_globalEvent;

if !(_device in GVAR(carried)) exitWith {
    GVAR(dueAlarms) deleteAt _device;
};

if (_rings <= 0) exitWith {};

// The next ring needs a higher ID than the last stop
GVAR(alarmID) = GVAR(alarmID) + 1;
(GVAR(dueAlarms) get _device) set [2, GVAR(alarmID)];

// Calls are more important
if !(_device in GVAR(incoming)) then {
    [true, false, _key, GVAR(alarmID), (GVAR(dueAlarms) get _device) select 3] call FUNC(playAlert);
};

[LINKFUNC(repeatAlarm), [_device, GVAR(alarmID), _rings - 1], RING_DURATION] call CBA_fnc_waitAndExecute;
