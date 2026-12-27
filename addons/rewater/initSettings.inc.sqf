private _category = [ELSTRING(main,Category_Logistics), LSTRING(DisplayName)];

[
    QGVAR(enabled),
    "CHECKBOX",
    ELSTRING(common,Enabled),
    _category,
    true,
    1,
    {[QGVAR(enabled), _this] call EFUNC(common,cbaSettings_settingChanged)},
    true // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(rate),
    "SLIDER",
    [LSTRING(rate_DisplayName), LSTRING(rate_Description)],
    _category,
    [0, 250, 20, 1], // [min, max, default value, trailing decimals (-1 for whole numbers only)]
    true // isGlobal
] call CBA_fnc_addSetting;

[
    QGVAR(hoseLength),
    "SLIDER",
    LSTRING(hoseLength_DisplayName),
    _category,
    [0, 50, 12, 1], // [min, max, default value, trailing decimals (-1 for whole numbers only)]
    true // isGlobal
] call CBA_fnc_addSetting;

[
    QGVAR(progressDuration),
    "TIME",
    [LSTRING(progressDuration_DisplayName), LSTRING(progressDuration_Description)],
    _category,
    [0, 10, 2], // [min, max, default value]
    true // isGlobal
] call CBA_fnc_addSetting;
