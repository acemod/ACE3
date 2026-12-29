#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Makes a unit exhale in time with a breathing sound that just started. Only has a local effect.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Time until exhaling starts in the sound <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 0.7] call ace_weather_fnc_breatheWithSound
 *
 * Public: No
 */

params ["_unit", "_exhaleDelay"];

if (!GVAR(breathEffect) || {GVAR(breathIntensity) == 0}) exitWith {};

// Same limits as for breath without sounds
if (!isNull objectParent _unit || {_unit distance positionCameraToWorld [0, 0, 0] > GVAR(breathEffectDistance)}) exitWith {};

// No breath while inhaling
private _nextBreath = CBA_missionTime + _exhaleDelay + 1;
_unit setVariable [QGVAR(nextBreath), [_nextBreath, _nextBreath]];

[{
    params ["_unit"];

    if (!alive _unit || {GVAR(breathIntensity) == 0}) exitWith {};

    [_unit, false, true] call FUNC(breathe);
}, [_unit], _exhaleDelay] call CBA_fnc_waitAndExecute;
