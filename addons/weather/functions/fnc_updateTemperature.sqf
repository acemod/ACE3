#include "..\script_component.hpp"
/*
 * Author: ACE2 Team
 * Smoothly updates GVAR(currentTemperature) on the server (based on time of day and map data)
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * [] call ace_weather_fnc_updateTemperature
 *
 * Public: No
 */

private _month = date select 1;
private _timeRatio = abs(dayTime - 12) / 12;

// API
if (!isNil QGVAR(temperatureShiftAPIinProgress)) then {
    GVAR(temperatureShiftAPI) = 0;
    {
        GVAR(temperatureShiftAPI) = GVAR(temperatureShiftAPI) + 
        (if (_y isEqualType 0) then {
            _y
        } else {
            _y params ["_startTime", "_endTime", "_startShift", "_endShift"];
            if (CBA_missionTime > _endTime) then { GVAR(temperatureShiftAPIinProgress) set [_x, _endShift] };
            linearConversion [_startTime, _endTime, CBA_missionTime, _startShift, _endShift, true]
        });
    } forEach GVAR(temperatureShiftAPIinProgress);
};

GVAR(currentTemperature) = (GVAR(TempDay) select (_month - 1)) * (1 - _timeRatio) + (GVAR(TempNight) select (_month - 1)) * _timeRatio;
GVAR(currentTemperature) = GVAR(currentTemperature) + GVAR(temperatureShift) - GVAR(badWeatherShift) * GVAR(currentOvercast) + GVAR(temperatureShiftAPI);

// Not available in older CBA versions
if (!isNil "CBA_fnc_getModifier") then {
    GVAR(currentTemperature) = GVAR(currentTemperature) + ([QGVAR(temperature)] call CBA_fnc_getModifier);
};

GVAR(currentTemperature) = round(GVAR(currentTemperature) * 10) / 10;

publicVariable QGVAR(currentTemperature);
