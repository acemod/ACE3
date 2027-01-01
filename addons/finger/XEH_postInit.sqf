#include "script_component.hpp"

if (!hasInterface) exitWith {};

["CBA_settingsInitialized", {
    //If not enabled, dont't bother adding eventhandler
    TRACE_1("CBA_settingsInitialized eh",GVAR(enabled));
    if (!GVAR(enabled)) exitWith {};

    GVAR(lastFPTime) = -1;
    GVAR(fingersHash) = createHashMap;
    GVAR(pfeh_id) = -1;

    [QGVAR(fingered), LINKFUNC(incomingFinger)] call CBA_fnc_addEventHandler;
}] call CBA_fnc_addEventHandler;
