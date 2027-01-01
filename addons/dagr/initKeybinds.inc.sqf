
[["ACE3 Equipment", LSTRING(Name)], QGVAR(MenuKey), localize LSTRING(ConfigureDAGR),
{
    // Conditions: canInteract
    if !([ACE_player, objNull, ["notOnMap", "isNotInside", "isNotSitting"]] call EFUNC(common,canInteractWith)) exitWith {false};
    if !([ACE_player, "ACE_DAGR"] call EFUNC(common,hasItem)) exitWith {false};

    // Statement
    if (!GVAR(menuRun)) then {
        [] call FUNC(menuInit);
    } else {
        GVAR(PWR) = true; // Simulate pressing the power button
    };
    true
},
{false},
[0, [false, true, false]], false] call CBA_fnc_addKeybind;  // (empty default key)

[["ACE3 Equipment", LSTRING(Name)], QGVAR(ToggleKey), localize LSTRING(ToggleDAGR),
{
    // Conditions: canInteract
    if !([ACE_player, objNull, ["notOnMap", "isNotInside", "isNotSitting"]] call EFUNC(common,canInteractWith)) exitWith {false};
    if !([ACE_player, "ACE_DAGR"] call EFUNC(common,hasItem)) exitWith {false};

    // Statement
    [] call FUNC(toggleOverlay);
    true
},
{false},
[0, [false, false, false]], false] call CBA_fnc_addKeybind;  // (empty default key)
