#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles closing the phone.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_onUnload
 *
 * Public: No
 */

if (GVAR(state) == STATE_CALLING) then {
    [QGVAR(hangUp), [GVAR(caller)]] call CBA_fnc_serverEvent;
};

stopSound GVAR(sound);
call FUNC(goIdle);
GVAR(holdID) = GVAR(holdID) + 1;
GVAR(device) = "";
