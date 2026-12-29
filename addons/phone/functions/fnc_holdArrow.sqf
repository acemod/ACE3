#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Changes the volume while up or down is held on the start screen.
 *
 * Arguments:
 * 0: Key <STRING>
 * 1: Hold ID <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["up", 1] call ace_phone_fnc_holdArrow
 *
 * Public: No
 */

params ["_key", "_holdID"];

if (GVAR(holdID) != _holdID || {GVAR(state) != STATE_IDLE}) exitWith {};

// Releasing the key no longer opens the list
GVAR(heldArrow) = "";

GVAR(alertSettings) params ["_ringtone", "_volume"];
private _newVolume = VOLUME_SILENT max (_volume + ([-1, 1] select (_key == "up"))) min VOLUME_MAX;

if (_newVolume == _volume) exitWith {};

GVAR(alertSettings) = [_ringtone, _newVolume];
profileNamespace setVariable [QGVAR(alertSettings), GVAR(alertSettings)];

stopSound GVAR(sound);
[false, true] call FUNC(playAlert);
call FUNC(updateDisplay);

[LINKFUNC(holdArrow), _this, HOLD_TIME] call CBA_fnc_waitAndExecute;
