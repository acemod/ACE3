#include "\a3\ui_f\hpp\defineDIKCodes.inc"

["ACE3 Equipment", QGVAR(range), [format ["MILR - %1", localize "str_a3_rscdisplayarsenal_stat_range"]], {
    ["range", true] call FUNC(keyPress);
}, {
    ["range", false] call FUNC(keyPress);
}, [DIK_TAB, [false, false, false]], false, 0] call CBA_fnc_addKeybind;
