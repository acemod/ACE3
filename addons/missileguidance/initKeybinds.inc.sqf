[["ACE3 Weapons", LSTRING(Title)], QGVAR(cycleFireMode), LLSTRING(CycleFireMode), {
    [] call FUNC(cycleAttackProfileKeyDown)
}, {
}, [DIK_TAB, [false, true, false]], false] call CBA_fnc_addKeybind;  //Ctrl+Tab Key

{
    _y params ["", "", "_defaultBind", "_displayName"];
    private _name = format [QGVAR(%1), _x];
    [["ACE3 Weapons", LSTRING(Title)], _name, _displayName,
        compile format ['["%1", "down"] call FUNC(keybind_pressed)', _x],
        compile format ['["%1", "up"] call FUNC(keybind_pressed)', _x],
        _defaultBind
    ] call CBA_fnc_addKeybind;
} forEach GVAR(keybinds);
