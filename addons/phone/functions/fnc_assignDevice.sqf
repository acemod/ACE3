#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Decides which phone a unit gets in place of a neutral one.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class names of all phones the unit carries <ARRAY>
 *
 * Return Value:
 * Class name of the phone, empty if there are no more phones available <STRING>
 *
 * Example:
 * [player, ["ACE_Phone"]] call ace_phone_fnc_assignDevice
 *
 * Public: No
 */

params ["_unit", "_phones"];

private _uid = ["", getPlayerUID _unit] select (isPlayer _unit);
private _input = _unit getVariable [QGVAR(number), ""];
private _assigned = _input call FUNC(sanitizeNumber);
private _device = "";

if (_assigned != _input regexReplace ["\s", ""]) then {
    WARNING_3("Number [%1] of %2 can't be dialed - using [%3]",_input,_unit,_assigned);
};

// Number set by the mission has priority
if (_assigned != "") then {
    private _sim = GVAR(sims) get _assigned;

    if (isNil "_sim") exitWith {
        if (_assigned in GVAR(services)) exitWith {
            WARNING_2("Number %1 of %2 is already registered by a script - using an automatic number",_assigned,_unit);
        };

        _device = [_assigned] call FUNC(createDevice);
    };

    // The number moves on when a slot gets a new player, but two units can't have it at the same time
    private _otherUnit = _sim get "unit";
    private _isUsed =
        _otherUnit != _unit &&
        {alive _otherUnit || {_otherUnit in allPlayers}} &&
        {((_otherUnit getVariable [QGVAR(number), ""]) call FUNC(sanitizeNumber)) == _assigned};

    // It could also be the personal number of another player
    private _isPersonal =
        _assigned in (values GVAR(personalNumbers)) &&
        {(GVAR(personalNumbers) getOrDefault [_uid, ""]) != _assigned};

    if (_isUsed || _isPersonal) exitWith {
        WARNING_2("Number %1 of %2 is already in use - using an automatic number",_assigned,_unit);
    };

    _device = _sim get "device";
};

private _isAssigned = _device != "";

// Otherwise players have a personal phone
if (_device == "" && {_uid != ""}) then {
    private _number = GVAR(personalNumbers) getOrDefault [_uid, ""];

    if (_number == "") then {
        _number = [["", _uid] select (GVAR(numberMode) == NUMBER_MODE_PERSONAL)] call FUNC(generateNumber);
        _device = [_number] call FUNC(createDevice);

        if (_device != "") then {
            GVAR(personalNumbers) set [_uid, _number];
        };
    } else {
        _device = (GVAR(sims) get _number) get "device";
    };
};

// Every number only exists once
if (_device != "") then {
    // This is another phone
    if (_device in _phones) exitWith {
        _device = "";
    };

    // Everything is still there if the old phone is gone
    if !([_unit, _device] call FUNC(deviceExists)) exitWith {};

    private _number = GVAR(deviceNumbers) get _device;
    private _owner = (GVAR(sims) get _number) get "unit";

    // The player has only switched to another unit
    if (_owner != _unit && {alive _owner} && {_device in (items _owner)}) exitWith {
        _device = "";
    };

    if (_isAssigned || {GVAR(numberMode) == NUMBER_MODE_PERSONAL}) exitWith {
        _device = [_number] call FUNC(moveNumber);
    };

    // The old phone keeps its number
    _number = [""] call FUNC(generateNumber);
    _device = [_number] call FUNC(createDevice);

    if (_device != "") then {
        GVAR(personalNumbers) set [_uid, _number];
    };
};

// Give back other phones the unit had before, e.g. because they have been replaced by neutral ones in an arsenal
if (_device == "") then {
    {
        private _otherDevice = _y get "device";

        if ((_y get "holder") == _unit && {!(_otherDevice in _phones)} && {!([_unit, _otherDevice] call FUNC(deviceExists))}) exitWith {
            _device = _otherDevice;
        };
    } forEach GVAR(sims);
};

// Any further phone is a new one
if (_device == "") then {
    _device = [[""] call FUNC(generateNumber)] call FUNC(createDevice);
};

_device // return
