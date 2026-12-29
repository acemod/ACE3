#include "..\script_component.hpp"
/*
 * Author: Garth 'L-H' de Wet, OverlordZorn
 * Dials the number passed and detonates the explosive.
 *
 * Arguments:
 * 0: Unit to do dialing <OBJECT> (default: objNull)
 * 1: Code to dial <STRING> (default: "")
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "2131"] call ace_explosives_fnc_dialPhone
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_code", "", [""]]];
TRACE_2("params",_unit,_code);

if (!alive _unit || {!local _unit} || {_code == ""}) exitWith {};

if (_unit getVariable [QGVAR(dialing), false]) exitWith {};

_unit setVariable [QGVAR(dialing), true, true];

private _explosive = _code call FUNC(getSpeedDialExplosive);
private _explosiveObject = _explosive param [0, objNull];
private _ringtone = [];
private _ringTimes = [];
private _endTime = 1.5;

if (!isNull _explosiveObject) then {
    private _config = configOf _explosiveObject;
    (getArray (_config >> QGVAR(callConnectTime))) params [["_connectTimeMin", 1, [0]], ["_connectTimeMax", 8, [0]]];
    private _timingOffset = getNumber (_config >> QGVAR(detonationTimingOffset));

    _ringtone = [_config] call FUNC(getRingtone);
    _ringtone params ["", "_duration", "", "", "", "_pause"];

    private _connectTime = ((ceil random _connectTimeMax) + _connectTimeMin) max 2;
    private _rings = GVAR(cellphoneRingsMin) + floor random ((GVAR(cellphoneRingsMax) - GVAR(cellphoneRingsMin)) max 0 + 1);

    for "_i" from 0 to _rings - 1 do {
        _ringTimes pushBack (_connectTime + _i * (_duration + _pause));
    };

    // Detonates around the end of the last ring
    _endTime = (_ringTimes select -1) + ((_duration - _timingOffset + random (_timingOffset * 2)) max 0.5);
};

TRACE_4("dialing",_explosiveObject,_ringtone,_ringTimes,_endTime);

// The mobile phone (ace_phone) has already played the first tone
private _nextTone = (GVAR(lastDialTone) + DIAL_TONE_INTERVAL - CBA_missionTime) max 0;

// UI is only open for player
if (_unit == ACE_player) then {
    ctrlSetText [1400, "Calling"];
};

// Handle UI and sounds
[{
    params ["_args", "_pfhID"];
    _args params ["_unit", "_explosive", "_explosiveObject", "_ringtone", "_ringTimes", "_startTime", "_endTime", "_nextTone", "_step", "_sound"];

    private _time = CBA_missionTime - _startTime;

    // End call and detonate explosive
    if (_time >= _endTime) exitWith {
        _pfhID call CALLSTACK(CBA_fnc_removePerFrameHandler);
        stopSound _sound;

        if (!isNull _explosiveObject) then {
            [_unit, -1, [_explosive select 0, _explosive select 2], "ACE_Cellphone"] call FUNC(detonateExplosive);
        };

        _unit setVariable [QGVAR(dialing), nil, true];

        // UI is only open for player
        if (_unit == ACE_player) then {
            ctrlSetText [1400, "Call Ended!"];
        };
    };

    if (_unit == ACE_player && {_time >= _nextTone}) then {
        _args set [7, _time + DIAL_TONE_INTERVAL];
        _args set [9, call FUNC(playDialTone)];
    };

    // UI is only open for player
    if (_unit == ACE_player) then {
        ctrlSetText [1400, format ["Calling%1", ["", ".", "..", "..."] select (_step % 4)]];
    };

    _args set [8, _step + 1];

    if (_ringTimes isEqualTo [] || {_time < _ringTimes select 0}) exitWith {};

    _ringTimes deleteAt 0;

    if (!isNull _explosiveObject && {[_unit, -1, _explosiveObject, _explosive select 2, "ACE_Cellphone"] call FUNC(checkDetonateHandlers)}) then {
        _ringtone params ["_file", "", "_volume", "_pitch", "_distance"];

        playSound3D [_file, objNull, false, getPosASL _explosiveObject, _volume, _pitch, _distance];
    };
}, 0.25, [_unit, _explosive, _explosiveObject, _ringtone, _ringTimes, CBA_missionTime, _endTime, _nextTone, 1, -1]] call CALLSTACK(CBA_fnc_addPerFrameHandler);

nil
