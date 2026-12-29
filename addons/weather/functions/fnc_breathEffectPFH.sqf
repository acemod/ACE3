#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles visible breath of nearby units in cold weather. Effects are created locally.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_weather_fnc_breathEffectPFH
 *
 * Public: No
 */

// Humid air makes breath visible at higher temperatures
private _maxTemperature = linearConversion [0.5, 1, GVAR(currentHumidity), BREATH_TEMP_DRY, BREATH_TEMP_HUMID, true];

// Temperature decreases with altitude, so check at the camera's position
private _cameraPosition = positionCameraToWorld [0, 0, 0];
private _temperature = ((AGLToASL _cameraPosition) select 2) call FUNC(calculateTemperatureAtHeight);

// Colder air results in denser breath, 0 if it isn't visible
GVAR(breathIntensity) = [0, linearConversion [_maxTemperature, BREATH_TEMP_MAX_EFFECT, _temperature, 0.1, 1, true]] select (_temperature < _maxTemperature);

if (GVAR(breathIntensity) == 0) exitWith {};

// Fatigue is only known locally, share larger changes so that others can see how exhausted the player is
private _playerFatigue = ACE_player getVariable [QEGVAR(advanced_fatigue,aimFatigue), 0];
if (abs (_playerFatigue - (ACE_player getVariable [QGVAR(fatigue), 0])) >= 0.1) then {
    ACE_player setVariable [QGVAR(fatigue), _playerFatigue, true];
};

// Has to be checked after sharing the fatigue, as others might have the effect enabled
if (!GVAR(breathEffect)) exitWith {};

// Does not return dead units or units inside vehicles
private _units = _cameraPosition nearEntities ["CAManBase", GVAR(breathEffectDistance)];

if (count _units > BREATH_MAX_UNITS) then {
    // Only handle the closest units
    _units = _units apply {[_x distance _cameraPosition, _x]};
    _units sort true;
    _units resize BREATH_MAX_UNITS;
    _units = _units apply {_x select 1};
};

// Only available if nametags is loaded, supports ACRE, TFAR and VON
private _canDetectSpeaking = !isNil QEFUNC(nametags,isSpeaking);

{
    (_x getVariable [QGVAR(nextBreath), [0, 0]]) params ["_nextBreath", "_nextSpeakingBreath"];

    private _isSpeaking = _canDetectSpeaking && {[_x] call EFUNC(nametags,isSpeaking)};

    if (CBA_missionTime >= ([_nextBreath, _nextSpeakingBreath] select _isSpeaking)) then {
        [_x, _isSpeaking] call FUNC(breathe);
    };
} forEach _units;
