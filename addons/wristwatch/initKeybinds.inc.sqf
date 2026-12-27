["ACE3 Equipment", QGVAR(toggleOverlay), LLSTRING(ToggleOverlay), {
    // Conditions: canInteract
    if !([ACE_player, objNull, ["isNotEscorting", "isNotInside", "isNotSitting", "isNotSwimming"]] call EFUNC(common,canInteractWith)) exitWith {false};
    if !(call FUNC(canShow)) exitWith {false};

    call FUNC(toggleOverlay);

    true
}, {false}, [DIK_O, [false, false, false]], false] call CBA_fnc_addKeybind; // O, like the vanilla watch

["ACE3 Equipment", QGVAR(open), LLSTRING(Open), {
    // Conditions: canInteract
    if !([ACE_player, objNull, ["isNotInside", "isNotSitting", "isNotSwimming"]] call EFUNC(common,canInteractWith)) exitWith {false};
    if !(call FUNC(canShow)) exitWith {false};

    call FUNC(openDialog);

    true
}, {false}, [DIK_O, [false, true, false]], false] call CBA_fnc_addKeybind; // Ctrl + O

["ACE3 Equipment", QGVAR(silence), LLSTRING(Silence), {
    if !(call FUNC(canShow)) exitWith {false};

    // Only uses up the key while the watch rings
    call FUNC(silence)
}, {false}, [0, [false, false, false]], false] call CBA_fnc_addKeybind; // Unbound
