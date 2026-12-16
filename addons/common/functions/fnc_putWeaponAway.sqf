#include "..\script_component.hpp"
/*
 * Author: commy2, CommodoreChet
 * The unit will put its current weapon away.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player] call ace_common_fnc_putWeaponAway
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]]];

private _index = 0;

{
    _index = _index max ((_x select 0) + 1);
} forEach (_unit weaponsInfo ["", false]);

_unit action ["SwitchWeapon", _unit, _unit, _index];
