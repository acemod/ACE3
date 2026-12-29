#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Writes the digit of a key instead of the character if the key is held down.
 * Up and down change the volume on the start screen.
 * Any other key press and releasing the key increase the hold ID.
 *
 * Arguments:
 * 0: Key <STRING>
 * 1: DIK code or INPUT_MOUSE <NUMBER> (default: INPUT_MOUSE)
 *
 * Return Value:
 * None
 *
 * Example:
 * ["2", 3] call ace_phone_fnc_holdKey
 *
 * Public: No
 */

params ["_key", ["_input", INPUT_MOUSE]];

GVAR(holdID) = GVAR(holdID) + 1;
GVAR(holdInput) = _input;

if (GVAR(heldArrow) != "") exitWith {
    [LINKFUNC(holdArrow), [_key, GVAR(holdID)], HOLD_TIME] call CBA_fnc_waitAndExecute;
};

// Hanging up happens immediately
if (_key == "end") exitWith {
    [{
        params ["_device", "_holdID"];

        if (GVAR(holdID) == _holdID && {_device == GVAR(device)}) then {
            [QGVAR(requestPower), [_device, !IS_ON(_device)]] call CBA_fnc_serverEvent;
        };
    }, [GVAR(device), GVAR(holdID)], POWER_HOLD_TIME] call CBA_fnc_waitAndExecute;
};

// There is nothing to change without a character that was just written
if (count _key != 1 || {GVAR(state) != STATE_TEXT} || {GVAR(tap) isEqualTo []}) exitWith {};

[{
    params ["_key", "_holdID"];

    if (GVAR(holdID) != _holdID || {GVAR(state) != STATE_TEXT} || {GVAR(tap) isEqualTo []}) exitWith {};

    GVAR(text) set [count GVAR(text) - 1, (toArray _key) select 0];
    GVAR(tap) = [];
    call FUNC(updateDisplay);
}, [_key, GVAR(holdID)], HOLD_TIME] call CBA_fnc_waitAndExecute;
