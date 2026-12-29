#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Lets a phone of the player ring for the alarm or timer.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: Title <STRING>
 * 2: Time <STRING>
 * 3: Sound file instead of the ringtone <STRING> (default: "")
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1", "Alarm", "06:30"] call ace_phone_fnc_startAlarm
 *
 * Public: No
 */

params ["_device", "_title", "_time", ["_sound", ""]];

[_device] call FUNC(stopAlarm);

GVAR(alarmID) = GVAR(alarmID) + 1;
GVAR(dueAlarms) set [_device, [_title, _time, GVAR(alarmID), _sound]];

[_device, GVAR(alarmID), ALARM_RINGS] call FUNC(repeatAlarm);
call FUNC(updateDisplay);
