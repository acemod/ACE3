#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if somebody else has a phone or if it is lying around somewhere.
 * Has to look through all inventories, so only use it if necessary.
 *
 * Arguments:
 * 0: Unit that is ignored <OBJECT>
 * 1: Class name of the phone <STRING>
 *
 * Return Value:
 * Phone exists <BOOL>
 *
 * Example:
 * [player, "ACE_Phone_1"] call ace_phone_fnc_deviceExists
 *
 * Public: No
 */

params ["_unit", "_device"];

((allUnits + allDeadMen - [_unit]) findIf {_device in (items _x)}) != -1 ||
{
    ((vehicles + (8 allObjects 0)) findIf {
        _device in (itemCargo _x) ||
        {((everyContainer _x) findIf {_device in (itemCargo (_x select 1))}) != -1}
    }) != -1
} // return
