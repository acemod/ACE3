#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Parses the custom items setting. Invalid entries are skipped and logged.
 *
 * Arguments:
 * Array of items and their levels in string form <STRING>
 *
 * Return Value:
 * Levels in zone order, lower case class names as keys <HASHMAP>
 *
 * Example:
 * "[['G_Combat', 2, -1, -1, -1]]" call ace_ppe_fnc_parseCustomItems
 *
 * Public: No
 */

private _customLevels = createHashMap;

if (trim _this == "") exitWith {_customLevels};

{
    if (_x isEqualType [] && {_x isEqualTypeParams ["", 0, 0, 0, 0]}) then {
        _customLevels set [toLowerANSI (_x select 0), _x select [1, count ZONES]];
    } else {
        WARNING_1("Invalid entry in custom items setting [%1]",_x);
    };
} forEach parseSimpleArray _this;

_customLevels
