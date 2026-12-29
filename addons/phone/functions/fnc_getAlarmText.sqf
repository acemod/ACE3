#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the time the alarm is set to or that is left on the timer.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: CLOCK_ALARM, CLOCK_TIMER or CLOCK_REAL <NUMBER>
 *
 * Return Value:
 * Time, empty if it is not set <STRING>
 *
 * Example:
 * ["ACE_Phone_1", 0] call ace_phone_fnc_getAlarmText
 *
 * Public: No
 */

params ["_device", "_clock"];

private _alarms = [GVAR(alarms), GVAR(timers), GVAR(realAlarms)] select _clock;
private _alarm = _alarms get ([_device, REAL_ALARM_KEY] select (_clock == CLOCK_REAL));

if (isNil "_alarm") exitWith {""};

if (_clock == CLOCK_TIMER) exitWith {
    [0 max ceil (_alarm - CBA_missionTime)] call FUNC(formatClock)
};

[_alarm select 1] call FUNC(formatClock) // return
