#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns a random ringtone for an explosive that is triggered by a cellphone.
 * Uses the ringtones of the mobile phone (ace_phone), unless the explosive has its own ones.
 *
 * Arguments:
 * 0: Config of the explosive <CONFIG>
 *
 * Return Value:
 * 0: Sound file <STRING>
 * 1: Duration in seconds <NUMBER>
 * 2: Volume <NUMBER>
 * 3: Pitch <NUMBER>
 * 4: Maximum distance <NUMBER>
 * 5: Pause before the next ring in seconds <NUMBER>
 *
 * Example:
 * [configFile >> "CfgAmmo" >> "IEDUrbanBig_Remote_Ammo"] call ace_explosives_fnc_getRingtone
 *
 * Public: No
 */

params ["_config"];

private _ringtones = getArray (_config >> QGVAR(ringtones));

if (_ringtones isNotEqualTo []) exitWith {
    (selectRandom _ringtones) params ["_file", "_duration", ["_volume", 3.15], ["_pitch", 1], ["_distance", 75]];

    [_file, _duration, _volume, _pitch, _distance, RING_PAUSE] // return
};

_ringtones = "true" configClasses (configFile >> "ACE_Phone_Ringtones");

if (_ringtones isEqualTo []) exitWith {
    [QPATHTO_R(Data\Audio\Cellphone_Ring.wss), 0.75, 3.15, 1, 75, RING_PAUSE] // return
};

private _ringtone = selectRandom _ringtones;

[
    getText (_ringtone >> "sound"),
    [_ringtone >> "duration", "NUMBER", 3] call CBA_fnc_getConfigEntry,
    // About as loud as the ringtone of ACE Explosives, 5 is the maximum
    (7.5 * ([_ringtone >> "volume", "NUMBER", 1] call CBA_fnc_getConfigEntry)) min 5,
    1,
    75,
    0
] // return
