#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Repeats the ringtone or vibration of a phone until the call ends.
 * Sounds can only be stopped locally, so every client that should hear the phone has to call this function.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: Unit that carries the phone <OBJECT>
 * 2: Sound file <STRING>
 * 3: Volume of the sound file <NUMBER>
 * 4: Volume of the phone <NUMBER>
 * 5: ID of the ringing <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1", player, "z\ace\addons\phone\data\sounds\ring_beep.wss", 1, 3, 1] call ace_phone_fnc_startRinging
 *
 * Public: No
 */

params ["_device", "_unit", "_file", "_fileVolume", "_volume", "_ringID"];

// Hung up before this client got to know about the call
if (_ringID <= (GVAR(ringingStopped) getOrDefault [_device, -1])) exitWith {};

private _vehicle = objectParent _unit;

private _sound = switch (true) do {
    case (_volume == VOLUME_VIBRATE): {
        [_unit, true] call FUNC(playVibration)
    };
    // Can be heard up to 10 m on the lowest and 90 m on the highest volume
    case (isNull _vehicle): {
        playSound3D [_file, _unit, false, eyePos _unit, _fileVolume * _volume * 0.6, 1, 20 * _volume - 10, 0, true, true]
    };
    // 3D sounds stay where they are created, a moving vehicle would leave them behind
    case (_vehicle == objectParent ACE_player): {
        playSoundUI [_file, _fileVolume * _volume / VOLUME_MAX, 1, false, 0, true]
    };
    default {-1};
};

if (_sound == -1) exitWith {};

(GVAR(ringing) getOrDefault [_device, [], true]) pushBack _sound;

// In case this client doesn't get to know about the end of the call
[{
    params ["_device", "_sound"];

    private _sounds = GVAR(ringing) getOrDefault [_device, []];

    if (_sound in _sounds) then {
        stopSound _sound;
        _sounds deleteAt (_sounds find _sound);
    };
}, [_device, _sound], RING_DURATION + 2] call CBA_fnc_waitAndExecute;
