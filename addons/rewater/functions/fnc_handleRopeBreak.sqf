#include "..\script_component.hpp"
/*
 * Author: johnb43, Zorn
 * Handles the hose breaking due to overstretching.
 *
 * Arguments:
 * 0: Object that rope is attached from (parent) <OBJECT>
 * 1: Rope <OBJECT>
 * 2: Object that rope is attached to (child) <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, _rope, _child] call ace_rewater_fnc_handleRopeBreak
 *
 * Public: No
 */

params ["_object", "_rope", "_nozzle"];
TRACE_3("rope broken",_object,_rope,_nozzle);

if (!local _object) exitWith {};

// Vehicles can have other ropes, e.g. from sling loading
if (typeOf _nozzle != QGVAR(nozzle)) exitWith {};

private _source = _nozzle getVariable [QGVAR(source), objNull];

// Ignore if the hose is removed on purpose, see FUNC(removeNozzle)
if (isNull _source || {(_source getVariable [QGVAR(ownedNozzle), objNull]) != _nozzle}) exitWith {};

private _ropeEndPosition = ropeEndPosition _rope;

_ropeEndPosition = if (_ropeEndPosition isNotEqualTo []) then {
    AGLToASL (_ropeEndPosition select 1)
} else {
    nil
};

private _unit = attachedTo _nozzle;

if !(_unit isKindOf "CAManBase") then {
    _unit = objNull;
};

// Unit of a connected nozzle is the one that started pumping
private _user = [_unit, _nozzle getVariable [QGVAR(user), objNull]] select (isNull _unit);

// Unit could have left in the meantime
if (_user distance _nozzle > (_source getVariable [QGVAR(hoseLength), GVAR(hoseLength)])) then {
    _user = objNull;
};

[_unit, _nozzle, true, _ropeEndPosition] call FUNC(disconnect);

// Reattach nozzle to hose
[_nozzle, [0, -0.20, 0.12]] ropeAttachTo _rope;

if (isNull _user) exitWith {};

[QEGVAR(common,displayTextStructured), [LSTRING(hint_TooFar), 2, _user], _user] call CBA_fnc_targetEvent;
