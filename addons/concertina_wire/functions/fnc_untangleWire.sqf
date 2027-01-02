#include "..\script_component.hpp"
/*
 * Author: johnb43
 * Untangles the wire from a vehicle's drive train.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, player] call ace_concertina_wire_fnc_untangleWire
 *
 * Public: No
 */

#define WIRE_CUTTER 0.5
#define ENGINEER_SKILL 0.5

params ["_vehicle", "_unit"];

private _cutTime = GVAR(wireUntangleDuration);

if ("ace_logistics_wirecutter" call EFUNC(common,isModLoaded) && {_unit call EFUNC(logistics_wirecutter,hasWirecutter)}) then {
    _cutTime = _cutTime * WIRE_CUTTER;
};

if (_unit call EFUNC(common,isEngineer)) then {
    _cutTime = _cutTime * ENGINEER_SKILL;
};

[_cutTime, _vehicle, {
    params ["_vehicle"];

    _vehicle setVariable [QGVAR(wireTangled), nil, true];

    [_vehicle, "blockEngine", QUOTE(ADDON), false] call EFUNC(common,statusEffect_set);
}, {}, LLSTRING(untanglingWire), {
    params ["_vehicle"];

    alive _vehicle && {_vehicle getVariable [QGVAR(wireTangled), false]}
}] call EFUNC(common,progressBar);
