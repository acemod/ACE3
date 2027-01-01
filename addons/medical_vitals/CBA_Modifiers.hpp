// Sources can be added in config or with CBA_fnc_addModifier, requires a CBA version with CBA_fnc_getModifier
class CBA_Modifiers {
    class GVAR(spo2) { // Effectiveness of breathing, 1 is no effect, 0 is completely blocked
        operation = "product";
        default = 1;
        class Sources {};
    };
};
