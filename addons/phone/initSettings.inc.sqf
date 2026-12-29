private _category = [LELSTRING(common,ACEKeybindCategoryEquipment), LLSTRING(DisplayName)];

[
    QGVAR(numberMode), "LIST",
    [LSTRING(NumberMode_DisplayName), LSTRING(NumberMode_Description)],
    _category,
    [
        [NUMBER_MODE_PERSONAL, NUMBER_MODE_RANDOM],
        [LSTRING(NumberMode_Personal), LSTRING(NumberMode_Random)],
        0
    ],
    true, // isGlobal
    {[QGVAR(numberMode), _this] call EFUNC(common,cbaSettings_settingChanged)},
    true // Needs mission restart
] call CBA_fnc_addSetting;

[
    QGVAR(messageLength), "SLIDER",
    [LSTRING(MessageLength_DisplayName), LSTRING(MessageLength_Description)],
    _category,
    [20, 500, 160, -1], // Whole numbers
    true, // isGlobal
    {[QGVAR(messageLength), _this] call EFUNC(common,cbaSettings_settingChanged)}
] call CBA_fnc_addSetting;

[
    QGVAR(deliveryTime), "SLIDER",
    [LSTRING(DeliveryTime_DisplayName), LSTRING(DeliveryTime_Description)],
    _category,
    [0, 60, 5, -1],
    true, // isGlobal
    {[QGVAR(deliveryTime), _this] call EFUNC(common,cbaSettings_settingChanged)}
] call CBA_fnc_addSetting;

[
    QGVAR(deliveryReports), "CHECKBOX",
    [LSTRING(DeliveryReports_DisplayName), LSTRING(DeliveryReports_Description)],
    _category,
    true,
    true, // isGlobal
    {[QGVAR(deliveryReports), _this] call EFUNC(common,cbaSettings_settingChanged)}
] call CBA_fnc_addSetting;

[
    QGVAR(pingInterval), "SLIDER",
    [LSTRING(PingInterval_DisplayName), LSTRING(PingInterval_Description)],
    _category,
    [0, 60, 5, -1],
    true, // isGlobal
    {[QGVAR(pingInterval), _this] call EFUNC(common,cbaSettings_settingChanged)}
] call CBA_fnc_addSetting;

[
    QGVAR(directInput), "CHECKBOX",
    [LSTRING(DirectInput_DisplayName), LSTRING(DirectInput_Description)],
    _category,
    false,
    false, // isGlobal
    {[QGVAR(directInput), _this] call EFUNC(common,cbaSettings_settingChanged)}
] call CBA_fnc_addSetting;

[
    QGVAR(numpadLayout), "LIST",
    [LSTRING(NumpadLayout_DisplayName), LSTRING(NumpadLayout_Description)],
    _category,
    [
        [NUMPAD_DIGITS, NUMPAD_POSITION],
        [LSTRING(NumpadLayout_Digits), LSTRING(NumpadLayout_Position)],
        0
    ],
    false, // isGlobal
    {[QGVAR(numpadLayout), _this] call EFUNC(common,cbaSettings_settingChanged)}
] call CBA_fnc_addSetting;
