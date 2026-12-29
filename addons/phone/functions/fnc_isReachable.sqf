#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if a phone is switched on, has reception and somebody carries it.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number of a phone <STRING>
 *
 * Return Value:
 * Phone is reachable <BOOL>
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_isReachable
 *
 * Public: No
 */

params ["_number"];

private _sim = GVAR(sims) get _number;

_sim get "isOn" && {(_sim get "reception") > 0} && {!isNull ([_number] call FUNC(getCarrier))} // return
