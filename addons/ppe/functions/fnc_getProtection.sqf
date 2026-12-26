#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the current protection level of a unit for a zone.
 * The best worn item counts, limits (see ace_ppe_fnc_setLimit) can lower the result.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Zone ("eyes", "airways", "head" or "body") <STRING>
 *
 * Return Value:
 * Protection level (0: None, 1: Covered, 2: Dust and smoke, 3: Gas-tight) <NUMBER>
 *
 * Example:
 * [player, "airways"] call ace_ppe_fnc_getProtection
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_zone", "", [""]]];

_zone = toLowerANSI _zone;

private _protection = LEVEL_NONE;

{
    if (_x != "") then {
        _protection = _protection max ((_x call FUNC(getItemLevels)) getOrDefault [_zone, LEVEL_NONE]);
    };
} forEach [goggles _unit, headgear _unit, hmd _unit, uniform _unit, vest _unit];

{
    _x params ["_limitZone"];

    if (_limitZone == _zone) then {
        _protection = _protection min _y;
    };
} forEach (_unit getVariable [QGVAR(limits), createHashMap]);

_protection
