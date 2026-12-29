#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles the phones of the player whenever the loadout changes.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * player call ace_phone_fnc_handleLoadout
 *
 * Public: No
 */

params ["_unit"];

if (_unit != ACE_player || {!alive _unit}) exitWith {};

// Units controlled by Zeus become local a moment after they have become the player
if (!local _unit) exitWith {
    [{local _this || {_this != ACE_player}}, {_this call FUNC(handleLoadout)}, _unit] call CBA_fnc_waitUntilAndExecute;
};

if (ARSENAL_OPEN) exitWith {
    if (GVAR(waitForArsenal)) exitWith {};

    GVAR(waitForArsenal) = true;

    [{!ARSENAL_OPEN}, {
        GVAR(waitForArsenal) = false;
        ACE_player call FUNC(handleLoadout);
    }] call CBA_fnc_waitUntilAndExecute;
};

private _phones = (items _unit) select {IS_PHONE(_x)};

// Forget phones that are gone
{
    GVAR(carried) deleteAt _x;
    [_x] call FUNC(stopAlarm);
} forEach ((keys GVAR(carried)) - _phones);

if (GVAR(device) != "" && {!(GVAR(device) in _phones)}) then {
    PHONE_DISPLAY closeDisplay 0;
};

// Only one request at a time, because the answer depends on the phones the unit already has. The next one follows after the answer
private _index = _phones findIf {!(_x in GVAR(carried))};

if (_index == -1 || {GVAR(requestTimeout) > CBA_missionTime}) exitWith {};

GVAR(requestTimeout) = CBA_missionTime + REQUEST_TIMEOUT;
[QGVAR(requestDevice), [_unit, _phones select _index, _phones]] call CBA_fnc_serverEvent;

[{ACE_player call FUNC(handleLoadout)}, [], REQUEST_TIMEOUT + 1] call CBA_fnc_waitAndExecute;
