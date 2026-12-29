#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Opens the phone.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1"] call ace_phone_fnc_openPhone
 *
 * Public: No
 */

params ["_device"];

if !(_device in GVAR(carried)) exitWith {};

closeDialog 0;

GVAR(device) = _device;
GVAR(lastDevice) = _device;
call FUNC(goIdle);
GVAR(keysDown) = [];

// The conversation has continued in the meantime
if ((GVAR(conversation) param [0, ""]) == _device) then {
    GVAR(state) = STATE_TALKING;
};

createDialog QGVAR(display);
