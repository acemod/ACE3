#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Silences the ringing wristwatch.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Watch was ringing <BOOL>
 *
 * Example:
 * call ace_wristwatch_fnc_silence
 *
 * Public: No
 */

if (GVAR(ringEndTime) <= CBA_missionTime) exitWith {false};

GVAR(ringEndTime) = -1;

true
