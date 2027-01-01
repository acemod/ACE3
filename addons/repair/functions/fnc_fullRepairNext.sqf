#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Reports the finished step of a full repair to the server, requests the next one and shows its progress bar. Ends the full repair if there is nothing left to do.
 *
 * Arguments:
 * 0: Full repair data, see ace_repair_fnc_fullRepairStart <ARRAY>
 * 1: Element of the step that was just finished <NUMBER or STRING> (default: FULL_REPAIR_PART_NONE)
 *
 * Return Value:
 * None
 *
 * Example:
 * [_data, 5] call ace_repair_fnc_fullRepairNext
 *
 * Public: No
 */

params ["_data", ["_finishedPart", FULL_REPAIR_PART_NONE]];
_data params ["_stepTime", "_args"];
_args params ["_unit", "_vehicle"];

// Items are used up with the first finished step, don't give them back if the repair is interrupted later
if (_finishedPart isNotEqualTo FULL_REPAIR_PART_NONE) then {
    _args set [5, []];
};

GVAR(fullRepairRequestID) = GVAR(fullRepairRequestID) + 1;
GVAR(fullRepairAssignment) = [];
[QGVAR(fullRepairRequest), [_unit, _vehicle, _stepTime, _finishedPart, GVAR(fullRepairRequestID)]] call CBA_fnc_serverEvent;

[{
    params ["_data", "", "_frame"];
    _data params ["", "_args", "", "", "", "_condition", "_exceptions"];
    _args params ["_unit"];

    // The previous progress bar is closed at the end of the frame
    if (diag_frameNo <= _frame) exitWith {false};

    GVAR(fullRepairAssignment) isNotEqualTo []
    || {ACE_player != _unit}
    || {!alive _unit}
    || {!([_args, 0, 0, -1] call _condition)}
    || {!([_unit, objNull, _exceptions] call EFUNC(common,canInteractWith))}
}, {
    params ["_data", "_finishedPart"];
    _data params ["", "_args", "", "", "_title", "", "_exceptions"];
    _args params ["", "_vehicle"];

    // Interrupted while waiting for the server
    if (GVAR(fullRepairAssignment) isEqualTo []) exitWith {
        [_data, false] call FUNC(fullRepairStop);
    };

    GVAR(fullRepairAssignment) params ["_key", "_damage", "_number", "_total", "_othersWorking", "_stepTime", "_repairedAll"];
    TRACE_5("next step",_key,_damage,_number,_total,_repairedAll);
    _data set [0, _stepTime];

    if (_key isEqualTo FULL_REPAIR_PART_NONE) exitWith {
        if (_othersWorking) then {
            [LSTRING(fullRepairOthersWorking), 2] call EFUNC(common,displayTextStructured);
        };
        // Give back used items if this unit did not repair anything
        [_data, _repairedAll || {_finishedPart isNotEqualTo FULL_REPAIR_PART_NONE}] call FUNC(fullRepairStop);
    };

    // Keep the title of the action if the step repairs the whole vehicle
    if (_key isNotEqualTo FULL_REPAIR_PART_REST) then {
        private _name = switch (_key) do {
            case "glass": {localize LSTRING(fullRepairGlass)};
            case "era": {localize LSTRING(fullRepairERA)};
            case "slat": {localize LSTRING(fullRepairSlat)};
            default {
                private _hitPoint = ((getAllHitPointsDamage _vehicle) select 0) select _key;
                ([_hitPoint, "%1", _hitPoint] call FUNC(getHitPointString)) select 0
            };
        };

        // e.g. "Repairing Engine (40%)... (3/8)", with the condition before the step
        _title = format [localize LSTRING(RepairingHitPoint), format ["%1 (%2%3)", _name, round (100 * (1 - _damage)), "%"]];
    };

    [
        _stepTime,
        [_data, _key],
        {
            params ["_barArgs"];
            _barArgs params ["_data", "_key"];
            [_data, _key] call FUNC(fullRepairNext);
        },
        {
            params ["_barArgs"];
            [_barArgs select 0, false] call FUNC(fullRepairStop);
        },
        format ["%1 (%2/%3)", _title, _number, _total],
        LINKFUNC(fullRepairProgress),
        _exceptions
    ] call EFUNC(common,progressBar);
}, [_data, _finishedPart, diag_frameNo], FULL_REPAIR_TIMEOUT, {
    params ["_data"];
    WARNING("No answer from the server for full repair.");
    [_data, false] call FUNC(fullRepairStop);
}] call CBA_fnc_waitUntilAndExecute;
