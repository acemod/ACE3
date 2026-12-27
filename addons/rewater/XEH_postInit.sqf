#include "script_component.hpp"

// Menus and initSource EH need to be defined before the server raises the EH on the client, otherwise it won't add the actions
if (hasInterface) then {
    GVAR(mainAction) = [
        QGVAR(rewater),
        LLSTRING(DisplayName),
        QPATHTOEF(field_rations,ui\icon_water_tap.paa),
        {},
        {
            alive _target
            // Only one menu per source, the one of field rations isn't available while carrying the nozzle
            && {_player getVariable [QGVAR(isCarryingNozzle), false] || {!(_target call FUNC(hasSharedMenu))}}
            && {[_player, _target, [INTERACT_EXCEPTIONS]] call EFUNC(common,canInteractWith)}
            && {WATER_DISABLED != (_target call FUNC(getCapacity))}
        },
        {}, [], [0, 0, 0],
        WATER_ACTION_DISTANCE
    ] call EFUNC(interact_menu,createAction);

    GVAR(actions) = [
        [QGVAR(takeNozzle),
            LLSTRING(takeNozzle),
            QPATHTOEF(field_rations,ui\icon_water_tap.paa),
            {[_player, _target] call FUNC(takeNozzle)},
            {[_player, _target] call FUNC(canTakeNozzle)},
            {}, [], [0, 0, 0],
            WATER_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction),
        [QGVAR(checkWaterCounter),
            LLSTRING(checkWaterCounter),
            QPATHTOEF(field_rations,ui\icon_water_tap.paa),
            {[_player, _target] call FUNC(readWaterCounter)},
            {true},
            {}, [], [0, 0, 0],
            WATER_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction),
        [QGVAR(checkWater),
            LLSTRING(checkWater),
            QPATHTOEF(field_rations,ui\icon_water_tap.paa),
            {[_player, _target] call FUNC(checkWater)},
            {[_player, _target] call FUNC(canCheckWater)},
            {}, [], [0, 0, 0],
            WATER_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction),
        [QGVAR(return),
            LLSTRING(return),
            QPATHTOEF(field_rations,ui\icon_water_tap.paa),
            {[_player, _target] call FUNC(returnNozzle)},
            {[_player, _target] call FUNC(canReturnNozzle)},
            {}, [], [0, 0, 0],
            WATER_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction)
    ];

    // For the menu of field rations, which already has an action to check the water level
    GVAR(sharedActions) = [
        [QGVAR(takeNozzle),
            LLSTRING(takeNozzle),
            QPATHTOEF(field_rations,ui\icon_water_tap.paa),
            {[_player, _target getVariable [QEGVAR(field_rations,waterSource), objNull]] call FUNC(takeNozzle)},
            {
                private _source = _target getVariable [QEGVAR(field_rations,waterSource), objNull];

                WATER_DISABLED != (_source call FUNC(getCapacity)) && {[_player, _source] call FUNC(canTakeNozzle)}
            },
            {}, [], [0, 0, 0],
            WATER_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction),
        [QGVAR(checkWaterCounter),
            LLSTRING(checkWaterCounter),
            QPATHTOEF(field_rations,ui\icon_water_tap.paa),
            {[_player, _target getVariable [QEGVAR(field_rations,waterSource), objNull]] call FUNC(readWaterCounter)},
            {WATER_DISABLED != ((_target getVariable [QEGVAR(field_rations,waterSource), objNull]) call FUNC(getCapacity))},
            {}, [], [0, 0, 0],
            WATER_ACTION_DISTANCE
        ] call EFUNC(interact_menu,createAction)
    ];
};

[QGVAR(initSource), LINKFUNC(initSource)] call CBA_fnc_addEventHandler;

["CBA_settingsInitialized", {
    if (!GVAR(enabled)) exitWith {
        GVAR(mainAction) = nil;
        GVAR(actions) = nil;
        GVAR(sharedActions) = nil;
    };

    // Hose can be attached either to the source itself or to a helper, see FUNC(takeNozzle)
    {
        if (_x isKindOf "AllVehicles") then {
            // Inheritance is not needed because all classes are listed
            [_x, "RopeBreak", LINKFUNC(handleRopeBreak), false, [], true] call CBA_fnc_addClassEventHandler;
        };
    } forEach (uiNamespace getVariable QGVAR(cacheWaterCargo));

    [QGVAR(helper), "RopeBreak", LINKFUNC(handleRopeBreak), false, [], true] call CBA_fnc_addClassEventHandler;

    if (isServer) then {
        addMissionEventHandler ["HandleDisconnect", {call FUNC(handleDisconnect)}];

        [QGVAR(monitorNozzle), LINKFUNC(monitorNozzle)] call CBA_fnc_addEventHandler;
        [QGVAR(turnOn), LINKFUNC(turnOn)] call CBA_fnc_addEventHandler;
        [QGVAR(stopPump), LINKFUNC(stopPump)] call CBA_fnc_addEventHandler;
    };

    if (!hasInterface) exitWith {};

    ["isNotCarryingWaterNozzle", {!((_this select 0) getVariable [QGVAR(isCarryingNozzle), false])}] call EFUNC(common,addCanInteractWithCondition);

    ["MouseButtonDown", LINKFUNC(onMouseButtonDown)] call CBA_fnc_addDisplayHandler;

    // Init menu for config water sources
    {
        [_x] call FUNC(addMenu);
    } forEach keys (uiNamespace getVariable QGVAR(cacheClassesStatic));

    {
        [_x, true] call FUNC(addMenu);

        if (EXGVAR(field_rations,enabled)) then {
            [_x, "InitPost", {call FUNC(addSharedActions)}, true, [], true] call CBA_fnc_addClassEventHandler;
        };
    } forEach keys (uiNamespace getVariable QGVAR(cacheClassesBaseDynamic));

    // Menu of field rations, settings are initialized there first
    if (EXGVAR(field_rations,enabled)) then {
        // The menu is about more than drinking now, this also renames the already added action
        EGVAR(field_rations,mainAction) set [1, LLSTRING(Water)];

        {
            [QEGVAR(field_rations,helper), 0, [QEGVAR(field_rations,waterSource)], _x] call EFUNC(interact_menu,addActionToClass);
        } forEach GVAR(sharedActions);
    };

    #ifdef DRAW_HOOKS_POS
    addMissionEventHandler ["Draw3D", {
        private _source = cursorObject;
        {
            drawIcon3D ["\a3\ui_f\data\gui\cfg\hints\icon_text\group_1_ca.paa", [1, 1, 1, 1], _source modelToWorldVisual _x, 1, 1, 0, format ["Hook %1", _forEachIndex]];
        } forEach (_source call FUNC(getHooks));
    }];
    #endif
}] call CBA_fnc_addEventHandler;
