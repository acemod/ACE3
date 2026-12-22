#include "..\script_component.hpp"
/*
 * Author: Glowbal, BaerMitUmlaut
 * Handle set volume calls. Will use the lowest available volume setting.
 *
 * Arguments:
 * 0: ID <STRING>
 * 1: Settings <NUMBER>
 * 2: Add (true) or remove (false) <BOOL> (default: true)
 * 3: Volume fade duration <NUMBER> (default: 0)
 * 4: Settings for ACRE/TFAR <NUMBER> (default: same as Settings)
 *
 * Return Value:
 * None
 *
 * Example:
 * ["earwax", 0.5, true] call ace_common_fnc_setHearingCapability
 *
 * Public: Yes
 */

params ["_id", "_setting", ["_add", true], ["_fadeDuration", 0]];
private _voiceSetting = param [4, _setting];

_id = toLowerANSI _id;

// Save setting
if (_add) then {
    GVAR(setHearingCapabilityMap) set [_id, _setting];
    GVAR(setHearingCapabilityVoiceMap) set [_id, _voiceSetting];
} else {
    GVAR(setHearingCapabilityMap) deleteAt _id;
    GVAR(setHearingCapabilityVoiceMap) deleteAt _id;
};

private _volumes = values GVAR(setHearingCapabilityMap);

// If no deafening volumes are left, put it back to default
private _lowestVolume = if (_volumes isEqualTo []) then {
    1
} else {
    selectMin _volumes
};

// In-game sounds
_fadeDuration fadeSound _lowestVolume;
_fadeDuration fadeRadio _lowestVolume;
if (GVAR(allowFadeMusic)) then {
    _fadeDuration fadeMusic _lowestVolume;
};

// Set radio mod variables
private _voiceVolumes = values GVAR(setHearingCapabilityVoiceMap);
private _lowestVoiceVolume = if (_voiceVolumes isEqualTo []) then {
    1
} else {
    selectMin _voiceVolumes
};

ACE_player setVariable ["tf_globalVolume", _lowestVoiceVolume];
if (!isNil "acre_api_fnc_setGlobalVolume") then { [_lowestVoiceVolume^0.33] call acre_api_fnc_setGlobalVolume; };
