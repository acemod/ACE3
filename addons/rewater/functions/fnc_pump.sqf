#include "..\script_component.hpp"
/*
 * Author: GitHawk, QuantX, Zorn
 * Transfers the water of one tick.
 * Run on server only.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 * 1: Object to fill <OBJECT>
 * 2: Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, _sink, _nozzle] call ace_rewater_fnc_pump
 *
 * Public: No
 */

params ["_source", "_sink", "_nozzle"];

// Use mission time to take time acceleration and pause into account
private _lastTick = _nozzle getVariable QGVAR(lastTickMissionTime);
_nozzle setVariable [QGVAR(lastTickMissionTime), CBA_missionTime];

// Only save the time in the first tick
if (isNil "_lastTick") exitWith {};

private _isInfinite = (_source call FUNC(getCapacity)) == WATER_INFINITE;
private _waterInSource = _source call FUNC(getWater);
private _waterInSink = _sink call FUNC(getWater);
private _sinkCapacity = _sink call FUNC(getCapacity);
private _space = (_sinkCapacity - _waterInSink) max 0;

// Don't take more than there is in the source and don't put more into the sink than there is space for
private _amount = (GVAR(rate) * (CBA_missionTime - _lastTick)) min _space;

if (!_isInfinite) then {
    _amount = (_amount min _waterInSource) max 0;
    [_source, _waterInSource - _amount] call FUNC(setWater);
};

private _isFull = _amount >= _space;
private _isEmpty = !_isInfinite && {_amount >= _waterInSource};

// Set exact capacity when full to avoid rounding errors
[_sink, [_waterInSink + _amount, _sinkCapacity] select _isFull] call FUNC(setWater);

// Source can be deleted while pumping, so the nozzle needs to know the amount too
private _counter = (_nozzle getVariable [QGVAR(waterCounter), 0]) + _amount;
_nozzle setVariable [QGVAR(waterCounter), _counter];
_source setVariable [QGVAR(waterCounter), _counter, true];

// API
[QGVAR(tick), [_source, _sink, _amount, _nozzle]] call CBA_fnc_localEvent;

if (!_isFull && {!_isEmpty}) exitWith {};

[_nozzle, ["empty", "full"] select _isFull] call FUNC(stopPump);

private _user = _nozzle getVariable [QGVAR(user), objNull];

if (isNull _user) exitWith {};

[QEGVAR(common,displayTextStructured), [[LSTRING(hint_SourceEmpty), LSTRING(hint_Completed)] select _isFull, 2, _user], _user] call CBA_fnc_targetEvent;
