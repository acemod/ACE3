#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Applies the step a unit just finished and assigns its next step of a full repair. Only the server knows who works on what.
 * Handles the "ace_repair_fullRepairRequest" event and answers with the "ace_repair_fullRepairAssigned" event where the unit is local.
 *
 * A unit stays at its element until it is repaired. Then it gets the most damaged element nobody works on, or helps if there are none left.
 * A heavily damaged hull comes before everything else, glass, ERA and slat armor come last.
 * When nothing is left, the last step repairs the rest of the vehicle.
 *
 * Arguments:
 * 0: Unit that does the repairing <OBJECT>
 * 1: Vehicle to repair <OBJECT>
 * 2: Duration of one repair step <NUMBER>
 * 3: Element the unit just finished a step of, FULL_REPAIR_PART_NONE when starting <NUMBER or STRING>
 * 4: ID of the request, sent back with the answer <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject, 22.5, -2, 1] call ace_repair_fnc_fullRepairAssign
 *
 * Public: No
 */

params ["_unit", "_vehicle", "_stepTime", "_finishedKey", "_requestID"];
TRACE_5("fullRepairAssign",_unit,_vehicle,_stepTime,_finishedKey,_requestID);

if (!alive _vehicle) exitWith {
    [QGVAR(fullRepairAssigned), [_requestID, [FULL_REPAIR_PART_NONE, 0, 0, 0, false, _stepTime, false]], _unit] call CBA_fnc_targetEvent;
};

private _job = _vehicle getVariable QGVAR(fullRepairJob);
if (isNil "_job") then {
    _job = createHashMapFromArray [
        ["reservations", []], // [unit, element, time of expiry]
        ["knownDamage", createHashMap], // element: [time of expiry, damage], until the new damage arrives here
        ["steps", createHashMap], // element: amount of finished steps
        ["done", 0],
        ["stepTime", _stepTime]
    ];
    _vehicle setVariable [QGVAR(fullRepairJob), _job];
};

// Remove old reservations of this unit and those of units that can't finish their step (e.g. disconnected)
private _reservations = (_job get "reservations") select {
    _x params ["_owner", "", "_expiry"];
    _owner != _unit && {alive _owner} && {lifeState _owner != "INCAPACITATED"} && {_expiry > CBA_missionTime}
};
_job set ["reservations", _reservations];

private _known = _job get "knownDamage";
{
    if (((_known get _x) select 0) <= CBA_missionTime) then {
        _known deleteAt _x;
    };
} forEach (keys _known);

private _stepsDone = _job get "steps";
private _stepDamage = GVAR(fullRepairStepDamage);
private _knownDamage = createHashMap;
{_knownDamage set [_x, (_known get _x) select 1]} forEach (keys _known);

if (_finishedKey isNotEqualTo FULL_REPAIR_PART_NONE) then {
    private _element = ([_vehicle, _knownDamage] call FUNC(getFullRepairParts)) select 0 select {(_x select 0) isEqualTo _finishedKey};
    if (_element isNotEqualTo []) then {
        (_element select 0) params ["", "_indexes", "_damage"];
        private _newDamage = _damage - _stepDamage;
        if (_newDamage < FULL_REPAIR_MIN_DAMAGE) then {
            _newDamage = 0;
        };
        // The new damage might take a moment to arrive here if the vehicle is local to another machine
        _known set [_finishedKey, [CBA_missionTime + FULL_REPAIR_LOCK_TIME, _newDamage]];
        _knownDamage set [_finishedKey, _newDamage];
        // Subtract where the vehicle is local, so that steps of multiple units add up
        [QGVAR(fullRepairStep), [_vehicle, _indexes, _stepDamage], _vehicle] call CBA_fnc_targetEvent;
    };
    _stepsDone set [_finishedKey, (_stepsDone getOrDefault [_finishedKey, 0]) + 1];
    _job set ["done", (_job get "done") + 1];
} else {
    // Start counting from the beginning if nobody else is working on the vehicle
    if (_reservations isEqualTo []) then {
        {_stepsDone deleteAt _x} forEach (keys _stepsDone);
        _job set ["done", 0];
        _job set ["stepTime", _stepTime];
    };
};

// All units use the same step time, even if they joined later and the total time is fixed by the vehicle's config
_stepTime = _job get "stepTime";

