// Add keybinds
["ACE3 Common", QGVAR(showNameTags), localize LSTRING(ShowNames),
{
    // Conditions: canInteract
    if !([ACE_player, objNull, []] call EFUNC(common,canInteractWith)) exitWith {false};

    // Statement
    GVAR(showNamesTime) = CBA_missionTime;
    // Return false so it doesn't block other actions
    false
},
{false},
[29, [false, false, false]], false] call CBA_fnc_addKeybind; //LeftControl Key
