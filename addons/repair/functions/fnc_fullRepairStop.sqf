#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Ends a full repair. Frees the part the unit was working on if the repair was interrupted.
 *
 * Arguments:
 * 0: Full repair data, see ace_repair_fnc_fullRepairStart <ARRAY>
 * 1: Successful <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_data, false] call ace_repair_fnc_fullRepairStop
 *
 * Public: No
 */

params ["_data", "_success"];
_data params ["", "_args", "_onFinish", "_onFail"];
_args params ["_unit", "_vehicle"];
TRACE_3("fullRepairStop",_unit,_vehicle,_success);

GVAR(fullRepairActive) = false;

// Ignore an answer that is still on its way
GVAR(fullRepairRequestID) = GVAR(fullRepairRequestID) + 1;

if (_success) then {
    [_args, 0, 0, 0] call _onFinish;
} else {
    [QGVAR(fullRepairRelease), [_unit, _vehicle]] call CBA_fnc_serverEvent;
    [_args, 0, 0, 1] call _onFail;
};
