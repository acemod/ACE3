#include "script_component.hpp"

if (!hasInterface) exitWith {};

//Add deviceKey entry:
private _conditonCode = {
    ([ACE_player, "ACE_DAGR"] call EFUNC(common,hasItem));
};
private _toggleCode = {
    // Conditions: canInteract
    if !([ACE_player, objNull, ["notOnMap", "isNotInside", "isNotSitting"]] call EFUNC(common,canInteractWith)) exitWith {false};

    // Statement
    [] call FUNC(toggleOverlay);
    if (!GVAR(run)) then {
        [] call FUNC(menuInit);
    };
};
private _closeCode = {
    // Statement
    if (GVAR(run)) then {
        //If display is open, close it:
        [] call FUNC(toggleOverlay);
    };
    if (dialog && GVAR(menuRun)) then {
        //If dialog is open, close it:
        GVAR(menuRun) = false;
        closeDialog 0;
    };
};
["DAGR", QPATHTOF(UI\DAGR_Icon.paa), _conditonCode, _toggleCode, _closeCode] call EFUNC(common,deviceKeyRegisterNew);

GVAR(outputPFH) = -1;

GVAR(run) = false;
GVAR(hidden) = true;
GVAR(menuRun) = false;
GVAR(useDegrees) = true;
GVAR(updateInterval) = 0.5;

GVAR(numWaypoints) = 0;
GVAR(wpString0) = "";
GVAR(wpString1) = "";
GVAR(wpString2) = "";
GVAR(wpString3) = "";
GVAR(wpString4) = "";
GVAR(wp0) = 0;
GVAR(wp1) = 0;
GVAR(wp2) = 0;
GVAR(wp3) = 0;
GVAR(wp4) = 0;

GVAR(displaySelection) = "DATA";

GVAR(vectorConnected) = false;
GVAR(noVectorData) = true;
GVAR(vectorGrid) = "00000000";

[QEGVAR(vector,rangefinderData), LINKFUNC(handleRangeFinderData)] call CBA_fnc_addEventHandler;
