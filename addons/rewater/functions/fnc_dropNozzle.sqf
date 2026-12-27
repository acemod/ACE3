#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Detaches the nozzle, drops it and removes player variables.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Nozzle <OBJECT>
 * 2: Position ASL to drop from <ARRAY> (default: nozzle's current position)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_dropNozzle
 *
 * Public: No
 */

params ["_unit", "_nozzle"];
TRACE_1("dropNozzle",_this);

// Stop pumping, as nozzle could have been taken by several units at once
if (_nozzle getVariable [QGVAR(isConnected), false]) then {
    [objNull, _nozzle, false] call FUNC(disconnect);
};

detach _nozzle;

// Remove claim on nozzle
[objNull, _nozzle] call EFUNC(common,claim);

if (!isNull _unit) then {
    _unit setVariable [QGVAR(isCarryingNozzle), nil, true];
    _unit setVariable [QGVAR(nozzle), nil, true];
};

_nozzle setVelocity [0, 0, 0];

private _nozzlePosition = getPosASL _nozzle;
private _startPosition = param [2, _nozzlePosition];
private _source = _nozzle getVariable [QGVAR(source), objNull];
private _hoseLength = if (isNull _source) then {
    GVAR(hoseLength)
} else {
    _source getVariable [QGVAR(hoseLength), GVAR(hoseLength)]
};
private _posA = _startPosition vectorAdd [0, 0, 0.05];
private _posB = _startPosition vectorAdd [0, 0, -_hoseLength];
private _intersections = lineIntersectsSurfaces [_posA, _posB, _unit, _nozzle, true, 3, "ROADWAY", "GEOM"];
private _index = _intersections findIf {
    _x params ["", "", "_object"];

    !(_object isKindOf QEGVAR(refuel,fuelHoseSegment)) && {!(_object isKindOf "CAManBase")}
};

private _groundPosition = if (_index != -1) then {
    ((_intersections select _index) select 0) vectorAdd [0, 0, 0.005]
} else {
    WARNING_1("no ground intersections for nozzle drop @ %1",_nozzlePosition);

    if (!isNull _unit) then {
        getPosASL _unit // place at unit's feet
    } else {
        [_nozzlePosition select 0, _nozzlePosition select 1, (getTerrainHeightASL _nozzlePosition) + 0.005]
    };
};

_nozzle setPosASL _groundPosition;
TRACE_1("finalPos",getPosATL _nozzle);
