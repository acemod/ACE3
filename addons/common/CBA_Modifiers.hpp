// Sources can be added in config or with CBA_fnc_addModifier, requires a CBA version with CBA_fnc_getModifier
class CBA_Modifiers {
    class GVAR(swayBaseline) { // Highest baseline counts
        operation = "max";
        default = 1;
        class Sources {};
    };
    class GVAR(swayMultiplier) {
        operation = "product";
        default = 1;
        class Sources {};
    };
};
