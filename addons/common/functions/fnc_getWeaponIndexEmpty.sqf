#include "..\script_component.hpp"
/*
 * Author: CommodoreChet
 * Returns a weapon index past all of the unit's weapons, muzzles and fire modes.
 * 
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Weapon index <NUMBER>
 *
 * Example:
 * [player] call ace_common_fnc_getWeaponIndexEmpty
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]]];

private _index = 0;

{
    _index = _index max ((_x select 0) + 1);
} forEach (_unit weaponsInfo ["", false]);

_index
