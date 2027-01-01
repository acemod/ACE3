#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Plays a sound of the wristwatch.
 * Its wearer hears it without a direction, players nearby hear it coming from in front of the wearer.
 *
 * Arguments:
 * 0: Sound file <STRING>
 * 1: Distance at which other players can hear it <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["z\ace\addons\wristwatch\sounds\beep.ogg", 15] call ace_wristwatch_fnc_playSound
 *
 * Public: No
 */

params ["_sound", "_distance"];

playSoundUI [_sound, 1, 1, true];

// Setting is checked for each sound, so that it can be changed while the watch rings
if (!GVAR(audibleToOthers)) exitWith {};

private _targets = (allPlayers - [ACE_player, player]) select {_x distance ACE_player <= _distance};

if (_targets isEqualTo []) exitWith {};

[QGVAR(playSound), [ACE_player, _sound, _distance], _targets] call CBA_fnc_targetEvent;
