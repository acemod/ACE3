#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Creates a single visible breath in front of a unit's mouth. Effect is local.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Intensity, 0 to 1 <NUMBER>
 * 2: Exertion, 0 to 1 <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 1, 0] call ace_weather_fnc_createBreath
 *
 * Public: No
 */

params ["_unit", "_intensity", "_exertion"];

private _direction = eyeDirection _unit;
private _isFirstPerson = _unit == ACE_player && {cameraView == "INTERNAL"};

// Start further away and more transparent in first person, so that the view isn't obstructed
private _offset = [0.06, 0.25] select _isFirstPerson;
private _alpha = ([0.09, 0.015] select _isFirstPerson) * _intensity;

private _position = ASLToAGL (eyePos _unit vectorAdd (_direction vectorMultiply _offset) vectorAdd [0, 0, -0.08]);
private _velocity = velocity _unit vectorMultiply 0.8; // Moving units slowly overtake their breath
private _speed = 0.25 + 0.25 * _exertion;

// Several particles with different speeds form an elongated cloud that starts at the mouth
// Breath is warmer than the surrounding air, so it's slightly lighter (a weight of 1.275 floats) and rises
{
    drop [
        ["\A3\data_f\ParticleEffects\Universal\Universal", 16, 12, 13, 0], "", "Billboard", 1, 0.8 + random 0.5,
        _position, _velocity vectorAdd (_direction vectorMultiply (_speed * _x)),
        random 1, 1.24, 1, 0.2, [0.03, 0.15, 0.3],
        [[1, 1, 1, _alpha], [1, 1, 1, _alpha * 0.5], [1, 1, 1, 0]],
        [1000], 0.2, 0.04, "", "", ""
    ];
} forEach [0.2, 0.6, 1];
