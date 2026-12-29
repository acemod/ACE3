#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Jams a weapon by chance when it cools down below the freezing point while it is exposed to rain or snow.
 * Rain and snow stay liquid on a warm weapon and freeze once the weapon has cooled down.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Weapon <STRING>
 * 2: Temperature before cooling <NUMBER>
 * 3: Temperature after cooling <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, currentWeapon player, 5, -2] call ace_overheating_fnc_handleFreezing
 *
 * Public: No
 */

params ["_unit", "_weapon", "_oldTemperature", "_temperature"];

if (GVAR(freezeJamChance) == 0 || {GVAR(jamChanceCoef) == 0}) exitWith {};

// Only when the weapon cooled down below the freezing point just now
if (_oldTemperature <= 0 || {_temperature > 0}) exitWith {};

// Snow is rain to the engine
if (rain == 0) exitWith {};

// Anything above the unit keeps the weapon dry, e.g. a roof or a closed vehicle
private _position = eyePos _unit;
if (lineIntersectsSurfaces [_position, _position vectorAdd [0, 0, 50], _unit, objNull, true, 1, "GEOM", "FIRE"] isNotEqualTo []) exitWith {};

if (_weapon in (_unit getVariable [QGVAR(jammedWeapons), []])) exitWith {};

if (random 1 < GVAR(freezeJamChance)) then {
    TRACE_2("weapon froze",_unit,_weapon);
    // No sound, the jam and its reason are noticed when trying to fire
    [_unit, _weapon, "Fire", true] call FUNC(jamWeapon);
};
