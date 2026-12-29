#include "script_component.hpp"

// Menus and initSource EH need to be defined before the server raises the EH on the client, otherwise it won't add the actions
if (hasInterface) then {
    GVAR(mainAction) = [
        QGVAR(refuel),
        LLSTRING(refuel),
        QPATHTOF(ui\icon_refuel_interact.paa),
        {},
        {
            alive _target
            && {[_player, _target, [INTERACT_EXCEPTIONS]] call EFUNC(common,canInteractWith)}
            && {REFUEL_DISABLED_FUEL != (_target call FUNC(getCapacity))}
        },
        {}, [], [0, 0, 0],
        REFUEL_ACTION_DISTANCE
    ] call EFUNC(interact_menu,createAction);

    GVAR(actions) = [
        [QGVAR(takeNozzle),
            LLSTRING(takeNozzle),
            QPATHTOF(ui\icon_refuel_interact.paa),
            {[_player, _target] call FUNC(takeNozzle)},
            {[_player, _target] call FUNC(canTakeNozzle)},
            {}, [], [0, 0, 0],
            REFUEL_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction),
        [QGVAR(checkFuelCounter),
            LLSTRING(checkFuelCounter),
            QPATHTOF(ui\icon_refuel_interact.paa),
            {[_player, _target] call FUNC(readFuelCounter)},
            {true},
            {}, [], [0, 0, 0],
            REFUEL_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction),
        [QGVAR(checkFuel),
            LLSTRING(checkFuel),
            QPATHTOF(ui\icon_refuel_interact.paa),
            {[_player, _target] call FUNC(checkFuel)},
            {[_player, _target] call FUNC(canCheckFuel)},
            {}, [], [0, 0, 0],
            REFUEL_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction),
        [QGVAR(return),
            LLSTRING(return),
            QPATHTOF(ui\icon_refuel_interact.paa),
            {[_player, _target] call FUNC(returnNozzle)},
            {[_player, _target] call FUNC(canReturnNozzle)},
            {}, [], [0, 0, 0],
            REFUEL_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction)
    ];

    [QGVAR(initSource), LINKFUNC(initSource)] call CBA_fnc_addEventHandler;
};

["CBA_settingsInitialized", {
    if (!GVAR(enabled)) exitWith {
        GVAR(mainAction) = nil;
        GVAR(actions) = nil;
    };

    {
        // Inheritance is not needed because all classes are listed
        [_x, "InitPost", LINKFUNC(initObject), false, [], true] call CBA_fnc_addClassEventHandler;
        [_x, "Killed", LINKFUNC(handleDestroyed), false, [], true] call CBA_fnc_addClassEventHandler;

        if (isServer) then {
            [_x, "Deleted", LINKFUNC(handleDestroyed), false, [], true] call CBA_fnc_addClassEventHandler;
        };

        if (_x isKindOf "AllVehicles") then {
            [_x, "RopeBreak", LINKFUNC(handleRopeBreak), false, [], true] call CBA_fnc_addClassEventHandler;
        };
    } forEach (uiNamespace getVariable QGVAR(cacheRefuelCargo));

    [QGVAR(helper), "RopeBreak", LINKFUNC(handleRopeBreak), false, [], true] call CBA_fnc_addClassEventHandler;

    if (isServer) then {
        addMissionEventHandler ["HandleDisconnect", {call FUNC(handleDisconnect)}];

        [QGVAR(refuel), LINKFUNC(refuel)] call CBA_fnc_addEventHandler;
        [QGVAR(startSound), LINKFUNC(startSound)] call CBA_fnc_addEventHandler;
        [QGVAR(stopSound), LINKFUNC(stopSound)] call CBA_fnc_addEventHandler;
    };

    private _staticClasses = keys (uiNamespace getVariable QGVAR(cacheRefuelClassesStatic));
    private _staticFound = [];
    {
        // Terrain and editor pumps
        private _objects = _x allObjects 0;

        if (_objects isEqualTo []) then {
            continue;
        };

        _staticFound pushBack [_x, count _objects];

        {
            [_x, true] call FUNC(initObject);
        } forEach _objects;
    } forEach _staticClasses;
    TRACE_1("init terrain",_staticFound);

    [QGVAR(setFuelCargo), {
        params ["_source", "_fuel"];
        TRACE_2("setFuelCargo event",_fuel,_source);
        _source setFuelCargo _fuel;
    }] call CBA_fnc_addEventHandler;

    if (!hasInterface) exitWith {};

    ["isNotRefueling", {!((_this select 0) getVariable [QGVAR(isRefueling), false])}] call EFUNC(common,addCanInteractWithCondition);

    ["MouseButtonDown", LINKFUNC(onMouseButtonDown)] call CBA_fnc_addDisplayHandler;

    // init menu for config refuel vehicles
    {
        private _className = _x;
        [_className, 0, ["ACE_MainActions"], GVAR(mainAction)] call EFUNC(interact_menu,addActionToClass);

        {
            [_className, 0, ["ACE_MainActions", QGVAR(refuel)], _x] call EFUNC(interact_menu,addActionToClass);
        } forEach GVAR(actions);
    } forEach _staticClasses;

    private _baseDynamicClasses = keys (uiNamespace getVariable QGVAR(cacheRefuelClassesBaseDynamic));

    {
        private _className = _x;
        [_className, 0, ["ACE_MainActions"], GVAR(mainAction), true] call EFUNC(interact_menu,addActionToClass);

        {
            [_className, 0, ["ACE_MainActions", QGVAR(refuel)], _x, true] call EFUNC(interact_menu,addActionToClass);
        } forEach GVAR(actions);
    } forEach _baseDynamicClasses;

    #ifdef DRAW_HOOKS_POS
    addMissionEventHandler ["Draw3D", {
        private _source = cursorObject;
        private _cfgPos = getArray (configOf _source >> QGVAR(hooks));
        private _dynPos = _source getVariable [QGVAR(hooks), _cfgPos];
        {
            drawIcon3D ["\a3\ui_f\data\gui\cfg\hints\icon_text\group_1_ca.paa", [1,1,1,1], _source modelToWorldVisual _x, 1, 1, 0, format ["Hook %1", _forEachIndex]];
        } forEach _dynPos;
    }];
    #endif
}] call CBA_fnc_addEventHandler;
