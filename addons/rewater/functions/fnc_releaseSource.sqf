#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Removes the hose and makes the water source usable again.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 * 1: Hose <OBJECT>
 * 2: Helper Object <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_source, _rope, _helper] call ace_rewater_fnc_releaseSource
 *
 * Public: No
 */

params ["_source", "_rope", "_helper"];
TRACE_3("releaseSource",_source,_rope,_helper);

if (!isNull _source) then {
    _source setVariable [QGVAR(isConnected), false, true];
    _source setVariable [QGVAR(ownedNozzle), nil, true];

    // Restore ability to drag and carry this object
    _source setVariable [QEGVAR(dragging,canCarry), _source getVariable [QGVAR(canCarryLast), false], true];
    _source setVariable [QEGVAR(dragging,canDrag), _source getVariable [QGVAR(canDragLast), false], true];

    [_source, "blockEngine", QUOTE(ADDON), false] call EFUNC(common,statusEffect_set);
};

if (!isNull _rope) then {
    ropeDestroy _rope;
};

deleteVehicle _helper;
