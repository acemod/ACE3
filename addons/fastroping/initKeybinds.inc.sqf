// Keybinds
[["ACE3 Vehicles", LSTRING(setting_categoryMenu_displayName)], QGVAR(fastRope), localize LSTRING(Interaction_fastRope), {
    if (isNull objectParent ACE_player) exitWith {false};
    if !([ACE_player, vehicle ACE_player, []] call EFUNC(common,canInteractWith)) exitWith {false};
    if ([ACE_player, vehicle ACE_player] call FUNC(canFastRope)) then {
        [ACE_player, vehicle ACE_player] call FUNC(fastRope);
        true
    } else {
        false
    };
}, ""] call CBA_fnc_addKeybind;

[["ACE3 Vehicles", LSTRING(setting_categoryMenu_displayName)], QGVAR(cutRopes), localize LSTRING(Interaction_cutRopes), {
    if (isNull objectParent ACE_player) exitWith {false};
    if !([ACE_player, vehicle ACE_player, []] call EFUNC(common,canInteractWith)) exitWith {false};
    if ([vehicle ACE_player] call FUNC(canCutRopes)) then {
        [vehicle ACE_player] call FUNC(cutRopes);
        true
    } else {
        false
    };
}, {false}] call CBA_fnc_addKeybind;
