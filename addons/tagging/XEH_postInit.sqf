// by esteldunedain
#include "script_component.hpp"

if (hasInterface) then {
    // Compile and cache config tags
    call FUNC(compileConfigTags);

    // Scripted tag adding EH
    [QGVAR(applyCustomTag), LINKFUNC(applyCustomTag)] call CBA_fnc_addEventHandler;

};

if (!isServer) exitWith {};

GVAR(testingThread) = false;
GVAR(tagsToTest) = [];

[QGVAR(createTag), LINKFUNC(createTag)] call CBA_fnc_addEventHandler;
