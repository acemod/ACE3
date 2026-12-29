#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns what the open phone rings for: an incoming call.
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

[] // return
