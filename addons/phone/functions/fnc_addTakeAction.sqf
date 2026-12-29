#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds an interaction to an object that takes the phone.
 *
 * Arguments:
 * 0: Object <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call ace_phone_fnc_addTakeAction
 *
 * Public: No
 */

params ["_object"];

if (isNull _object || {!hasInterface}) exitWith {};

private _action = [
    QGVAR(take),
    LLSTRING(TakePhone),
    QPATHTOEF(explosives,Data\UI\Cellphone_UI.paa),
    {
        params ["_target", "_player"];

        [QGVAR(takePhone), [_player, _target]] call CBA_fnc_serverEvent;
    },
    {(_this select 0) getVariable [QGVAR(hasPhone), false]}
] call EFUNC(interact_menu,createAction);

[_object, 0, ["ACE_MainActions"], _action] call EFUNC(interact_menu,addActionToObject);
