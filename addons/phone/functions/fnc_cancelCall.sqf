#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Stops calls of ace_phone_fnc_callPhone that were not answered yet. Their code is not executed. Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers or an array of them <OBJECT, STRING or ARRAY>
 * 1: Name or number of the caller, empty for all <STRING> (default: "")
 *
 * Return Value:
 * Number of calls that were stopped <NUMBER>
 *
 * Example:
 * [allPlayers, "Informant"] call ace_phone_fnc_cancelCall
 *
 * Public: Yes
 */

params [["_phones", "", ["", objNull, []]], ["_caller", "", [""]]];

if (!isServer) exitWith {0};

if !(_phones isEqualType []) then {
    _phones = [_phones];
};

_caller = _caller call FUNC(cleanSender);

private _numbers = _phones apply {_x call FUNC(resolveNumber)};
private _ids = (keys GVAR(missionCalls)) select {
    private _call = GVAR(missionCalls) get _x;

    (_call get "number") in _numbers && {_caller == "" || {(_call get "caller") == _caller}}
};

{
    if ((GVAR(missionCalls) get _x) get "isRinging") then {
        [_x] call FUNC(endCall);
    };

    GVAR(missionCalls) deleteAt _x;
} forEach _ids;

count _ids // return
