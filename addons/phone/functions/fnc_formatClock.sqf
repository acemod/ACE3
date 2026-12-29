#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Formats hours and minutes or minutes and seconds.
 *
 * Arguments:
 * 0: Minutes or seconds in total <NUMBER>
 *
 * Return Value:
 * Formatted time <STRING>
 *
 * Example:
 * [390] call ace_phone_fnc_formatClock
 *
 * Public: No
 */

params ["_total"];

format ["%1:%2", [floor (_total / 60), 2] call CBA_fnc_formatNumber, [_total % 60, 2] call CBA_fnc_formatNumber] // return
