[
    QGVAR(customItems),
    "EDITBOX",
    [LSTRING(CustomItems_DisplayName), LSTRING(CustomItems_Description)],
    format ["ACE %1", LLSTRING(DisplayName)],
    "[]",
    1,
    {
        GVAR(customLevels) = _this call FUNC(parseCustomItems);
        GVAR(itemCache) = createHashMap;

        // Player is only set once settings are initialized and the first update was done
        if (!isNull GVAR(player)) then {
            [GVAR(player)] call FUNC(updatePlayerProtection);
        };
    }
] call CBA_fnc_addSetting;
