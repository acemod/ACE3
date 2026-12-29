#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sets up the display of the phone.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_display] call ace_phone_fnc_onLoad
 *
 * Public: No
 */

params ["_display"];

uiNamespace setVariable [QGVAR(display), _display];
GVAR(mouse) = [false, -1];

{
    _x params ["_key", "_diks"];

    // Not a "ButtonClick", because that would also be triggered by enter
    private _ctrlKey = _display displayCtrl (IDC_KEYS + _forEachIndex);
    _ctrlKey ctrlAddEventHandler ["MouseButtonDown", {[_this select 0, _this select 1, false] call FUNC(onMouseDown)}];
    // The second of two fast clicks
    _ctrlKey ctrlAddEventHandler ["MouseButtonDblClick", {[_this select 0, _this select 1, true] call FUNC(onMouseDown)}];
    _ctrlKey ctrlAddEventHandler ["MouseButtonUp", {call FUNC(onMouseUp)}];

    private _name = switch (_key) do {
        case "select": {LLSTRING(Select)};
        case "clear": {LLSTRING(Key_Clear)};
        case "call": {LLSTRING(Key_Call)};
        case "end": {LLSTRING(Key_End_Tooltip)};
        case "up": {LLSTRING(Key_Up)};
        case "down": {LLSTRING(Key_Down)};
        default {_key};
    };

    // Names of the keyboard keys are returned with quotation marks
    private _keyNames = (_diks apply {(keyName _x) trim ["""", 0]}) joinString " / ";
    _ctrlKey ctrlSetTooltip format ["%1: %2", _name, _keyNames];

    private _ctrlGlow = _display displayCtrl (IDC_KEYS_GLOW + _forEachIndex);
    _ctrlGlow ctrlSetFade 1;
    _ctrlGlow ctrlCommit 0;
} forEach GVAR(keys);

_display displayAddEventHandler ["KeyDown", {call FUNC(onKeyDown)}];
_display displayAddEventHandler ["KeyUp", {
    params ["", "_dik"];

    if (_dik in GVAR(keysDown)) then {
        GVAR(keysDown) = GVAR(keysDown) - [_dik];
        [_dik] call FUNC(releaseKey);
    };

    _dik in GVAR(keyboard)
}];

_display displayAddEventHandler ["Char", {call FUNC(onChar)}];
// The mouse could have left the key in the meantime
_display displayAddEventHandler ["MouseButtonUp", {call FUNC(onMouseUp)}];

call FUNC(updateDisplay);

// Clock
[{
    params ["_display", "_pfhID"];

    if (isNull _display) exitWith {
        _pfhID call CBA_fnc_removePerFrameHandler;
    };

    call FUNC(updateDisplay);
}, 0.5, _display] call CBA_fnc_addPerFrameHandler;
