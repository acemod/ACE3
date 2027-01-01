#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Lists the elements of a vehicle that a full repair has to work on.
 * An element is a hitpoint with the hitpoints of its group, or all glass, ERA or slat hitpoints together.
 * Other hitpoints (e.g. depends or without a part of the model) and elements with hardly any damage get no repair step of their own.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Known damage of elements, used if it is lower than the vehicle's damage <HASHMAP> (default: empty)
 *
 * Return Value:
 * 0: Damaged elements, each as [key, hitpoint indexes, damage, repair steps] <ARRAY>
 *    The key is the hitpoint index or "glass", "era" or "slat". The damage is the highest of its hitpoints
 * 1: Total amount of repair steps, 1 if the vehicle is damaged but no element needs a step <NUMBER>
 *
 * Example:
 * [vehicle] call ace_repair_fnc_getFullRepairParts
 *
 * Public: No
 */

params ["_vehicle", ["_knownDamage", createHashMap]];

(getAllHitPointsDamage _vehicle) params [["_hitPoints", []], ["_selections", []], ["_damageValues", []]];

private _selectionsToIgnore = _vehicle call FUNC(getSelectionsToIgnore);
private _hitpointGroups = getArray (configOf _vehicle >> QGVAR(hitpointGroups));

private _elements = createHashMap; // key: [hitpoint indexes]
private _order = [];

{
    private _hitPoint = toLowerANSI _x;
    private _key = _forEachIndex;
    private _indexes = [_forEachIndex];

    // RHS slat armor isn't ignored, its pieces can also be repaired one by one
    private _isSlat = (_hitPoint select [0, 8]) == "hitslat_" || {(_hitPoint select [0, 5]) == "slat_"};
    private _isIgnored = _forEachIndex in _selectionsToIgnore;

    if (_isIgnored || _isSlat) then {
        // Parts without a part of the model are repaired with the last step
        _key = if (_isIgnored && {(_selections select _forEachIndex) == ""}) then {
            ""
        } else {
            switch (true) do {
                case ("glass" in _hitPoint): {"glass"};
                case ((_hitPoint select [0, 7]) == "hitera_" || {(_hitPoint select [0, 4]) == "era_"}): {"era"};
                case (_isSlat): {"slat"};
                default {""};
            };
        };
    } else {
        // Hitpoints of a group are repaired with their main hitpoint
        private _group = _hitpointGroups select {(_x select 0) == _hitPoint};
        if (_group isNotEqualTo []) then {
            {
                private _subHitPoint = _x;
                private _subIndex = _hitPoints findIf {_x == _subHitPoint};
                if (_subIndex != -1) then {_indexes pushBackUnique _subIndex};
            } forEach ((_group select 0) select 1);
        };
    };

    if (_key isEqualTo "") then {continue};
    if !(_key in _elements) then {
        _elements set [_key, []];
        _order pushBack _key;
    };
    (_elements get _key) append _indexes;
} forEach _hitPoints;

private _parts = [];
private _totalSteps = 0;

{
    private _indexes = _elements get _x;
    private _damage = selectMax (_indexes apply {_damageValues select _x});
    if (_x in _knownDamage) then {
        _damage = _damage min (_knownDamage get _x);
    };
    if (_damage < FULL_REPAIR_MIN_DAMAGE) then {continue};

    private _steps = FULL_REPAIR_STEPS(_damage);
    _parts pushBack [_x, _indexes, _damage, _steps];
    _totalSteps = _totalSteps + _steps;
} forEach _order;

if (_parts isEqualTo [] && {_damageValues findIf {_x > 0} != -1}) then {
    _totalSteps = 1;
};

[_parts, _totalSteps]
