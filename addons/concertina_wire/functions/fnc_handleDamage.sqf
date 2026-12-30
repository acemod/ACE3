#include "..\script_component.hpp"
/*
 * Author: johnb43
 * Makes barbed/razor wires immune to explosive damage.
 * Should be called from HandleDamage EH.
 *
 * Arguments:
 * 0: Ammo box <OBJECT>
 * 1: Selection <STRING>
 * 2: New level of damage <NUMBER>
 * 3: Source of damage <OBJECT>
 * 4: Projectile that caused damage <STRING>
 * 5: Hit index <NUMBER>
 * 6: Person who caused damage <OBJECT>
 * 7: Hit point (not used) <STRING>
 * 8: Direct hit (not used) <BOOL>
 * 9: Context <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * _this call ace_concertina_wire_fnc_handleDamage
 *
 * Public: No
 */

#define EXPLOSIVE_DAMAGE_THRESHOLD 0.1 // 40 mm grenades aren't able to produce this much damage, so the wires can't be destroyed by those

params ["_wire", "_selection", "_damage", "_source", "_ammo", "_hitIndex", "_instigator", "", "", "_context"];

if (!local _wire) exitWith {};

// If it's already dead, ignore
if (!alive _wire) exitWith {
    //IGNORE_PRIVATE_WARNING ["_thisEventHandler"];
    _wire removeEventHandler ["HandleDamage", _thisEventHandler];
};

private _currentDamage = if (_selection != "") then {
    _wire getHitIndex _hitIndex
} else {
    damage _wire
};

private _damageDiff = _damage - _currentDamage;

// Killing units via End key is an edge case (#10375)
// This didn't matter pre-Arma 3 2.18 but now this goes through the event handler
// TODO: Structural fire damage >= 1 in a single damage event could still be caught here and we don't want that, but we haven't found a better way to catch this, fire damage should be small most of the time anyway
if (_context == 0 && {(abs (_damageDiff - 1)) < 0.001 && _ammo == "" && isNull _source && isNull _instigator}) exitWith {_damage};

[_damage, _currentDamage] select (_damageDiff < EXPLOSIVE_DAMAGE_THRESHOLD && {getNumber (_ammo call CBA_fnc_getObjectConfig >> "explosive") >= 0.5})
