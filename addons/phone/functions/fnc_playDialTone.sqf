#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Repeats the dial tone until the call ends or another one is started.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_playDialTone
 *
 * Public: No
 */

GVAR(sound) = call EFUNC(explosives,playDialTone);

[{
    if (GVAR(state) != STATE_CALLING || {GVAR(sound) != _this}) exitWith {};

    call FUNC(playDialTone);
}, GVAR(sound), DIAL_TONE_INTERVAL] call CBA_fnc_waitAndExecute;
