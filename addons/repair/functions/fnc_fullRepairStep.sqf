#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Repairs one step of a full repair. Runs where the vehicle is local, so that steps of multiple units add up.
 * Handles the "ace_repair_fullRepairStep" event.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Hitpoint indexes of the element <ARRAY>
 * 2: Damage repaired by the step <NUMBER>
 * 3: Repair everything else too, used by the last step <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle, [5], 0.5] call ace_repair_fnc_fullRepairStep
 *
 * Public: No
 */

params ["_vehicle", "_indexes", "_stepDamage", ["_repairAll", false]];
TRACE_4("fullRepairStep",_vehicle,_indexes,_stepDamage,_repairAll);

if (isNull _vehicle) exitWith {};

// Vehicle changed locality while the event was on its way, pass it on so that the step isn't lost
if (!local _vehicle) exitWith {
    [QGVAR(fullRepairStep), _this, _vehicle] call CBA_fnc_targetEvent;
};

{
    private _damage = _vehicle getHitIndex _x;
    private _newDamage = _damage - _stepDamage;
    // The last step of an element repairs the rest, e.g. 1% with 33% per step
    if (_newDamage < FULL_REPAIR_MIN_DAMAGE) then {
        _newDamage = 0;
    };
    if (_newDamage < _damage) then {
        [_vehicle, _x, _newDamage] call FUNC(setHitPointDamage);
    };
} forEach _indexes;

// Remaining damage of parts without a repair step of their own, e.g. glass that isn't part of the model
if (_repairAll) then {
    _vehicle setDamage 0;
    forceHitPointsDamageSync _vehicle;
};
