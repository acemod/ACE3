#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the unit that carries a phone, players first.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number of a phone <STRING>
 *
 * Return Value:
 * Unit, objNull if nobody does <OBJECT>
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_getCarrier
 *
 * Public: No
 */

params ["_number"];

private _holders = [_number] call FUNC(getHolders);

if (_holders isNotEqualTo []) exitWith {
    _holders select 0 // return
};

// AI units
private _device = (GVAR(sims) get _number) get "device";

allUnits param [allUnits findIf {_device in (items _x)}, objNull] // return
