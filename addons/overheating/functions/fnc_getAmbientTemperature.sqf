#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the ambient air temperature, which is the lowest temperature a weapon can cool down to.
 * Uses the simulated temperature at the player's altitude if ACE Weather is enabled, otherwise the engine's temperature.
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
    // Sea level is used on dedicated servers, as there is no player
    ((getPosASL ACE_player) select 2) call EFUNC(weather,calculateTemperatureAtHeight)
};

ambientTemperature select 0
