#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#include "initSettings.inc.sqf"

GVAR(fullRepairActive) = false;
GVAR(fullRepairRequestID) = 0;
GVAR(fullRepairAssignment) = [];

ADDON = true;
