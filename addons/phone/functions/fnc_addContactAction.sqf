#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds an interaction to an object that saves a contact on the phone of the player.
 *
 * Arguments:
 * 0: Object <OBJECT>
 * 1: Name <STRING>
 * 2: Number of the contact <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, "HQ", "5550100"] call ace_phone_fnc_addContactAction
 *
 * Public: No
 */

params ["_object", "_name", "_number"];

if (isNull _object || {!hasInterface}) exitWith {};

private _action = [
    format [QGVAR(saveContact_%1), _number],
    format [LLSTRING(SaveNumberOf), _name],
    QPATHTOEF(explosives,Data\UI\Cellphone_UI.paa),
    {
        params ["", "_player", "_args"];
        _args params ["_name", "_number"];

        [QGVAR(takeContact), [(_player call FUNC(getPhones)) select 0, _name, _number]] call CBA_fnc_serverEvent;
        [format [LLSTRING(ContactSaved), _name, _number call FUNC(formatNumber)]] call EFUNC(common,displayTextStructured);
    },
    {
        params ["", "_player", "_args"];

        private _phones = _player call FUNC(getPhones);

        _phones isNotEqualTo [] &&
        {IS_ON(_phones select 0)} &&
        {(((GVAR(carried) get (_phones select 0)) select 3) findIf {(_x select 1) == (_args select 1)}) == -1}
    },
    {},
    [_name, _number]
] call EFUNC(interact_menu,createAction);

[_object, 0, ["ACE_MainActions"], _action] call EFUNC(interact_menu,addActionToObject);
