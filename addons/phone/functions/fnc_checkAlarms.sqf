#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Lets phones ring once their alarm or timer is due. Phones that are switched off or not carried anymore stay silent.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_checkAlarms
 *
 * Public: No
 */

private _due = [];

if (count GVAR(alarms) > 0) then {
    (date call FUNC(getDate)) params ["_day", "_minute"];

    {
        _y params ["_alarmDay", "_alarmMinute"];

        if (_day > _alarmDay || {_day == _alarmDay && {_minute >= _alarmMinute}}) then {
            _due pushBack [_x, LLSTRING(Alarm), [_alarmMinute] call FUNC(formatClock), GVAR(alarms)];
        };
    } forEach GVAR(alarms);
};

{
    if (CBA_missionTime >= _y) then {
        _due pushBack [_x, LLSTRING(Timer), [0] call FUNC(formatClock), GVAR(timers)];
    };
} forEach GVAR(timers);

{
    _x params ["_device", "_title", "_time", "_alarms"];

    _alarms deleteAt _device;

    if (_device in GVAR(carried) && {IS_ON(_device)}) then {
        [_device, _title, _time] call FUNC(startAlarm);
    };
} forEach _due;

private _realAlarm = GVAR(realAlarms) get REAL_ALARM_KEY;

if (isNil "_realAlarm") exitWith {};

_realAlarm params ["_alarmDay", "_alarmMinute"];
(systemTime call FUNC(getDate)) params ["_day", "_minute"];
private _delay = (_day - _alarmDay) * 1440 + _minute - _alarmMinute;

if (_delay < 0) exitWith {};

// Waits until the player has a phone, unless it is too late
if (_delay > REAL_ALARM_MAX_DELAY) exitWith {
    [[]] call FUNC(setRealAlarm);
};

// Another alarm on the phone has to be confirmed first
private _phones = (keys GVAR(carried)) select {IS_ON(_x) && {!(_x in GVAR(dueAlarms))}};

if (_phones isEqualTo [] || {!alive ACE_player}) exitWith {};

// Preferably the phone the player is using
private _device = [_phones select 0, GVAR(device)] select (GVAR(device) in _phones);

[[]] call FUNC(setRealAlarm);
[_device, LLSTRING(RealTime), [_alarmMinute] call FUNC(formatClock), QPATHTO_R(data\sounds\alarm_clock.wss)] call FUNC(startAlarm);
