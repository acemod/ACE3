#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a unit that has a phone its client doesn't know yet.
 * Neutral phones get an identity, phones that are already in use only have their data sent.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: Class names of all phones the unit carries <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone", ["ACE_Phone"]] call ace_phone_fnc_requestDevice
 *
 * Public: No
 */

params ["_unit", "_item", "_phones"];
TRACE_3("params",_unit,_item,_phones);

private _device = _item;
private _ownNumbers = [GVAR(personalNumbers) getOrDefault [getPlayerUID _unit, ""], (_unit getVariable [QGVAR(number), ""]) call FUNC(sanitizeNumber)] - [""];
private _isKnown = _item in GVAR(deviceNumbers) || {_item in GVAR(blockedDevices)};

// The own phone in a saved loadout is a copy if the old one still exists, so it counts as a new phone
private _isCopy = _isKnown && {
    private _number = ([_item] call FUNC(getSim)) get "number";

    _number in _ownNumbers && {_number in GVAR(sims)} && {
        private _sim = GVAR(sims) get _number;
        private _owner = _sim get "unit";

        _owner != _unit && {!alive _owner} && {
            if (_item in GVAR(blockedDevices)) then {
                !((_sim get "device") in _phones)
            } else {
                [_unit, _item] call FUNC(deviceExists)
            }
        }
    }
};

if (!_isKnown || _isCopy) then {
    // Phones from another mission are treated like neutral ones. Several units can have the same one, so nobody gets to use it
    if (!_isKnown && {_item != PHONE_CLASS}) then {
        GVAR(foreignDevices) set [_item, true];
    };

    _device = [_unit, _phones - [_item]] call FUNC(assignDevice);
};

if (_device == "") exitWith {
    [QGVAR(deviceReady), [_unit, _item, "", "", [], [], [], false, true, RECEPTION_MAX, []], _unit] call CBA_fnc_targetEvent;
};

// Without a number, but everything that was on the phone can still be read
if (_device in GVAR(blockedDevices)) exitWith {
    private _sim = GVAR(blockedDevices) get _device;

    [
        QGVAR(deviceReady),
        [
            _unit, _item, _device, "",
            +(_sim get "log"),
            +(_sim get "messages"),
            [_device, _unit] call FUNC(getContacts),
            false,
            _sim get "isOn",
            0,
            +(_sim get "explosives")
        ],
        _unit
    ] call CBA_fnc_targetEvent;
};

private _number = GVAR(deviceNumbers) get _device;
private _sim = GVAR(sims) get _number;
_sim set ["holder", _unit];

// The personal number could be a new one
if (_number in _ownNumbers || {_number == (GVAR(personalNumbers) getOrDefault [getPlayerUID _unit, ""])}) then {
    _sim set ["unit", _unit];
};

// Players use their personal contacts on their own phone. A slot could have a new player
private _uid = getPlayerUID _unit;

if (GVAR(numberMode) == NUMBER_MODE_PERSONAL && {(_sim get "unit") == _unit} && {isPlayer _unit} && {_uid != (_sim get "owner")}) then {
    _sim set ["owner", _uid];
    _sim set ["contacts", (_sim get "contacts") select {!(_x select 2)}];
};

[
    QGVAR(deviceReady),
    [
        _unit, _item, _device, _number,
        _sim get "log",
        +(_sim get "messages"), // Would be shared with the client if the server is a player
        [_device, _unit] call FUNC(getContacts),
        [_device, _unit] call FUNC(isOwner),
        _sim get "isOn",
        _sim get "reception",
        +(_sim get "explosives")
    ],
    _unit
] call CBA_fnc_targetEvent;

// The new holder has to hear and see a call that has already started
if (_sim get "isOn" && {[_number] call FUNC(isCalled)}) then {
    [QGVAR(stopRinging), [_device, GVAR(callCount)]] call CBA_fnc_globalEvent;
    [_number, "", _unit] call FUNC(ring);
};

// API
[QGVAR(ready), [_unit, _number]] call CBA_fnc_localEvent;
