#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns what the open phone rings for: an incoming call, the alarm or the timer.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Title, text and name of the left key, or an empty array <ARRAY>
 *
 * Example:
 * call ace_phone_fnc_getNotice
 *
 * Public: No
 */

if (GVAR(device) in GVAR(incoming)) exitWith {
    (GVAR(incoming) get GVAR(device)) params ["_caller", "", ["_canAnswer", false]];

    if (_canAnswer) exitWith {
        [LLSTRING(IncomingCall), _caller call FUNC(getName), LLSTRING(Answer), LLSTRING(Decline)]
    };

    [LLSTRING(IncomingCall), _caller call FUNC(getName), LLSTRING(Silence)]
};

if (GVAR(device) in GVAR(dueAlarms)) exitWith {
    (GVAR(dueAlarms) get GVAR(device)) params ["_title", "_time"];

    [_title, _time, LLSTRING(Stop)]
};

[] // return
