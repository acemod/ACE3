#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Goes back to the previous screen of the phone.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_goBack
 *
 * Public: No
 */

if (GVAR(history) isEqualTo []) exitWith {
    call FUNC(goIdle);
};

(GVAR(history) deleteAt (count GVAR(history) - 1)) params ["_state", "_list", "_index", "_input"];

GVAR(state) = _state;
GVAR(list) = _list;
GVAR(index) = _index;
GVAR(input) = _input;
GVAR(tap) = [];

call FUNC(refreshEntries);

// The list could have changed in the meantime. The entries up to "New contact" are not contacts
if (_state == STATE_LIST && {_list == LIST_CONTACTS} && {_index > (GVAR(entries) findIf {(_x select 1) == ""})}) then {
    private _newIndex = GVAR(entries) findIf {(_x select 1) == (GVAR(target) select 0)};

    if (_newIndex != -1) then {
        GVAR(index) = _newIndex;
    };
};

// Applications can already update the display
call FUNC(closeApp);
