#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the data of a phone, also if its SIM card is blocked.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 *
 * Return Value:
 * Data, empty if the phone is unknown <HASHMAP>
 *
 * Example:
 * ["ACE_Phone_1"] call ace_phone_fnc_getSim
 *
 * Public: No
 */

params ["_device"];

if (_device in GVAR(blockedDevices)) exitWith {
    GVAR(blockedDevices) get _device // return
};

GVAR(sims) getOrDefault [GVAR(deviceNumbers) getOrDefault [_device, ""], createHashMap] // return
