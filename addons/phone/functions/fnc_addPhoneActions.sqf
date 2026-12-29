#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Creates an action for every phone if the unit has more than one.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Actions <ARRAY>
 *
 * Example:
 * player call ace_phone_fnc_addPhoneActions
 *
 * Public: No
 */

params ["_unit"];

private _phones = _unit call FUNC(getPhones);

private _fnc_getPowerAction = {
    private _isOn = IS_ON(_this);

    [
        [
            QGVAR(power),
            [LLSTRING(SwitchOn), LLSTRING(SwitchOff)] select _isOn,
            "",
            {(_this select 2) params ["_device", "_isOn"]; [QGVAR(requestPower), [_device, !_isOn]] call CBA_fnc_serverEvent},
            {true},
            {},
            [_this, _isOn]
        ] call EFUNC(interact_menu,createAction),
        [],
        _unit
    ]
};

if (count _phones == 1) exitWith {[(_phones select 0) call _fnc_getPowerAction]};

_phones apply {
    [
        [
            _x,
            PHONE_TITLE((GVAR(carried) get _x) select 0),
            QPATHTOEF(explosives,Data\UI\Cellphone_UI.paa),
            {[_this select 2] call FUNC(openPhone)},
            {true},
            {},
            _x
        ] call EFUNC(interact_menu,createAction),
        [_x call _fnc_getPowerAction],
        _unit
    ]
} // return
