#define SUBCOMPONENT acre2
#define SUBCOMPONENT_BEAUTIFIED ACRE2
#include "..\script_component.hpp"

// The functions are in the folder of this subaddon
#undef PREP
#define PREP(fncName) [QPATHTOF(compat_acre2\functions\DOUBLES(fnc,fncName).sqf), QFUNC(fncName)] call CBA_fnc_compileFunction
