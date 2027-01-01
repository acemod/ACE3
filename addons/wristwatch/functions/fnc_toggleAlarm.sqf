#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Switches the alarm of the wristwatch on or off.
 *
 * Arguments:
 * 0: Beep and show the new state as a hint, for when it isn't done with the buttons of the watch <BOOL> (default: false)
 *
 * Return Value:
 * Alarm is on <BOOL>
 *
 * Example:
 * true call ace_wristwatch_fnc_toggleAlarm
 *
 * Public: No
 */

params [["_feedback", false, [false]]];

GVAR(alarmEnabled) = !GVAR(alarmEnabled);

call FUNC(startMonitor);

if (_feedback) then {
    if (!GVAR(muted)) then {
        [QPATHTO_R(sounds\button.ogg), BUTTON_DISTANCE] call FUNC(playSound);
    };

    if (GVAR(alarmEnabled)) then {
        GVAR(alarmTime) params ["_hour", "_minute"];

        [[LLSTRING(AlarmOnHint), format ["%1:%2", [_hour, 2] call CBA_fnc_formatNumber, [_minute, 2] call CBA_fnc_formatNumber]]] call EFUNC(common,displayTextStructured);
    } else {
        [LSTRING(AlarmOffHint)] call EFUNC(common,displayTextStructured);
    };
};

GVAR(alarmEnabled)
