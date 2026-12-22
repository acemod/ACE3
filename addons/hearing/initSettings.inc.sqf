private _category = format ["ACE %1", LLSTRING(Module_DisplayName)];

[
    QGVAR(enableCombatDeafness),
    "CHECKBOX",
    [LSTRING(EnableCombatDeafness_DisplayName), LSTRING(EnableCombatDeafness_Description)],
    _category,
    true,
    1,
    {[QGVAR(enableCombatDeafness), _this] call EFUNC(common,cbaSettings_settingChanged)},
    true // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(alwaysAllowEarplugs),
    "CHECKBOX",
    [LSTRING(alwaysAllowEarplugs_DisplayName), LSTRING(alwaysAllowEarplugs_Description)],
    _category,
    false,
    1,
    {[QGVAR(alwaysAllowEarplugs), _this] call EFUNC(common,cbaSettings_settingChanged)},
    true // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(explosionDeafnessCoefficient),
    "SLIDER",
    [LSTRING(explosionDeafnessCoefficient_DisplayName), LSTRING(explosionDeafnessCoefficient_Description)],
    _category,
    [0, 5, 1, 2],
    1
] call CBA_fnc_addSetting;

[
    QGVAR(earplugsVolume),
    "SLIDER",
    [LSTRING(earplugsVolume_DisplayName), LSTRING(earplugsVolume_Description)],
    _category,
    [0, 1, 0.5, 1],
    1
] call CBA_fnc_addSetting;

[
    QGVAR(voiceAttenuation),
    "SLIDER",
    [LSTRING(voiceAttenuation_DisplayName), LSTRING(voiceAttenuation_Description)],
    _category,
    [0, 1, 1, 0, true],
    1
] call CBA_fnc_addSetting;

[
    QGVAR(unconsciousnessVolume),
    "SLIDER",
    [LSTRING(unconsciousnessVolume_DisplayName), LSTRING(unconsciousnessVolume_Description)],
    _category,
    [0, 1, 0.4, 1],
    1
] call CBA_fnc_addSetting;

[
    QGVAR(disableEarRinging),
    "CHECKBOX",
    [LSTRING(DisableEarRinging_DisplayName), LSTRING(DisableEarRinging_Description)],
    _category,
    false,
    2
] call CBA_fnc_addSetting;

[
    QGVAR(enabledForZeusUnits),
    "CHECKBOX",
    [LSTRING(enabledForZeusUnits_DisplayName), LSTRING(enabledForZeusUnits_Description)],
    _category,
    true,
    1
] call CBA_fnc_addSetting;

[
    QGVAR(autoAddEarplugsToUnits),
    "LIST",
    [LSTRING(autoAddEarplugsToUnits_DisplayName), LSTRING(autoAddEarplugsToUnits_Description)],
    _category,
    [[0, 1, 2], [ELSTRING(common,Disabled), LSTRING(heavyWeaponUnits), ELSTRING(common,Enabled)], 1],
    1
] call CBA_fnc_addSetting;

[
    QGVAR(enableNoiseDucking),
    "CHECKBOX",
    [LSTRING(EnableNoiseDucking_DisplayName), LSTRING(EnableNoiseDucking_Description)],
    _category,
    true
] call CBA_fnc_addSetting;
