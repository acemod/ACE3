#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Opens a screen of the phone. The current one is remembered for going back.
 *
 * Arguments:
 * 0: State <STRING>
 * 1: List <STRING> (default: current one)
 *
 * Return Value:
 * None
 *
 * Example:
 * ["list", "messages"] call ace_phone_fnc_openScreen
 *
 * Public: No
 */

params ["_state", ["_list", GVAR(list)]];

GVAR(history) pushBack [GVAR(state), GVAR(list), GVAR(index), GVAR(input)];
GVAR(state) = _state;
GVAR(list) = _list;
GVAR(index) = 0;
GVAR(input) = "";
GVAR(tap) = [];

call FUNC(refreshEntries);
