#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Plays the vibration of a phone, which can only be heard by the owner and right next to them.
 *
 * Arguments:
 * 0: Unit with the phone <OBJECT>
 * 1: Repeat it <BOOL> (default: false)
 *
 * Return Value:
 * Sound ID, -1 if it can't be heard <NUMBER>
 *
 * Example:
 * [player] call ace_phone_fnc_playVibration
 *
 * Public: No
 */

params ["_unit", ["_isLooped", false]];

if (_unit == ACE_player) exitWith {
    playSoundUI [QPATHTOF(data\sounds\vibrate.wss), 1, 1, false, 0, _isLooped] // return
};

private _vehicle = objectParent _unit;

if (_vehicle isNotEqualTo objectParent ACE_player || {_unit distance ACE_player > VIBRATE_RANGE}) exitWith {-1};

// 3D sounds stay where they are created, a moving vehicle would leave them behind
if (!isNull _vehicle) exitWith {
    playSoundUI [QPATHTOF(data\sounds\vibrate.wss), 0.3, 1, false, 0, _isLooped] // return
};

playSound3D [QPATHTO_R(data\sounds\vibrate.wss), _unit, false, eyePos _unit, 1, 1, VIBRATE_RANGE, 0, true, _isLooped] // return
