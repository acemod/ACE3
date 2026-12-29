#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns all players that carry the phone with a number.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number of a phone <STRING>
 *
 * Return Value:
 * Players <ARRAY>
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_getHolders
 *
 * Public: No
 */

params ["_number"];

private _sim = GVAR(sims) get _number;
private _device = _sim get "device";

// Includes units that are controlled by Zeus. The last holder could already have the phone without the server knowing about the new item yet
private _lastHolder = _sim get "holder";

allUnits select {
    _x call EFUNC(common,isPlayer) &&
    {_device in (items _x) || {_x == _lastHolder && {PHONE_CLASS in (items _x)}}}
} // return
