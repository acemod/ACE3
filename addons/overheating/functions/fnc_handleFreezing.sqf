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

// Snow is rain to the engine. Vehicles and roofs keep the weapon dry
if (rain == 0 || {!isNull objectParent _unit} || {insideBuilding _unit >= 0.5}) exitWith {};

if (_weapon in (_unit getVariable [QGVAR(jammedWeapons), []])) exitWith {};

if (random 1 < GVAR(freezeJamChance)) then {
    TRACE_2("weapon froze",_unit,_weapon);
    // No sound, the jam is noticed when trying to fire
    [_unit, _weapon, "Fire", false] call FUNC(jamWeapon);
};
