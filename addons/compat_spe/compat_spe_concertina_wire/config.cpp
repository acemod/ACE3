#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "WW2_SPE_Core_c_ZZZ_LastLoaded_c",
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
    class Land_SPE_BarbedWire_01 {
        class SUBADDON {
            init = QUOTE(call EFUNC(concertina_wire,handleInit));
        };
    };
    class Land_SPE_BarbedWire_02 {
        class SUBADDON {
            init = QUOTE(call EFUNC(concertina_wire,handleInit));
        };
    };
    class Land_SPE_BarbedWire_03 {
        class SUBADDON {
            init = QUOTE(call EFUNC(concertina_wire,handleInit));
        };
    };
    class Land_SPE_BarbedWire_04 {
        class SUBADDON {
            init = QUOTE(call EFUNC(concertina_wire,handleInit));
        };
    };
};

class CfgVehicles {
    class SPE_fortifications_base;
    class Land_SPE_BarbedWire_01: SPE_fortifications_base {
        XEH_ENABLED;
    };
    class Land_SPE_BarbedWire_02: SPE_fortifications_base {
        XEH_ENABLED;
    };
    class Land_SPE_BarbedWire_03: SPE_fortifications_base {
        XEH_ENABLED;
    };
    class Land_SPE_BarbedWire_04: SPE_fortifications_base {
        XEH_ENABLED;
    };
};
