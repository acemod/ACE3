#include "\a3\ui_f\hpp\defineDIKCodes.inc"

["ACE3 Common", QGVAR(hideHud), localize LSTRING(hideHud), {
    GVAR(hideHud) = !(missionNamespace getVariable [QGVAR(hideHud), false]);
    [QGVAR(hideHud), [GVAR(hideHud)]] call CBA_fnc_localEvent;

    private _mask = [];
    if (GVAR(hideHud)) then { _mask resize [10, false] };
    [QGVAR(hideHud), _mask] call EFUNC(common,showHud);

    if (missionNamespace getVariable [QGVAR(hideHud_hideChat), true]) then {
        showChat !GVAR(hideHud);
    };

    if (!isNil "diwako_dui_main_toggled_off") then {
        diwako_dui_main_toggled_off = GVAR(hideHud); // ref https://github.com/diwako/diwako_dui/wiki/Hiding-DUI-for-cutscenes
    };
    true
},
{false},
[DIK_F12, [false, true, false]], false] call CBA_fnc_addKeybind; // ctrl+f12
