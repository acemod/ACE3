private _category = [format ["ACE %1", LLSTRING(Module_DisplayName)]];

[
    QGVAR(enabled), "CHECKBOX",
    [LSTRING(enabled_DisplayName), LSTRING(enabled_Description)],
    _category,
    true, // default value
    true, // isGlobal
    {[QGVAR(enabled), _this] call EFUNC(common,cbaSettings_settingChanged)},
    true // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(updateInterval), "SLIDER",
    [LSTRING(updateInterval_DisplayName), LSTRING(updateInterval_Description)],
    _category,
    [0,300,60,0], // [min, max, default value, trailing decimals (-1 for whole numbers only)]
    true, // isGlobal
    {[QGVAR(updateInterval), _this] call EFUNC(common,cbaSettings_settingChanged)},
    true // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(windSimulation), "CHECKBOX",
    [LSTRING(windSimulation_DisplayName), LSTRING(windSimulation_Description)],
    _category,
    true, // default value
    true, // isGlobal
    {[QGVAR(windSimulation), _this] call EFUNC(common,cbaSettings_settingChanged)},
    true // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(showCheckAirTemperature), "CHECKBOX",
    [LSTRING(showCheckAirTemperature_DisplayName), LELSTRING(common,showActionInSelfInteraction)],
    _category,
    true // default value
] call CBA_fnc_addSetting;

[
    QGVAR(breathEffect), "CHECKBOX",
    [LSTRING(breathEffect_DisplayName), LSTRING(breathEffect_Description)],
    _category,
    true, // default value
    false, // isGlobal
    {}, // function that will be executed once on mission start and every time the setting is changed
    true // needs mission restart, not running at all if it's disabled for everyone
] call CBA_fnc_addSetting;

[
    QGVAR(breathEffectDistance), "SLIDER",
    [LSTRING(breathEffectDistance_DisplayName), LSTRING(breathEffectDistance_Description)],
    _category,
    [5, 100, 50, 0] // [min, max, default value, trailing decimals]
] call CBA_fnc_addSetting;

[
    QGVAR(breathEffectFirstPerson), "SLIDER",
    [LSTRING(breathEffectFirstPerson_DisplayName), LSTRING(breathEffectFirstPerson_Description)],
    _category,
    [0, 1, 0.2, 0, true] // [min, max, default value, trailing decimals, is percentage]
] call CBA_fnc_addSetting;

[
    QGVAR(breathEffectAiming), "CHECKBOX",
    [LSTRING(breathEffectAiming_DisplayName), LSTRING(breathEffectAiming_Description)],
    _category,
    true // default value
] call CBA_fnc_addSetting;
