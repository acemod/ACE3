// Mode keybinds:
[["ACE3 Equipment", LSTRING(itemName)], QGVAR(previousMode), LLSTRING(previousMode), {
    private _newMode = GVAR(currentApplicationPage) - 1;
    if (_newMode < APP_MODE_INFODISPLAY) then {
        _newMode = APP_MODE_SETUP;
    };
    [_newMode] call FUNC(saveCurrentAndSetNewMode);
}, ""] call CBA_fnc_addKeybind;

[["ACE3 Equipment", LSTRING(itemName)], QGVAR(nextMode), LLSTRING(nextMode), {
    private _newMode = GVAR(currentApplicationPage) + 1;
    if (_newMode > APP_MODE_SETUP) then {
        _newMode = APP_MODE_INFODISPLAY;
    };
    [_newMode] call FUNC(saveCurrentAndSetNewMode);
}, ""] call CBA_fnc_addKeybind;
