#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns how hard a unit is breathing. Rises immediately, but only falls slowly.
 * Has to be called with each breath, as the decrease is calculated from the previous call.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Exertion from 0 (resting) to 1 (exhausted) <NUMBER>
 *
 * Example:
 * player call ace_weather_fnc_getExertion
 *
 * Public: No
 */

params ["_unit"];

(_unit getVariable [QGVAR(exertion), [0, 0]]) params ["_lastExertion", "_lastTime"];

// Heart rate is only available with medical. Fatigue is only available for players, the own one is known exactly
private _exertion = selectMax [
    linearConversion [0, 5, vectorMagnitude velocity _unit, 0, 0.7, true],
    linearConversion [80, 160, _unit getVariable [QEGVAR(medical,heartRate), 80], 0, 1, true],
    _unit getVariable [[QGVAR(fatigue), QEGVAR(advanced_fatigue,aimFatigue)] select (_unit == ACE_player), 0],
    _lastExertion - (CBA_missionTime - _lastTime) / BREATH_RECOVERY_TIME
];

_unit setVariable [QGVAR(exertion), [_exertion, CBA_missionTime]];

_exertion
