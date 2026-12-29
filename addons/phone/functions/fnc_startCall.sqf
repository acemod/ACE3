#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Calls the entered number.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_startCall
 *
 * Public: No
 */

if (GVAR(input) == "") exitWith {};

GVAR(state) = STATE_CALLING;
GVAR(subject) = GVAR(input) call FUNC(getName);
GVAR(history) = [];
GVAR(list) = "";
GVAR(caller) = ACE_player;
GVAR(unread) set [GVAR(device), (GVAR(unread) getOrDefault [GVAR(device), []]) - [GVAR(input)]]; // Called back
call FUNC(playDialTone);

[QGVAR(dial), [GVAR(caller), GVAR(device), GVAR(input)]] call CBA_fnc_serverEvent;
