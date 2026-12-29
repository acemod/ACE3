#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Stops the alarm or timer a phone of the player rings for.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1"] call ace_phone_fnc_stopAlarm
 *
 * Public: No
 */

params ["_device"];

if !(_device in GVAR(dueAlarms)) exitWith {};

GVAR(dueAlarms) deleteAt _device;
[QGVAR(stopRinging), [format ["%1_%2", _device, clientOwner], GVAR(alarmID)]] call CBA_fnc_globalEvent;
