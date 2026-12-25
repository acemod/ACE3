#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Puts the screen of a timer in its place on an explosive, if the explosive was moved or turned.
 * Objects attached to an explosive don't turn with it. Therefore the screen is attached to what the explosive is attached to.
 *
 * Arguments:
 * 0: Screen <OBJECT>
 * 1: Explosive <OBJECT>
 * 2: Place on the explosive <ARRAY>
 * - 0: Position <ARRAY>
 * - 1: Vector dir <ARRAY>
 * - 2: Vector up <ARRAY>
 * - 3: Scale <NUMBER>
 * 3: Current placement, as returned last ([] if there is none) <ARRAY>
 *
 * Return Value:
 * Current placement <ARRAY>
 *
 * Example:
 * [_object, _explosive, [[0, 0, 0.1], [0, 1, 0], [0, 0, 1], 1], []] call ace_explosives_fnc_placeTimerScreen
 *
 * Public: No
 */

params ["_object", "_explosive", "_offset", "_placement"];
_offset params ["_position", "_vectorDir", "_vectorUp", "_scale"];
_placement params [["_lastParent", objNull], "_lastPosition", "_lastVectorDir", "_lastVectorUp"];

private _parent = attachedTo _explosive;
private _isPlaced = _placement isNotEqualTo [] && {_parent isEqualTo _lastParent};

// Already follows a moving vehicle, positions relative to it aren't exact while it moves
if (_isPlaced && {!isNull _parent} && {vectorMagnitude velocity _parent > 0.1}) exitWith {_placement};

_position = _explosive modelToWorldWorld _position;
_vectorDir = _explosive vectorModelToWorld _vectorDir;
_vectorUp = _explosive vectorModelToWorld _vectorUp;

if (!isNull _parent) then {
    _position = _parent worldToModel ASLToAGL _position;
    _vectorDir = _parent vectorWorldToModel _vectorDir;
    _vectorUp = _parent vectorWorldToModel _vectorUp;
};

if (
    _isPlaced &&
    {_position vectorDistance _lastPosition < 0.003} &&
    {_vectorDir vectorDistance _lastVectorDir < 0.01} &&
    {_vectorUp vectorDistance _lastVectorUp < 0.01}
) exitWith {_placement};

if (isNull _parent) then {
    detach _object;
    _object setPosWorld _position;
} else {
    _object attachTo [_parent, _position];
};

_object setVectorDirAndUp [_vectorDir, _vectorUp];
_object setObjectScale _scale; // Has to be set last, changing the direction resets it

[_parent, _position, _vectorDir, _vectorUp] // return
