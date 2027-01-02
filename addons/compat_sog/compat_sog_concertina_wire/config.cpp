#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
          "loadorder_f_vietnam",
          "ace_concertina_wire"
        };
        skipWhenMissingDependencies = 1;
        author = ECSTRING(common,ACETeam);
        authors[] = {"johnb43"};
        url = ECSTRING(main,URL);
        VERSION_CONFIG;
    };
};

class Extended_Init_EventHandlers {
    class Land_vn_razorwire_f {
        class SUBADDON {
            init = QUOTE(call EFUNC(concertina_wire,handleInit));
        };
    };
};

class CfgVehicles {
    class Land_vn_wall_base;
    class Land_vn_razorwire_f: Land_vn_wall_base {
        XEH_ENABLED;
    };
};
