#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if areas without reception prevent a phone from detonating an explosive. Handler for ACE Explosives.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Range <NUMBER>
 * 2: Explosive <OBJECT>
 * 3: Fuse time <NUMBER>
 * 4: Class name of the trigger item <STRING>
 *
 * Return Value:
 * Can be detonated <BOOL>
 *
 * Example:
 * [player, -1, cursorObject, 0, "ACE_Cellphone"] call ace_phone_fnc_canDetonate
 *
 * Public: No
 */

params ["_unit", "", "_explosive", "", "_triggerItem"];

_triggerItem != "ACE_Cellphone" || {
    (GVAR(blockedAreas) findIf {
        _x params ["_area", "_source", "_hasSource"];

        (!_hasSource || {alive _source}) && {_explosive inArea _area || {_unit inArea _area}}
    }) == -1
} // return
