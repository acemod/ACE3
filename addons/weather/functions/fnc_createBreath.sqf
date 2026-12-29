#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Creates a cloud of visible breath in front of the mouth of a unit. Only has a local effect.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Intensity, from 0 (barely visible) to 1 (very cold) <NUMBER>
 * 2: Exertion, from 0 (resting) to 1 (exhausted) <NUMBER>
 * 3: Density coefficient <NUMBER> (default: 1)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 1, 0] call ace_weather_fnc_createBreath
 *
 * Public: No
 */

params ["_unit", "_intensity", "_exertion", ["_density", 1]];

private _direction = eyeDirection _unit;
private _isFirstPerson = _unit == ACE_player && {cameraView == "INTERNAL"};

if (_isFirstPerson) then {
    _density = _density * GVAR(breathEffectFirstPerson);
};

if (_density == 0) exitWith {};

// Exhausted units exhale more air with more speed
private _alpha = 0.09 * _intensity * _density * (1 + 0.3 * _exertion);
private _size = 1 + 0.6 * _exertion;
private _speed = 0.25 + 0.25 * _exertion;

// Breath takes longer to disappear in colder air
private _lifeTime = 0.7 + 0.6 * _intensity;

// Start further away in first person, so that the view isn't obstructed
private _offset = [0.06, 0.25] select _isFirstPerson;
private _position = ASLToAGL (eyePos _unit vectorAdd (_direction vectorMultiply _offset) vectorAdd [0, 0, -0.08]);
private _velocity = velocity _unit vectorMultiply 0.8; // Moving units slowly overtake their breath

// Several particles with different speeds form an elongated cloud that starts at the mouth
// Breath is warmer than the surrounding air, so it's slightly lighter (a weight of 1.275 floats) and rises
{
    drop [
        ["\A3\data_f\ParticleEffects\Universal\Universal", 16, 12, 13, 0], "", "Billboard", 1, _lifeTime + random 0.5,
        _position, _velocity vectorAdd (_direction vectorMultiply (_speed * _x)),
        random 1, 1.24, 1, 0.2, [0.03, 0.15 * _size, 0.3 * _size],
        [[1, 1, 1, _alpha], [1, 1, 1, _alpha * 0.5], [1, 1, 1, 0]],
        [1000], 0.2, 0.04, "", "", ""
    ];
} forEach [0.2, 0.6, 1];
