#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Starts the visible breath effect if it's cold enough at the camera's position and stops it if it's too warm.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_weather_fnc_checkBreathTemperature
 *
 * Public: No
 */

private _temperature = ((AGLToASL positionCameraToWorld [0, 0, 0]) select 2) call FUNC(calculateTemperatureAtHeight);

// Above this temperature, breath isn't visible at any humidity
private _isCold = _temperature < BREATH_TEMP_HUMID;

if (_isCold isEqualTo (GVAR(breathEffectHandle) != -1)) exitWith {};

TRACE_2("toggle breath effect",_temperature,_isCold);

if (_isCold) then {
    GVAR(breathEffectHandle) = [LINKFUNC(breathEffectPFH), 0.25] call CBA_fnc_addPerFrameHandler;
} else {
    GVAR(breathEffectHandle) call CBA_fnc_removePerFrameHandler;
    GVAR(breathEffectHandle) = -1;
    GVAR(breathIntensity) = 0;
};
