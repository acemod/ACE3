// by esteldunedain
#include "script_component.hpp"

if (!hasInterface) exitWith {};

["unit", {
    (weaponState ACE_player) params ["_currentWeapon", "_currentMuzzle"];

    private _weaponSafe = [ACE_player, _currentWeapon, _currentMuzzle] call FUNC(getWeaponSafety);

    // Player HUD
    !_weaponSafe call FUNC(setSafeModeVisual);
}] call CBA_fnc_addPlayerEventHandler;

// Variables are transferred from corpse to new body and EH above triggers on respawn, which desyncs safeties
// Therefore, clear variables and remove mouse button input blocking upon respawn
[QUOTE(ADDON), "Respawn", {
    params ["_unit"];

    _unit setVariable [QGVAR(safedWeapons), nil];

    private _ehID = _unit getVariable QGVAR(actionID);

    if (isNil "_ehID") exitWith {};

    [_unit, "DefaultAction", _ehID] call EFUNC(common,removeActionEventHandler);

    _unit setVariable [QGVAR(actionID), nil];
}] call CBA_fnc_addBISPlayerEventHandler;
