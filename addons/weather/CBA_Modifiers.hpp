// Sources can be added in config or with CBA_fnc_addModifier, requires a CBA version with CBA_fnc_getModifier
class CBA_Modifiers {
    class GVAR(temperature) { // Temperature shift in degrees Celsius, only used on the server
        operation = "sum";
        default = 0;
        class Sources {};
    };
};
