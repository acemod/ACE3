#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds the area of a module, or removes it when the synchronized triggers are not active anymore.
 * With synchronized objects the area is around them until they are destroyed.
 *
 * Arguments:
 * 0: Module <OBJECT>
 * 1: Synchronized units <ARRAY>
 * 2: Activated <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [LOGIC, [], true] call ace_phone_fnc_moduleReception
 *
 * Public: No
 */

params ["_logic", "", "_activated"];
TRACE_2("params",_logic,_activated);

if (!isServer) exitWith {};

// Also prevents a second area if several triggers are activated
{
    [_x] call FUNC(removeReceptionArea);
} forEach (_logic getVariable [QGVAR(areaIDs), []]);

private _ids = [];

if (_activated) then {
    (_logic getVariable ["objectArea", [0, 0, 0, false, -1]]) params ["_a", "_b", "_angle", "_isRectangle", ["_c", -1]];

    private _reception = _logic getVariable ["reception", 0];
    private _blocksExplosives = _logic getVariable ["blocksExplosives", false];
    private _objects = _logic call FUNC(getSyncedObjects);

    if (_objects isEqualTo []) then {
        _ids pushBack ([[getPos _logic, _a, _b, _angle, _isRectangle, _c], _reception, _blocksExplosives] call FUNC(addReceptionArea));
    } else {
        // The ones that are already destroyed don't have an effect
        {
            _ids pushBack ([[_x, _a, _b, _angle, _isRectangle, _c], _reception, _blocksExplosives, _x] call FUNC(addReceptionArea));
        } forEach (_objects select {alive _x});
    };
};

_logic setVariable [QGVAR(areaIDs), _ids];
