#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Starts, repeats and ends the calls of ace_phone_fnc_callPhone, and ends conversations of players who are gone.
 * Runs twice per second on the server.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_updateMissionCalls
 *
 * Public: No
 */

{
    private _id = _x;
    private _call = GVAR(missionCalls) get _id;
    private _number = _call get "number";

    if (_call get "isRinging") then {
        private _isReachable = [_number] call FUNC(isReachable);

        if (_isReachable && {CBA_missionTime < (_call get "endTime")}) exitWith {
            // Every client stops the ringtone after a while
            if (CBA_missionTime >= (_call get "nextTime")) then {
                _call set ["nextTime", CBA_missionTime + RING_DURATION];
                [QGVAR(stopRinging), [(GVAR(sims) get _number) get "device", GVAR(callCount)]] call CBA_fnc_globalEvent;
                [_number, _call get "caller"] call FUNC(ring);
            };
        };

        [_id] call FUNC(endCall);
        [_id] call FUNC(handleUnansweredCall);
    } else {
        if (CBA_missionTime < (_call get "nextTime")) exitWith {};

        // Waits for the end of other calls
        if (_number in GVAR(conversations) || {[_number] call FUNC(isCalled)} || {!([_number] call FUNC(isReachable))}) exitWith {
            _call set ["nextTime", CBA_missionTime + PENDING_RETRY];
        };

        private _attempts = _call get "attempts";

        if (_attempts > 0) then {
            _call set ["attempts", _attempts - 1];
        };

        _call set ["isRinging", true];
        _call set ["endTime", CBA_missionTime + MISSION_CALL_DURATION];
        _call set ["nextTime", CBA_missionTime + RING_DURATION];

        GVAR(callCount) = GVAR(callCount) + 1;
        GVAR(calls) set [_id, [GVAR(callCount), _call get "caller", _number, false, true]];
        [_number, _call get "caller"] call FUNC(ring);
    };
} forEach (keys GVAR(missionCalls));

{
    // Has ended with the one of the other player
    if !(_x in GVAR(conversations)) then {continue};

    (GVAR(conversations) get _x) params ["_id", "_unit"];

    if (!alive _unit || {!(_unit call EFUNC(common,isPlayer))}) then {
        [_id, false] call FUNC(endConversation);
    };
} forEach (keys GVAR(conversations));
