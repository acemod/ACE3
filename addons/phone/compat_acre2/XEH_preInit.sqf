#include "script_component.hpp"

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

GVAR(acre2Links) = createHashMap; // Server: ID of the phone's link -> ID of the voice link in ACRE2
