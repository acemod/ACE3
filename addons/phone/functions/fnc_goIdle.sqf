#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Goes back to the start screen of the phone.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_goIdle
 *
 * Public: No
 */

GVAR(state) = [STATE_OFF, STATE_IDLE] select IS_ON(GVAR(device));
GVAR(list) = "";
GVAR(index) = 0;
GVAR(input) = "";
GVAR(history) = [];
GVAR(tap) = [];
GVAR(heldArrow) = "";

// Applications can already update the display
call FUNC(closeApp);
