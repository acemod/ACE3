#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Stops the ringtone or vibration of a phone on this client.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: ID of the newest ringing to stop <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1", 1] call ace_phone_fnc_stopRinging
 *
 * Public: No
 */

params ["_device", "_ringID"];

// Events from other clients can arrive late
if (_ringID < (GVAR(ringingStopped) getOrDefault [_device, -1])) exitWith {};

GVAR(ringingStopped) set [_device, _ringID];

{
    stopSound _x;
} forEach (GVAR(ringing) getOrDefault [_device, []]);

GVAR(ringing) deleteAt _device;
GVAR(incoming) deleteAt _device;
call FUNC(updateDisplay);
