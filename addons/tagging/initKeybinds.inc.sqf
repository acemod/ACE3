// Keybind
["ACE3 Equipment", QGVAR(quickTag), localize LSTRING(QuickTag), {
    // Conditions
    if !(ACE_player call FUNC(checkTaggable)) exitWith {false};

    // Statement
    ACE_player call FUNC(quickTag);
    true
}, {false}, [0, [false, false, false]], false] call CBA_fnc_addKeybind; // Unbound
