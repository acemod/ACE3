#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Puts both players of the call into the same intercom, or resets it if there is no call.
 * TFAR reads the variables from the vehicle, or from the unit on foot. All changes are local, so nobody else hears the call.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_updateIntercomTFAR
 *
 * Public: No
 */

GVAR(tfarLink) params [["_linkID", ""], ["_unit", objNull], ["_otherUnit", objNull]];

private _wanted = createHashMap;

{
    private _member = _x;
    private _slotName = format ["TFAR_IntercomSlot_%1", netId _member];

    // The variable has to exist on the unit as well, otherwise TFAR ignores vehicles without an intercom
    {
        _wanted set [format ["%1:id", netId _x], [_x, "TFAR_vehicleIDOverride", _linkID]];
        _wanted set [format ["%1:%2", netId _x, _slotName], [_x, _slotName, INTERCOM_SLOT]];
    } forEach [_member, vehicle _member];
} forEach ([_unit, _otherUnit] select {!isNull _x});

// Reset what is not needed anymore, but keep changes that TFAR made in the meantime
{
    if !(_x in _wanted) then {
        (GVAR(tfarVariables) deleteAt _x) params ["_object", "_name", "_value", "_previous"];

        if (!isNull _object && {[_object getVariable _name] isEqualTo [_value]}) then {
            _object setVariable [_name, _previous select 0];
        };
    };
} forEach (keys GVAR(tfarVariables));

{
    _y params ["_object", "_name", "_value"];

    // Also if TFAR has changed it during the call, e.g. because the intercom of a vehicle was used
    // Compared as arrays because the variable can be undefined
    if ([_object getVariable _name] isNotEqualTo [_value]) then {
        GVAR(tfarVariables) set [_x, [_object, _name, _value, [_object getVariable _name]]];
        _object setVariable [_name, _value];
    };
} forEach _wanted;
