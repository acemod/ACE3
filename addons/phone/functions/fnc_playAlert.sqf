#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Plays the ringtone or the short tone for messages and missed calls, or lets the phone vibrate instead.
 * The tones can be heard by everybody nearby, vibrating only by the player.
 *
 * Arguments:
 * 0: Ringtone instead of the short tone <BOOL>
 * 1: Only play once for the player, with the selected entry of the ringtones or volumes <BOOL>
 * 2: Class name of the phone, only needed for ringing <STRING> (default: "")
 * 3: ID of the ringing, only needed for ringing <NUMBER> (default: 0)
 * 4: Sound file instead of the ringtone <STRING> (default: "")
 *
 * Return Value:
 * None
 *
 * Example:
 * [true, false, "ACE_Phone_1", 1] call ace_phone_fnc_playAlert
 *
 * Public: No
 */

params ["_isRingtone", "_preview", ["_device", ""], ["_ringID", 0], ["_sound", ""]];

private _isRinging = _isRingtone && !_preview;

(if (_preview) then {call FUNC(getSelectedAlert)} else {GVAR(alertSettings)}) params ["_ringtone", "_volume"];

// Ringtones can also be selected while the phone is silent
if (_preview && {_isRingtone}) then {
    _volume = _volume max 1;
};

if (_volume == VOLUME_SILENT) exitWith {};

if (_volume == VOLUME_VIBRATE) exitWith {
    if (_isRinging) exitWith {
        [QGVAR(startRinging), [_device, ACE_player, QPATHTO_R(data\sounds\vibrate.wss), 1, _volume, _ringID]] call CBA_fnc_globalEvent;
    };

    private _soundID = playSoundUI [QPATHTOF(data\sounds\vibrate.wss), 1];

    if (_preview) exitWith {
        GVAR(sound) = _soundID;
    };

    [QGVAR(vibrate), [ACE_player]] call CBA_fnc_globalEvent;
};

private _file = QPATHTO_R(data\sounds\message.wss);
private _fileVolume = 1;

if (_sound != "") then {
    _file = _sound;
};

if (_isRingtone && {_sound == ""}) then {
    private _config = configFile >> "ACE_Phone_Ringtones" >> _ringtone;
    _file = getText (_config >> "sound");
    _fileVolume = [_config >> "volume", "NUMBER", 1] call CBA_fnc_getConfigEntry;
};

if (_isRinging) exitWith {
    [QGVAR(startRinging), [_device, ACE_player, _file, _fileVolume, _volume, _ringID]] call CBA_fnc_globalEvent;
};

private _soundUI = [_file, _fileVolume * _volume / VOLUME_MAX];

if (_preview) exitWith {
    GVAR(sound) = playSoundUI _soundUI;
};

// 3D sounds stay where they are created, a moving vehicle would leave them behind
if (!isNull objectParent ACE_player) exitWith {
    [QGVAR(playSound), _soundUI, (crew objectParent ACE_player) select {_x call EFUNC(common,isPlayer)}] call CBA_fnc_targetEvent;
};

// Can be heard up to 10 m on the lowest and 90 m on the highest volume
playSound3D [_file, ACE_player, false, eyePos ACE_player, _fileVolume * _volume * 0.6, 1, 20 * _volume - 10];
