["ACE3 Common", QXGVAR(toggle), [LLSTRING(KeybindName), LLSTRING(KeybindDescription)], "", {
    if (!XGVAR(enabled)) exitWith {
        if (GVAR(isLowered)) then {
            call FUNC(restoreVolume);
        };
    };

    if (GVAR(isLowered)) then {
        call FUNC(restoreVolume);
    } else {
        call FUNC(lowerVolume);
    };

    false
}] call CBA_fnc_addKeybind;
