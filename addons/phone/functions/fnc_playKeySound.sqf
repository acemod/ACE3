#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Plays the sound of a key, depending on the volume of the phone. Only the player can hear it.
 *
 * Arguments:
 * 0: Key <STRING> (default: "")
 *
 * Return Value:
 * None
 *
 * Example:
 * ["5"] call ace_phone_fnc_playKeySound
 *
 * Public: No
 */

params [["_key", ""]];

private _volume = (call FUNC(getSelectedAlert)) select 1;

if (_volume == VOLUME_SILENT) exitWith {};

private _isCharacter = count _key == 1;

if (_volume == VOLUME_VIBRATE) exitWith {
    // Typing would be a constant buzz
    if (!_isCharacter) then {
        playSoundUI [QPATHTOF(data\sounds\key_vibrate.wss), 1];
    };
};

private _name = switch (true) do {
    case (!_isCharacter): {"function"};
    case (_key == "*"): {"star"};
    case (_key == "#"): {"hash"};
    default {_key};
};

playSoundUI [format [QPATHTOF(data\sounds\key_%1.wss), _name], _volume * KEY_VOLUME];
