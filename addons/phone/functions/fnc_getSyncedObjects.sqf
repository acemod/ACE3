#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the objects that are synchronized with a module, without units, triggers and other modules.
 *
 * Arguments:
 * 0: Module <OBJECT>
 *
 * Return Value:
 * Objects <ARRAY>
 *
 * Example:
 * LOGIC call ace_phone_fnc_getSyncedObjects
 *
 * Public: No
 */

params ["_logic"];

(synchronizedObjects _logic) select {
    !(_x isKindOf "CAManBase" || {_x isKindOf "Logic"} || {_x isKindOf "EmptyDetector"})
} // return
