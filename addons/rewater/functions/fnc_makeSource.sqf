#include "..\script_component.hpp"
/*
 * Author: Dystopian, Zorn
 * Makes an object into a water source, which can also be filled.
 * Run on server only.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 * 1: Water capacity in liters, -10 for infinite water, -1 to disable <NUMBER> (default: 0)
 * 2: Hooks positions <ARRAY> (default: hooks from config or [[0, 0, 0]])
 * 3: Water amount in liters <NUMBER> (default: same as argument 1)
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, 2400, nil, 0] call ace_rewater_fnc_makeSource
 *
 * Public: Yes
 */

if (!isServer) exitWith {};

// Only run this after the settings are initialized
if !(EGVAR(common,settingsInitFinished)) exitWith {
    EGVAR(common,runAtSettingsInitialized) pushBack [FUNC(makeSource), _this];
};

if (!GVAR(enabled)) exitWith {};

params [
    ["_source", objNull, [objNull]],
    ["_waterCargo", 0, [0]],
    ["_hooks", nil, [[]]],
    ["_water", nil, [0]]
];
TRACE_4("makeSource",_source,_waterCargo,_hooks,_water);

if (
    !alive _source
    || {_waterCargo < 0 && {!(_waterCargo in [WATER_INFINITE, WATER_DISABLED])}}
) exitWith {};

private _waterCargoConfig = _source call FUNC(getWaterCargo);

// The capacity can't be smaller than in config, same as for refuel
private _capacity = if (_waterCargo < 0) then {_waterCargo} else {_waterCargoConfig max _waterCargo};
_source setVariable [QGVAR(capacity), _capacity, true];

// Set the level directly, as FUNC(setWater) doesn't change infinite or disabled sources
_water = if (_waterCargo < 0) then {
    _waterCargo
} else {
    if (isNil "_water") then {_water = _waterCargo};

    (_water min _capacity) max 0
};
[_source, _water] call EFUNC(field_rations,setRemainingWater);

if (_waterCargo == WATER_DISABLED) exitWith {};

if (
    !isNil "_hooks"
    && {_hooks isNotEqualTo []}
    && {_hooks findIf {!(_x isEqualTypeArray [0, 0, 0])} == -1}
) then {
    _source setVariable [QGVAR(hooks), _hooks, true];
};

// Only add if menu doesn't already exist, actions are hidden while the source is disabled
if (_waterCargoConfig != WATER_DISABLED || {!(_source isNil QGVAR(initSource_jipID))}) exitWith {};

private _jipID = [QGVAR(initSource), _source] call CBA_fnc_globalEventJIP;
[_jipID, _source] call CBA_fnc_removeGlobalEventJIP;
_source setVariable [QGVAR(initSource_jipID), _jipID];

// API
[QGVAR(sourceInitialized), [_source]] call CBA_fnc_globalEvent;
