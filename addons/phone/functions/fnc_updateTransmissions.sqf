#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks which phones have a reason to transmit and raises an event for every change, so that other addons can make phones detectable.
 * Runs a few times per second on the server.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_updateTransmissions
 *
 * Public: No
 */

private _numbers = [];

{
    if (_y > CBA_missionTime) then {
        _numbers pushBack _x;
    } else {
        GVAR(shortTransmissions) deleteAt _x;
    };
} forEach +GVAR(shortTransmissions);

// Calls of phones that are switched off end on their own a moment later
private _calling = keys GVAR(conversations);

{
    _x params ["", "_caller", "_number"];

    _calling append [_caller, _number];
} forEach (values GVAR(calls));

{
    _y params ["_unit", "_time"];

    if (_time > CBA_missionTime || {_unit getVariable [QEGVAR(explosives,dialing), false]}) then {
        _calling pushBack _x;
    } else {
        GVAR(explosiveCalls) deleteAt _x;
    };
} forEach +GVAR(explosiveCalls);

{
    if (_x in GVAR(sims) && {(GVAR(sims) get _x) get "isOn"}) then {
        _numbers pushBackUnique _x;
    };
} forEach _calling;

// Ended, or the unit can't carry it anymore
{
    if (_x in _numbers && {alive _y}) then {continue};

    GVAR(transmissions) deleteAt _x;

    // API
    [QGVAR(transmitting), [_y, _x, (GVAR(sims) get _x) get "device", false]] call CBA_fnc_localEvent;
} forEach +GVAR(transmissions);

{
    if (_x in GVAR(transmissions)) then {continue};

    private _unit = [_x] call FUNC(getCarrier);

    if (isNull _unit) then {continue};

    GVAR(transmissions) set [_x, _unit];

    // API
    [QGVAR(transmitting), [_unit, _x, (GVAR(sims) get _x) get "device", true]] call CBA_fnc_localEvent;
} forEach _numbers;
