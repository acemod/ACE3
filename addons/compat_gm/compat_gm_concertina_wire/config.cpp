#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "gm_objects_fortification",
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
    class land_gm_barbedwire_01 {
        class SUBADDON {
            init = QUOTE(call EFUNC(concertina_wire,handleInit));
        };
    };
    class land_gm_barbedwire_02 {
        class SUBADDON {
            init = QUOTE(call EFUNC(concertina_wire,handleInit));
        };
    };
};

class CfgVehicles {
    class gm_object_fortification_base;
    class land_gm_barbedwire_01: gm_object_fortification_base {
        XEH_ENABLED;
    };
    class land_gm_barbedwire_02: gm_object_fortification_base {
        XEH_ENABLED;
    };
};
