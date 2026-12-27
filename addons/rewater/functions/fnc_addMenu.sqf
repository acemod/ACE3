#include "..\script_component.hpp"
/*
 * Author: Zorn
 * Adds the rewater menu to a water source.
 * Vehicles with hooks get their own menu point at the closest hook, everything else uses the main interaction point.
 *
 * Arguments:
 * 0: Water Source or its class name <OBJECT or STRING>
 * 1: Add to child classes too, only used for class names <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call ace_rewater_fnc_addMenu
 *
 * Public: No
 */

params ["_source", ["_inherit", false]];
TRACE_2("addMenu",_source,_inherit);

private _isClass = _source isEqualType "";
private _config = if (_isClass) then {configFile >> "CfgVehicles" >> _source} else {configOf _source};

private _hasHooks = _source isKindOf "AllVehicles" && {
    (!_isClass && {!(_source isNil QGVAR(hooks))})
    || {getArray (_config >> QGVAR(hooks)) isNotEqualTo []}
    || {getArray (_config >> QEGVAR(refuel,hooks)) isNotEqualTo []}
};

private _mainAction = GVAR(mainAction);
private _parentPath = ["ACE_MainActions"];

if (_hasHooks) then {
    _mainAction = +_mainAction;
    _mainAction set [7, {
        //IGNORE_PRIVATE_WARNING ["_target"];
        private _hooks = _target call FUNC(getHooks);
        private _distances = _hooks apply {ACE_player distance (_target modelToWorldVisual _x)};
        (_hooks select (_distances find selectMin _distances)) vectorAdd [0, 0, WATER_HOSE_OFFSET]
    }];
    _mainAction set [8, WATER_HOOK_ACTION_DISTANCE];
    _parentPath = [];
};

private _fnc_addAction = if (_isClass) then {
    {[_source, 0, _this select 0, _this select 1, _inherit] call EFUNC(interact_menu,addActionToClass)}
} else {
    {[_source, 0, _this select 0, _this select 1] call EFUNC(interact_menu,addActionToObject)}
};

[_parentPath, _mainAction] call _fnc_addAction;

{
    [_parentPath + [QGVAR(rewater)], _x] call _fnc_addAction;
} forEach GVAR(actions);
