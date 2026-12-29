#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sets the alarm with the time of the computer and saves it in the profile.
 *
 * Arguments:
 * 0: Day and minute, see FUNC(getDate), or an empty array to delete it <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [[]] call ace_phone_fnc_setRealAlarm
 *
 * Public: No
 */

params ["_alarm"];

if (_alarm isEqualTo []) then {
    GVAR(realAlarms) deleteAt REAL_ALARM_KEY;
} else {
    GVAR(realAlarms) set [REAL_ALARM_KEY, _alarm];
};

profileNamespace setVariable [QGVAR(realAlarm), _alarm];
saveProfileNamespace; // Would be lost if the game crashes
