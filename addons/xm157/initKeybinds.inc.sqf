#include "\a3\ui_f\hpp\defineDIKCodes.inc"

// Add Keybinds
[["ACE3 Equipment", "XM157"], QGVAR(range), [format ["XM157 - %1", localize "str_a3_rscdisplayarsenal_stat_range"]], {
    ["range", true] call FUNC(keyPress);
}, {
    ["range", false] call FUNC(keyPress);
}, [DIK_TAB, [false, false, false]], false, 0] call CBA_fnc_addKeybind;

[["ACE3 Equipment", "XM157"], QGVAR(left), [format ["XM157 - %1", localize "str_a3_left"]], {
    ["right", true] call FUNC(keyPress);
}, {
    ["right", false] call FUNC(keyPress);
}, [DIK_END, [false, false, false]], false, 0] call CBA_fnc_addKeybind;

[["ACE3 Equipment", "XM157"], QGVAR(right), [format ["XM157 - %1", localize "str_a3_right"]], {
    ["left", true] call FUNC(keyPress);
}, {
    ["left", false] call FUNC(keyPress);
}, [DIK_DELETE, [false, false, false]], false, 0] call CBA_fnc_addKeybind;

[["ACE3 Equipment", "XM157"], QGVAR(up), [format ["XM157 - %1", localize "str_a3_rscattributetargetstate_up"]], {
    ["up", true] call FUNC(keyPress);
}, {
    ["up", false] call FUNC(keyPress);
}, [DIK_PGUP, [false, false, false]], false, 0] call CBA_fnc_addKeybind;

[["ACE3 Equipment", "XM157"], QGVAR(down), [format ["XM157 - %1", localize "str_a3_rscattributetargetstate_down"]], {
    ["down", true] call FUNC(keyPress);
}, {
    ["down", false] call FUNC(keyPress);
}, [DIK_PGDN, [false, false, false]], false, 0] call CBA_fnc_addKeybind;
