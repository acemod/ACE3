#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns how many characters the text can have.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Characters <NUMBER>
 *
 * Example:
 * call ace_phone_fnc_getTextLimit
 *
 * Public: No
 */

[GVAR(messageLength), CONTACT_NAME_MAX] select GVAR(isContact) // return
