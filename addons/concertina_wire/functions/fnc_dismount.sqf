#include "..\script_component.hpp"
/*
 * Author: Ruthberg
 * Starts dismounting the concertina wire.
 *
 * Arguments:
 * 0: Wire <OBJECT>
 * 1: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, player] call ace_concertina_wire_fnc_dismount
 *
 * Public: No
 */

// If the cursorMenu is open, the loading bar will fail. If we execute the function one frame later, it will work fine
if (uiNamespace getVariable [QEGVAR(interact_menu,cursorMenuOpened), false]) exitWith {
    [LINKFUNC(dismount), _this] call CBA_fnc_execNextFrame;
};

params ["_wire", "_unit"];

private _delay = [45, 30] select (_unit call EFUNC(common,isEngineer) || {_unit call EFUNC(common,isEOD)});

// TODO: Animation?
[
    _delay,
    [_wire],
    {(_this select 0) call FUNC(dismountSuccess)},
    {},
    LLSTRING(UnrollWire),
    {true},
    ["isnotinside"]
] call EFUNC(common,progressBar);
