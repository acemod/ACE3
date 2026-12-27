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

if (_temperature >= _maxTemperature) exitWith {};

// Fatigue is only known locally, share larger changes so that others can see how exhausted the player is
private _playerFatigue = ACE_player getVariable [QEGVAR(advanced_fatigue,aimFatigue), 0];
if (abs (_playerFatigue - (ACE_player getVariable [QGVAR(fatigue), 0])) >= 0.1) then {
    ACE_player setVariable [QGVAR(fatigue), _playerFatigue, true];
};

// Has to be checked after sharing the fatigue, as others might have the effect enabled
if (!GVAR(breathEffect)) exitWith {};

// Colder air results in denser breath
private _intensity = linearConversion [_maxTemperature, BREATH_TEMP_MAX_EFFECT, _temperature, 0.1, 1, true];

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
    private _isSpeaking = _canDetectSpeaking && {[_x] call EFUNC(nametags,isSpeaking)};

    if (CBA_missionTime >= _x getVariable [[QGVAR(nextBreath), QGVAR(nextSpeakingBreath)] select _isSpeaking, 0]) then {
        private _isPlayer = _x == ACE_player;
        private _fatigue = [_x getVariable [QGVAR(fatigue), 0], _playerFatigue] select _isPlayer;

        // Exertion from 0 (resting) to 1 (exhausted), heart rate is only available with medical
        private _exertion = selectMax [
            linearConversion [0, 5, vectorMagnitude velocity _x, 0, 0.7, true],
            linearConversion [80, 160, _x getVariable [QEGVAR(medical,heartRate), 80], 0, 1, true],
            _fatigue
        ];

        // Randomize so that units don't breathe in sync
        private _interval = linearConversion [0, 1, _exertion, 4, 1.5, true];

        if (_fatigue > 0.4) then {
            // Same interval as the breathing sounds of advanced fatigue
            private _soundInterval = 1 max (floor (9 - 10 * _fatigue) + 1);

            // The player's own breath is triggered by the sounds, so wait for the next one instead of breathing in between
            _interval = [_interval min _soundInterval, _soundInterval + 1.5] select _isPlayer;
        };

        _x setVariable [QGVAR(nextBreath), CBA_missionTime + _interval * (0.85 + random 0.3)];
        _x setVariable [QGVAR(nextSpeakingBreath), CBA_missionTime + 0.6 + random 0.6];

        if (
            ((eyePos _x) select 2) > 0 && // underwater command is not reliable for units
            {!(_x getVariable [QEGVAR(medical,inCardiacArrest), false])} &&
            {!isObjectHidden _x} &&
            {!(_x isKindOf "VirtualMan_F")} && // Invisible units, e.g. Zeus, spectator and headless client
            {!_isPlayer || {cameraView != "GUNNER"}} // Don't obstruct view through optics
        ) then {
            // Speaking results in more frequent, but thinner clouds
            [_x, _intensity * ([1, 0.5] select _isSpeaking), _exertion] call FUNC(createBreath);
        };
    };
} forEach _units;
