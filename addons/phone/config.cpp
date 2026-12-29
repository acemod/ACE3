#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {QGVAR(moduleNumber), QGVAR(moduleMessage), QGVAR(moduleContact), QGVAR(moduleCall), QGVAR(moduleObject), QGVAR(moduleReception)};
        weapons[] = {"ACE_Phone"};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"ace_explosives", "ace_interaction"};
        author = ECSTRING(common,ACETeam);
        authors[] = {"OverlordZorn"};
        url = ECSTRING(main,URL);
        VERSION_CONFIG;
    };
};

#include "ACE_Phone_Apps.hpp"
#include "ACE_Phone_Ringtones.hpp"
#include "Cfg3DEN.hpp"
#include "CfgEventHandlers.hpp"
#include "CfgVehicles.hpp"
#include "CfgWeapons.hpp"
#include "gui.hpp"
