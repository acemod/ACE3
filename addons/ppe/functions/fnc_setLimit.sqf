#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Limits the protection level of a unit for a zone, e.g. because of a depleted filter or a disconnected hose.
 * Limits only lower the protection. If there are multiple limits for a zone, the lowest one counts.
 * Can be called on any machine, the effect is global. Limits are removed on respawn.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Zone ("eyes", "airways", "head" or "body") <STRING>
 * 2: Unique ID of the limit <STRING>
 * 3: Highest possible protection level, 3 removes the limit <NUMBER> (default: 3)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "airways", "my_mod_filter", 0] call ace_ppe_fnc_setLimit
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_zone", "", [""]], ["_id", "", [""]], ["_level", LEVEL_SEALED, [0]]];
TRACE_4("setLimit",_unit,_zone,_id,_level);

if (isNull _unit) exitWith {};

_zone = toLowerANSI _zone;

if !(_zone in ZONES) exitWith {
    ERROR_1("Unknown zone [%1]",_zone);
};

if (_id == "") exitWith {
    ERROR("Limit needs an ID");
};

// Only the owner changes limits, so that simultaneous changes from different machines don't overwrite each other
if (!local _unit) exitWith {
    [QGVAR(setLimit), [_unit, _zone, _id, _level], _unit] call CBA_fnc_targetEvent;
};

_level = LEVEL_NONE max round _level min LEVEL_SEALED;

private _limits = _unit getVariable [QGVAR(limits), createHashMap];
private _key = [_zone, _id];

// Don't broadcast if nothing changes
if (_limits getOrDefault [_key, LEVEL_SEALED] == _level) exitWith {};

if (_level == LEVEL_SEALED) then {
    _limits deleteAt _key;
} else {
    _limits set [_key, _level];
};

_unit setVariable [QGVAR(limits), _limits, true];

if (_unit isEqualTo GVAR(player)) then {
    [_unit] call FUNC(updatePlayerProtection);
};
