#include "script_component.hpp"

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

GVAR(tfarLink) = []; // Current call: ID of the phone's link, own unit, other unit
GVAR(tfarVariables) = createHashMap; // Changed variables of TFAR: key -> [object, name, own value, [previous value]]
GVAR(tfarPfhID) = -1;
