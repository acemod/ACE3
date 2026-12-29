#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the options for the selected number or message.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Options [name, option] <ARRAY>
 *
 * Example:
 * call ace_phone_fnc_getOptions
 *
 * Public: No
 */

GVAR(target) params ["_number", "_messageID"];

private _options = [];
private _isMessage = _messageID != -1;

// Mission scripts can use a name instead of a number
if (_number != "" && {_number == _number call FUNC(sanitizeNumber)}) then {
    private _call = [LLSTRING(Key_Call), "call"];
    private _write = [[LLSTRING(WriteMessage), LLSTRING(Reply)] select _isMessage, "write"];
    _options append ([[_call, _write], [_write, _call]] select _isMessage);

    (GVAR(carried) getOrDefault [GVAR(device), ["", [], [], [], false]]) params ["", "", "", "_contacts", "_isOwn"];
    private _isContact = (_contacts findIf {(_x select 1) == _number}) != -1;

    if (_isContact) then {
        if (GVAR(list) == LIST_CONTACTS) then {
            _options pushBack [LLSTRING(Rename), "save"];

            // Only the own phone has access to the player profile
            if (_isOwn) then {
                _options pushBack ([[LLSTRING(StoreOnCard), "store"], [LLSTRING(RemoveFromCard), "remove"]] select (_number call FUNC(isOnCard)));
            };
        };
    } else {
        _options pushBack [LLSTRING(SaveContact), "save"];
    };
};

if (_isMessage || {GVAR(list) == LIST_CONTACTS}) then {
    _options pushBack [LLSTRING(Delete), "delete"];
};

_options // return
