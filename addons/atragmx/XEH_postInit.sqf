#include "script_component.hpp"

if (!hasInterface) exitWith {};

//Add deviceKey entry:
private _conditonCode = {
    [] call FUNC(can_show);
};
private _toggleCode = {
    // Conditions: canInteract
    if !([ACE_player, objNull, ["notOnMap", "isNotInside", "isNotSitting"]] call EFUNC(common,canInteractWith)) exitWith {};
    if (GVAR(active)) exitWith {
        closeDialog 0;
    };
    // Statement
    [] call FUNC(create_dialog);
};
private _closeCode = {
    if (GVAR(active)) exitWith {
        closeDialog 0;
    };
};
[(localize LSTRING(Name)), QPATHTOF(UI\ATRAG_Icon.paa), _conditonCode, _toggleCode, _closeCode] call EFUNC(common,deviceKeyRegisterNew);

GVAR(active) = false;
GVAR(initialised) = false;

[QEGVAR(vector,rangefinderData), LINKFUNC(sord)] call CBA_fnc_addEventHandler;