// Skip elements that don't get repaired, otherwise the repair would never end. The last step repairs them
private _maxSteps = ceil (1 / _stepDamage) + 2;
private _open = (([_vehicle, _knownDamage] call FUNC(getFullRepairParts)) select 0) select {
    (_stepsDone getOrDefault [_x select 0, 0]) < _maxSteps
} apply {
    _x params ["_key", "", "_damage"];
    private _working = {(_x select 1) isEqualTo _key} count _reservations;
    [_key, _damage, _working]
};

private _assigned = [FULL_REPAIR_PART_NONE, 0];

// Stay at the element until it is repaired, unless the steps of the others already finish it
private _current = _open findIf {(_x select 0) isEqualTo _finishedKey};
if (_current != -1) then {
    (_open select _current) params ["_currentKey", "_currentDamage", "_working"];
    if (_currentDamage - _working * _stepDamage >= FULL_REPAIR_MIN_DAMAGE) then {
        _assigned = [_currentKey, _currentDamage];
    };
};

// A heavily damaged hull comes first, glass, ERA and slat armor come last. In between, the most damaged element comes first
private _hullIndex = ((getAllHitPointsDamage _vehicle) param [0, []]) findIf {_x == "hithull"};
private _fnc_getPriority = {
    params ["_key", "_damage"];
    if (_key isEqualType "") exitWith {_damage - 2};
    if (_key == _hullIndex && {_damage >= FULL_REPAIR_HULL_DAMAGE}) exitWith {_damage + 2};
    _damage
};

private _free = _open select {(_x select 2) == 0};
if ((_assigned select 0) isEqualTo FULL_REPAIR_PART_NONE) then {
    if (_free isNotEqualTo []) then {
        // The first one if several have the same priority
        private _priorities = _free apply {_x call _fnc_getPriority};
        _assigned = (_free select (_priorities find (selectMax _priorities))) select [0, 2];
    } else {
        // Help at an element that still has damage left after the steps of the others
        private _left = _open apply {[_x select 0, (_x select 1) - (_x select 2) * _stepDamage, _x select 1]};
        _left = _left select {(_x select 1) >= FULL_REPAIR_MIN_DAMAGE};
        if (_left isNotEqualTo []) then {
            private _priorities = _left apply {_x call _fnc_getPriority};
            private _element = _left select (_priorities find (selectMax _priorities));
            _assigned = [_element select 0, _element select 2];
        };
    };
};

// Only damage without a repair step of its own is left, repair it with one step for the whole vehicle
if (
    _finishedKey isEqualTo FULL_REPAIR_PART_NONE &&
    {_open isEqualTo []} &&
    {_reservations isEqualTo []} &&
    {count _known == 0} && // otherwise the damage of the last repair just didn't arrive here yet
    {((getAllHitPointsDamage _vehicle) select 2) findIf {_x > 0} != -1}
) then {
    _assigned = [FULL_REPAIR_PART_REST, 0];
};
_assigned params ["_key", "_damage"];

private _repairedAll = false;
if (_key isEqualTo FULL_REPAIR_PART_NONE) then {
    // The last unit repairs the rest of the vehicle
    if (_reservations isEqualTo [] && {_finishedKey isNotEqualTo FULL_REPAIR_PART_NONE || {damage _vehicle > 0} || {((getAllHitPointsDamage _vehicle) select 2) findIf {_x > 0} != -1}}) then {
        [QGVAR(fullRepairStep), [_vehicle, [], _stepDamage, true], _vehicle] call CBA_fnc_targetEvent;
        _repairedAll = true;
    };
} else {
    _reservations pushBack [_unit, _key, CBA_missionTime + _stepTime + FULL_REPAIR_RESERVATION_MARGIN];
};

// Counts steps: the finished ones, the ones in progress and the ones nobody works on yet
private _number = (_job get "done") + count _reservations;
private _total = _number;
{
    _x params ["_elementKey", "_elementDamage", "_working"];
    if (_elementKey isEqualTo _key) then {_working = _working + 1};
    _total = _total + (0 max (FULL_REPAIR_STEPS(_elementDamage) - _working));
} forEach _open;
TRACE_5("assigned",_unit,_key,_damage,_number,_total);

[QGVAR(fullRepairAssigned), [_requestID, [_key, _damage, _number, _total, _reservations isNotEqualTo [], _stepTime, _repairedAll]], _unit] call CBA_fnc_targetEvent;
