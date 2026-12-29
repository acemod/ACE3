#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Lets phones ring until calls of other players are answered, and ends conversations of players who can't talk to each other anymore.
 * Must be called on the server.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_updatePlayerCalls
 *
 * Public: No
 */

// Every client stops the ringtone after a while
private _ringing = []; // [call ID, net ID of the caller]

{
    _y params ["_callID", "", "", ["_isSilenced", false], ["_canAnswer", false]];

    if (_canAnswer && {!_isSilenced} && {!(_x in GVAR(missionCalls))}) then {
        _ringing pushBack [_callID, _x];
    };
} forEach GVAR(calls);

_ringing sort true;
private _numbers = ((values GVAR(missionCalls)) select {_x get "isRinging"}) apply {_x get "number"};

{
    _x params ["_callID", "_netID"];
    private _unit = objectFromNetId _netID;
    private _call = GVAR(calls) get _netID;
    _call params ["", "_caller", "_number", "", "", "_nextTime"];

    // Has left
    if (!alive _unit || {!isPlayer _unit}) then {
        [_netID] call FUNC(endCall);
        continue;
    };

    private _callerSim = GVAR(sims) get _caller;

    // Has lost the network
    if ((_callerSim get "reception") <= 0) then {
        [_callID, _netID, _unit, _callerSim get "device", _caller, _number] call FUNC(finishCall);
        continue;
    };

    // Only the oldest call is shown, those of the mission come first
    if ((_numbers pushBackUnique _number) == -1 || {_number in GVAR(conversations)}) then {continue};

    // It is a missed call in the end
    if !([_number] call FUNC(isReachable)) then {
        _call set [3, true];
        [QGVAR(stopRinging), [(GVAR(sims) get _number) get "device", GVAR(callCount)]] call CBA_fnc_globalEvent;
        continue;
    };

    if (CBA_missionTime < _nextTime) then {continue};

    _call set [5, CBA_missionTime + RING_DURATION];
    [QGVAR(stopRinging), [(GVAR(sims) get _number) get "device", GVAR(callCount)]] call CBA_fnc_globalEvent;
    [_number, _caller] call FUNC(ring);
} forEach _ringing;

{
    private _link = GVAR(voiceLinks) get _x;
    private _units = _link get "units";

    if (_units findIf {!alive _x} != -1 || {((_units + [[_link get "system"]]) call FUNC(getVoiceSystem)) == ""}) then {
        [_x, false] call FUNC(endConversation);
        continue;
    };

    private _qualities = [_link get "numbers"] call FUNC(getQualities);

    if (_qualities isEqualTo (_link get "qualities")) then {continue};

    _link set ["qualities", _qualities];

    {
        [QGVAR(voiceQuality), [_link get "linkID", _qualities select _forEachIndex], _x] call CBA_fnc_targetEvent;
    } forEach _units;

    [_link get "linkID", _qualities] call ((GVAR(voiceSystems) get (_link get "system")) get "onServerUpdate");
} forEach (keys GVAR(voiceLinks));
