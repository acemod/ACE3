class Extended_PreStart_EventHandlers {
    class ADDON {
        init = QUOTE(call COMPILE_SCRIPT(XEH_preStart));
    };
};

class Extended_PreInit_EventHandlers {
    class ADDON {
        init = QUOTE(call COMPILE_SCRIPT(XEH_preInit));
    };
};

class Extended_PostInit_EventHandlers {
    class ADDON {
        init = QUOTE(call COMPILE_SCRIPT(XEH_postInit));
    };
};

class Extended_Init_EventHandlers {
    class ACE_ConcertinaWireCoil {
        class ADDON {
            init = QUOTE(call DEFUNC(dragging,initObject));
        };
    };
    class ACE_ConcertinaWire {
        class ADDON {
            init = QUOTE(call FUNC(handleInit));
        };
    };
    class Land_Razorwire_F {
        class ADDON {
            init = QUOTE(call FUNC(handleInit));
        };
    };
};
