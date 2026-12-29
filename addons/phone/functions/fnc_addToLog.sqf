#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds an entry to the call list of a number and updates everybody that carries the phone.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number <STRING>
 * 1: Other number <STRING>
 * 2: Type of the call, see script_component.hpp <NUMBER>
 * 3: Time of day <NUMBER> (default: dayTime)
 *
 * Return Value:
 * Players that carry the phone <ARRAY>
 *
 * Example:
 * ["12345678", "5550123", 2] call ace_phone_fnc_addToLog
 *
 * Public: No
 */

params ["_number", "_other", "_type", ["_time", dayTime]];

private _sim = GVAR(sims) get _number;
private _device = _sim get "device";
private _log = +(_sim get "log"); // The array is shared with the client if the server is a player

// Newest entry first, every number is only listed once
_log deleteAt (_log findIf {(_x select 0) == _other});
_log insert [0, [[_other, _type, _time]]];
_log resize (count _log min CALL_LOG_MAX);
_sim set ["log", _log];

private _holders = [_number] call FUNC(getHolders);

if (_holders isNotEqualTo []) then {
    [QGVAR(updateLog), [_device, _log], _holders] call CBA_fnc_targetEvent;
};

_holders // return
