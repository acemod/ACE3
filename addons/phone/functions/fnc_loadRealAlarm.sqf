#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Loads the alarm with the time of the computer from the profile, so that it also works in the next mission.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_loadRealAlarm
 *
 * Public: No
 */

GVAR(realAlarms) = createHashMap; // Only one, see REAL_ALARM_KEY

private _alarm = profileNamespace getVariable [QGVAR(realAlarm), []];

if (_alarm isEqualTypeArray [0, 0]) then {
    GVAR(realAlarms) set [REAL_ALARM_KEY, _alarm];
};
