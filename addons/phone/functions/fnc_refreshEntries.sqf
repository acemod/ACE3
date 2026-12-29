#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Updates the entries of the open list, options or menu.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_refreshEntries
 *
 * Public: No
 */

switch (GVAR(state)) do {
    case STATE_LIST: {
        GVAR(entries) = call FUNC(getListEntries);

        if (GVAR(list) in [LIST_QUICK, LIST_CALLS]) then {
            GVAR(unread) deleteAt GVAR(device);
        };
    };
    case STATE_OPTIONS: {
        GVAR(entries) = call FUNC(getOptions);
    };
    case STATE_MENU: {
        GVAR(entries) = [
            [LLSTRING(Contacts), LIST_CONTACTS],
            [LLSTRING(Messages), LIST_MESSAGES],
            [LLSTRING(CallList), LIST_CALLS],
            [LLSTRING(Ringtone), LIST_RINGTONES],
            [LLSTRING(Volume), LIST_VOLUMES]
        ];

        // Only shown if there is something in it
        if ((call FUNC(getApps)) isNotEqualTo []) then {
            GVAR(entries) pushBack [LLSTRING(Apps), LIST_APPS];
        };
    };
    default {
        GVAR(entries) = [];
    };
};

if (GVAR(state) in [STATE_LIST, STATE_OPTIONS, STATE_MENU]) then {
    GVAR(index) = GVAR(index) min (count GVAR(entries) - 1) max 0;
};
