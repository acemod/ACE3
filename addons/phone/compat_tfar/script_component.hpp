#define SUBCOMPONENT tfar
#define SUBCOMPONENT_BEAUTIFIED TFAR
#include "..\script_component.hpp"

// The functions are in the folder of this subaddon
#undef PREP
#define PREP(fncName) [QPATHTOF(compat_tfar\functions\DOUBLES(fnc,fncName).sqf), QFUNC(fncName)] call CBA_fnc_compileFunction

// Channel of the intercom during calls. It only has to differ from those of real vehicles
#define INTERCOM_SLOT 100

// In seconds, the players can enter and leave vehicles during the call
#define UPDATE_INTERVAL 0.5
