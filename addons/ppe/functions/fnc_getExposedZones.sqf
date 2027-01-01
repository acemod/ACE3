#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns all zones of a unit that are protected less than the given level.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Required protection level <NUMBER> (default: 3)
 *
 * Return Value:
 * Exposed zones, empty if the unit is sufficiently protected <ARRAY of STRINGs>
 *
 * Example:
 * [player, 3] call ace_ppe_fnc_getExposedZones
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_level", LEVEL_SEALED, [0]]];

ZONES select {([_unit, _x] call FUNC(getProtection)) < _level}
