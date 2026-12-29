#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles selecting an item of the menu.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_selectMenuItem
 *
 * Public: No
 */

[STATE_LIST, (GVAR(entries) select GVAR(index)) select 1] call FUNC(openScreen);

// Start with the newest unread message, the first entry is "Write message"
if (GVAR(list) == LIST_MESSAGES) then {
    GVAR(index) = (((GVAR(carried) get GVAR(device)) select 2) findIf {(_x select 4) == MESSAGE_UNREAD}) + 1;
};

// Start with the current setting
if (GVAR(list) in [LIST_RINGTONES, LIST_VOLUMES]) then {
    private _value = GVAR(alertSettings) select parseNumber (GVAR(list) == LIST_VOLUMES);
    GVAR(index) = (GVAR(entries) findIf {(_x select 1) isEqualTo _value}) max 0;
};
