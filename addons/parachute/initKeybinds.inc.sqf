["ACE3 Equipment", QGVAR(showAltimeter), localize LSTRING(showAltimeter), {
    // Conditions: canInteract
    if (
        !([ACE_player, objNull, ["isNotEscorting", "isNotInside"]] call EFUNC(common,canInteractWith)) ||
        {!('ACE_Altimeter' in assignedItems ACE_player)}
    ) exitWith { false };

    if !(GETMVAR(GVAR(AltimeterActive),false)) then {
        [ACE_player] call FUNC(showAltimeter);
    } else {
        call FUNC(hideAltimeter);
    };

    true
}, {false}, [24, [false, false, false]], false] call CBA_fnc_addKeybind;
