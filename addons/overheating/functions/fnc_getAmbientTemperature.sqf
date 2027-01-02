#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the ambient air temperature, which is the lowest temperature a weapon can cool down to.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Ambient temperature in degrees Celsius <NUMBER>
 *
 * Example:
 * call ace_overheating_fnc_getAmbientTemperature
 *
 * Public: No
 */

if (missionNamespace getVariable [QEGVAR(weather,enabled), false]) exitWith {
    ((getPosASL ACE_player) select 2) call EFUNC(weather,calculateTemperatureAtHeight)
};

ambientTemperature select 0
