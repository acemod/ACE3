#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Loads the personal contacts from the profile.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_loadContacts
 *
 * Public: No
 */

// [name, number]
GVAR(contacts) = (profileNamespace getVariable [QGVAR(contacts), []]) select {
    _x isEqualTypeArray ["", ""] && {(_x select 0) != ""} && {(_x select 1) != ""}
};
