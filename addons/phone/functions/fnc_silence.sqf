#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Silences the incoming call, the alarm or the timer of the open phone.
 * There is no voice connection yet, so calls can't be answered.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_silence
 *
 * Public: No
 */

if (GVAR(device) in GVAR(incoming)) exitWith {
    [QGVAR(stopRinging), [GVAR(device), (GVAR(incoming) get GVAR(device)) select 1]] call CBA_fnc_globalEvent;
    [QGVAR(silence), [GVAR(device)]] call CBA_fnc_serverEvent;
};

[GVAR(device)] call FUNC(stopAlarm);
