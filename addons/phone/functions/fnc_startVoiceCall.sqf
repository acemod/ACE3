#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Connects two players who can talk to each other.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit of the caller <OBJECT>
 * 1: Number of the caller <STRING>
 * 2: Unit that has answered <OBJECT>
 * 3: Number that was called <STRING>
 * 4: Class name of the voice system <STRING>
 *
 * Return Value:
 * Players are connected <BOOL>
 *
 * Example:
 * [player, "12345678", otherPlayer, "87654321", "My_VoiceSystem"] call ace_phone_fnc_startVoiceCall
 *
 * Public: No
 */

params ["_caller", "_callerNumber", "_unit", "_number", "_system"];

GVAR(callCount) = GVAR(callCount) + 1;
private _id = GVAR(callCount);
private _linkID = format [QGVAR(%1), _id];
private _units = [_caller, _unit];
private _numbers = [_callerNumber, _number];
private _qualities = [_numbers] call FUNC(getQualities);

// Only false means that there is no free line, code without a return value is fine
if ([[_linkID, _units, _qualities] call ((GVAR(voiceSystems) get _system) get "onServerStart")] isEqualTo [false]) exitWith {
    false // return
};

// It is code from other addons, it could have changed the variables of this function
_this params ["_caller", "_callerNumber", "_unit", "_number", "_system"];
_id = GVAR(callCount);
_linkID = format [QGVAR(%1), _id];
_units = [_caller, _unit];
_numbers = [_callerNumber, _number];
_qualities = [_numbers] call FUNC(getQualities);

GVAR(voiceLinks) set [_id, createHashMapFromArray [["system", _system], ["linkID", _linkID], ["units", _units], ["numbers", _numbers], ["qualities", _qualities]]];

GVAR(conversations) set [_callerNumber, [_id, _caller, _number, {}, []]];
GVAR(conversations) set [_number, [_id, _unit, _callerNumber, {}, []]];

{
    _x params ["_talker", "_ownNumber", "_partner", "_otherNumber", "_quality", "_isOutgoing"];

    // The caller has hung up in the meantime, known at once if the server is that player
    if !(_id in GVAR(voiceLinks)) exitWith {};

    [
        QGVAR(conversation),
        [_talker, (GVAR(sims) get _ownNumber) get "device", _id, _otherNumber, "", "", _isOutgoing, [_system, _linkID, _partner, _quality]],
        _talker
    ] call CBA_fnc_targetEvent;
} forEach [
    [_caller, _callerNumber, _unit, _number, _qualities select 0, true],
    [_unit, _number, _caller, _callerNumber, _qualities select 1, false]
];

true // return
