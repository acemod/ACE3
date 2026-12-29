#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the applications that are available at the moment.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Class names <ARRAY>
 *
 * Example:
 * call ace_phone_fnc_getApps
 *
 * Public: No
 */

GVAR(appOrder) select {
    ([] call ((GVAR(apps) get _x) get "condition")) isEqualTo true
} // return
