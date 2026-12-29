#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Creates a cloud of visible breath in front of the mouth or nose of a unit. Only has a local effect.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Intensity, from 0 (barely visible) to 1 (very cold) <NUMBER>
 * 2: Exertion, from 0 (resting) to 1 (exhausted) <NUMBER>
 * 3: Unit is speaking <BOOL> (default: false)
 * 4: Unit is breathing through its nose <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 1, 0, false, false] call ace_weather_fnc_createBreath
 *
 * Public: No
 */

params ["_unit", "_intensity", "_exertion", ["_isSpeaking", false], ["_isNose", false]];

private _isFirstPerson = _unit == ACE_player && {cameraView in ["INTERNAL", "GUNNER"]};

private _density = [1, GVAR(breathEffectFirstPerson)] select _isFirstPerson;

if (_density == 0) exitWith {};

// Exhausted units exhale more air with more speed
private _alpha = 0.09 * _intensity * _density * (1 + 0.3 * _exertion);
private _size = 1 + 0.6 * _exertion;
private _speed = 0.25 + 0.25 * _exertion;

// Several particles with different speeds form an elongated cloud that starts at the mouth
private _speeds = [0.2 * _speed, 0.6 * _speed, _speed];

// Breath is warmer than the surrounding air, so it's slightly lighter (a weight of 1.275 floats) and rises
private _weight = 1.24;

// Breath takes longer to disappear in colder air
private _lifeTime = 0.7 + 0.6 * _intensity;

// Air isn't pushed out while speaking. Single faint particles in quick succession form a haze that lingers in front of the mouth
if (_isSpeaking) then {
    _alpha = _alpha * 0.45;
    _speeds = [_speed * (0.3 + random 0.3)];
    _weight = 1.268;
    _lifeTime = _lifeTime * 1.8;
};

private _fnc_drop = {
    params ["_position", "_direction", "_velocity", "_alpha", "_size", "_speeds", "_weight", "_lifeTime"];

    {
        drop [
            ["\A3\data_f\ParticleEffects\Universal\Universal", 16, 12, 13, 0], "", "Billboard", 1, _lifeTime + random 0.5,
            _position, _velocity vectorAdd (_direction vectorMultiply _x),
            random 1, _weight, 1, 0.2, [0.03, 0.15 * _size, 0.3 * _size],
            [[1, 1, 1, _alpha], [1, 1, 1, _alpha * 0.5], [1, 1, 1, 0]],
            [1000], 0.2, 0.04, "", "", ""
        ];
    } forEach _speeds;
};

private _velocity = velocity _unit vectorMultiply 0.8; // Moving units slowly overtake their breath
private _cloud = [_velocity, _alpha, _size, _speeds, _weight, _lifeTime];

if (_isFirstPerson) exitWith {
    // Follow the view, as the eye direction doesn't match it when looking far up or down
    // Start further away, so that the view isn't obstructed
    private _direction = (AGLToASL positionCameraToWorld [0, 0, 1]) vectorDiff (AGLToASL positionCameraToWorld [0, 0, 0]);

    ([positionCameraToWorld [0, -0.08, 0.25], _direction] + _cloud) call _fnc_drop;
};

// Only attached objects follow the head in idle animations, commands for selections don't
private _helper = "Land_HelipadEmpty_F" createVehicleLocal [0, 0, 0];
_helper attachTo [_unit, [0, 0, 0], "head", true];

// The object is moved to the head in the next frame
[{
    params ["_helper", "_isNose", "_cloud", "_fnc_drop"];

    if (isNull _helper) exitWith {}; // Deleted by something else, e.g. a mission script

    // Offsets from the head to slightly below the mouth or nose, as the clouds rise. Air from the nose flows downwards
    private _position = _helper modelToWorldVisual ([[-0.05, 0.03, 0.03], [-0.05, 0.03, 0.06]] select _isNose);
    private _direction = _helper vectorModelToWorldVisual ([[0, 1, 0], [0, 0.78, -0.62]] select _isNose);
    deleteVehicle _helper;

    ([_position, _direction] + _cloud) call _fnc_drop;
}, [_helper, _isNose, _cloud, _fnc_drop]] call CBA_fnc_execNextFrame;
