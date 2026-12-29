#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Prepares the next try of a call of the mission, or ends it if there are none left.
 * Must be called on the server.
 *
 * Arguments:
 * 0: ID of the call <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["mission_1"] call ace_phone_fnc_handleUnansweredCall
 *
 * Public: No
 */

params ["_id"];

private _call = GVAR(missionCalls) get _id;

if ((_call get "attempts") != 0) exitWith {
    _call set ["isRinging", false];
    _call set ["nextTime", CBA_missionTime + (_call get "pause")];
};

GVAR(missionCalls) deleteAt _id;

private _number = _call get "number";

[_call get "endCode", [(GVAR(sims) get _number) get "holder", _number, _call get "caller", _call get "args", "missed"]] call CBA_fnc_execNextFrame;
