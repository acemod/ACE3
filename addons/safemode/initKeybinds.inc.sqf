#include "\a3\ui_f\hpp\defineDIKCodes.inc"

[["ACE3 Weapons", LSTRING(SafeMode)], QGVAR(safeMode), LLSTRING(SafeModeToggle), {
    // Conditions: canInteract
    if !([ACE_player, objNull, ["isNotEscorting", "isNotInside", "isNotSwimming"]] call EFUNC(common,canInteractWith)) exitWith {false};

    (weaponState ACE_player) params ["_currentWeapon", "_currentMuzzle"];

    // Conditions: specific
    if !(ACE_player call CBA_fnc_canUseWeapon && {_currentWeapon != ""} && {_currentWeapon != binocular ACE_player}) exitWith {false};

    // Statement: Toggle weapon safety
    [ACE_player, _currentWeapon, _currentMuzzle] call FUNC(lockSafety);

    true
}, {false}, [DIK_GRAVE, [false, true, false]], false] call CBA_fnc_addKeybind;

[["ACE3 Weapons", LSTRING(SafeMode)], QGVAR(safeModeUnlock), LLSTRING(TakeOffSafety), {
    // Conditions: canInteract
    if !([ACE_player, objNull, ["isNotEscorting", "isNotInside", "isNotSwimming"]] call EFUNC(common,canInteractWith)) exitWith {false};

    (weaponState ACE_player) params ["_currentWeapon", "_currentMuzzle"];

    // Conditions: specific
    if !(ACE_player call CBA_fnc_canUseWeapon && {_currentWeapon != ""} && {_currentWeapon != binocular ACE_player}) exitWith {false};

    // Statement: Unlock weapon safety
    [ACE_player, _currentWeapon, _currentMuzzle, true, true] call FUNC(lockSafety);
}, {}] call CBA_fnc_addKeybind;
