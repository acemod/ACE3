#include "..\script_component.hpp"
/*
 * Author: Garth 'L-H' de Wet
 * Starts a timer for an explosive.
 *
 * Arguments:
 * 0: Explosive <OBJECT> (default: objNull)
 * 1: Time until detonation <NUMBER> (default: 0)
 * 2: Trigger classname <STRING> (default: "#timer")
 * 3: Unit <OBJECT> (default: objNull)
 * 4: Follow the in-game clock, detonates earlier or later if time multiplier or time of day change <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, 10] call ace_explosives_fnc_startTimer
 *
 * Public: Yes
 */

params [["_explosive", objNull, [objNull]], ["_delay", 0, [0]], ["_trigger", "#timer", [""]], ["_unit", objNull, [objNull]], ["_followClock", false, [false]]];
TRACE_5("Starting timer",_explosive,_delay,_trigger,_unit,_followClock);

if (isNull _explosive) exitWith {};

// Run the timer on the server, in case the player disconnects
if (!isServer) exitWith {
    [QGVAR(startTimer), _this] call CBA_fnc_serverEvent;
};

// Tell everyone when the explosive detonates, also JIP clients, for as long as it exists
private _endTime = CBA_missionTime + _delay;
private _jipID = [QGVAR(timerUpdated), [_explosive, _endTime, false]] call CBA_fnc_globalEventJIP;
[_jipID, _explosive] call CBA_fnc_removeGlobalEventJIP;

if (_followClock) then {
    // Time left is counted in in-game time, so that changes to the time multiplier and skipped time are accounted for
    [{
        params ["_args", "_pfhID"];
        _args params ["_explosive", "_trigger", "_unit", "_jipID", "_endTime", "_clockTimeLeft", "_lastDay", "_lastDayTime", "_lastCorrection"];

        if (isNull _explosive) exitWith {
            _pfhID call CBA_fnc_removePerFrameHandler;
            _jipID call CBA_fnc_removeGlobalEventJIP;
        };

        // Clock can also be set back or to another day
        (call FUNC(getClockTime)) params ["_day", "_dayTime"];

        _clockTimeLeft = _clockTimeLeft - ((_day - _lastDay) * 24 + _dayTime - _lastDayTime) * 3600;

        if (_clockTimeLeft <= 0) exitWith {
            TRACE_1("Explosive detonating from clock timer",_explosive);

            _pfhID call CBA_fnc_removePerFrameHandler;
            _jipID call CBA_fnc_removeGlobalEventJIP;

            [_unit, -1, [_explosive, 0], _trigger] call FUNC(detonateExplosive);
        };

        _args set [5, _clockTimeLeft];
        _args set [6, _day];
        _args set [7, _dayTime];

        // Correct the countdown if the clock runs differently than expected
        // At most once a second, as missions can also speed up time by skipping it in small steps
        private _newEndTime = CBA_missionTime + _clockTimeLeft / timeMultiplier;

        if (abs (_newEndTime - _endTime) > 1 && {CBA_missionTime - _lastCorrection >= 1}) then {
            _args set [4, _newEndTime];
            _args set [8, CBA_missionTime];
            [QGVAR(timerUpdated), [_explosive, _newEndTime, true], _jipID] call CBA_fnc_globalEventJIP;
        };
    }, 0.25, [_explosive, _trigger, _unit, _jipID, _endTime, _delay * timeMultiplier] + call FUNC(getClockTime) + [-1]] call CBA_fnc_addPerFrameHandler;
} else {
    [{
        params ["_explosive", "_trigger", "_unit", "_jipID"];
        TRACE_1("Explosive detonating from timer",_explosive);

        _jipID call CBA_fnc_removeGlobalEventJIP;

        if (isNull _explosive) exitWith {};

        [_unit, -1, [_explosive, 0], _trigger] call FUNC(detonateExplosive);
    }, [_explosive, _trigger, _unit, _jipID], _delay] call CBA_fnc_waitAndExecute;
};

// global event for timer started (named so it does not conflict with the server only event)
[QGVAR(timerStarted), [_explosive, _delay, _trigger, _unit]] call CBA_fnc_globalEvent;
