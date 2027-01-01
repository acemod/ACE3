[
    QGVAR(audibleToOthers),
    "CHECKBOX",
    [LSTRING(AudibleToOthers_DisplayName), LSTRING(AudibleToOthers_Description)],
    [LELSTRING(common,ACEKeybindCategoryEquipment), LLSTRING(DisplayName)],
    true,
    1
] call CBA_fnc_addSetting;
