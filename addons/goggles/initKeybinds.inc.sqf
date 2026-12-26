["ACE3 Common", QGVAR(wipeGlasses), localize LSTRING(WipeGlasses), {
    // Conditions: specific
    if !(call FUNC(canWipeGlasses)) exitWith {false};

    call FUNC(clearGlasses);

    true
},
{false},
[20, [true, true, false]], false] call CBA_fnc_addKeybind;
