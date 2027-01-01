#include "\a3\ui_f\hpp\defineDIKCodes.inc"

[["ACE3 Vehicles", LSTRING(displayName)], QGVAR(observe), [format ["%1 - %2", LLSTRING(displayName), LLSTRING(observe)], LLSTRING(observe_description)],
{
    [false] call FUNC(keyDown)
}, {
    false
}, [DIK_Q, [false, false, false]]] call CBA_fnc_addKeybind;

[["ACE3 Vehicles", LSTRING(displayName)], QGVAR(override), [format ["%1 - %2", LLSTRING(displayName), LLSTRING(override)], LLSTRING(override_description)],
{
    [true] call FUNC(keyDown)
}, {
    false
}, [DIK_E, [false, false, false]]] call CBA_fnc_addKeybind;
