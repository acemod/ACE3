#include "script_component.hpp"

[
    QGVAR(crowsRange), "SLIDER",
    [ELSTRING(compat_crows_ew,PhoneRange_DisplayName), ELSTRING(compat_crows_ew,PhoneRange_Description)],
    [LELSTRING(common,ACEKeybindCategoryEquipment), LLSTRING(DisplayName)],
    [0, 10000, 3000, 0],
    true, // isGlobal
    {[QGVAR(crowsRange), _this] call EFUNC(common,cbaSettings_settingChanged)}
] call CBA_fnc_addSetting;
