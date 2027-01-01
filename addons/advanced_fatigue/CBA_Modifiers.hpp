// Sources can be added in config or with CBA_fnc_addModifier, requires a CBA version with CBA_fnc_getModifier
class CBA_Modifiers {
    class ADDON { // Duty factor of the player
        operation = "product";
        default = 1;
        class Sources {};
    };
};
