// by esteldunedain
#include "script_component.hpp"

if (!hasInterface) exitWith {};

// Register fire event handler
["ace_firedPlayer", LINKFUNC(throwGrenade)] call CBA_fnc_addEventHandler;
