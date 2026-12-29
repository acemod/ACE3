#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Replaces a phone in the inventory of a unit with another one.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the old phone <STRING>
 * 2: Class name of the new phone <STRING>
 *
 * Return Value:
 * Phone was replaced <BOOL>
 *
 * Example:
 * [player, "ACE_Phone", "ACE_Phone_1"] call ace_phone_fnc_swapPhone
 *
 * Public: No
 */

params ["_unit", "_old", "_new"];

private _index = [uniformItems _unit, vestItems _unit, backpackItems _unit] findIf {_old in _x};

if (_index == -1) exitWith {false};

private _container = [uniformContainer _unit, vestContainer _unit, backpackContainer _unit] select _index;

// Unlike addItemToUniform etc., this also works if the container is overfilled
_container addItemCargoGlobal [_old, -1];
_container addItemCargoGlobal [_new, 1];

true // return
