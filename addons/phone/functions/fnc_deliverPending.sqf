#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Delivers messages that have been on their way long enough, to every phone one after another.
 * Runs every frame on the server, so that a message to everybody is spread.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_deliverPending
 *
 * Public: No
 */

private _finished = [];

{
    _y params ["_time", "_messages"];

    if (_time > CBA_missionTime) then {continue};

    if !(_x in GVAR(sims) && {[_x] call FUNC(isReachable)}) then {
        _y set [0, CBA_missionTime + PENDING_RETRY];

        continue
    };

    [_x, _messages deleteAt 0] call FUNC(deliverMessage);

    if (_messages isEqualTo []) then {
        _finished pushBack _x;
    } else {
        _y set [0, (CBA_missionTime + PENDING_INTERVAL) max ((_messages select 0) select 4)];
    };
} forEach GVAR(pending);

{
    GVAR(pending) deleteAt _x;
} forEach _finished;
