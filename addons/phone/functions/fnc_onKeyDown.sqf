#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles keyboard input while the phone is open.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 * 1: Key <NUMBER>
 *
 * Return Value:
 * Key was handled <BOOL>
 *
 * Example:
 * [_display, 0x52] call ace_phone_fnc_onKeyDown
 *
 * Public: No
 */

params ["", "_dik"];

private _isDirection = GVAR(state) == STATE_APP && {(GVAR(apps) get GVAR(app)) get "directionKeys"};
private _key = ([GVAR(keyboard), GVAR(keyboardDirection)] select _isDirection) get _dik;
private _isWriting = GVAR(state) == STATE_TEXT;

// Everything else is handled as a typed character
if (isNil "_key" || {_isWriting && {GVAR(directInput)} && {!(_dik in GVAR(keyboardDirect))}}) exitWith {false};

if (_isWriting && {GVAR(numpadLayout) == NUMPAD_POSITION}) then {
    _key = GVAR(keyboardPosition) getOrDefault [_dik, _key];
};

if (GVAR(state) in STATES_SCROLL) then {
    _key = GVAR(keyboardScroll) getOrDefault [_dik, _key];
};

// Holding a key only repeats deleting and scrolling
if (_dik in GVAR(keysDown) && {!(_key in ["clear", "up", "down"]) || {_isDirection}}) exitWith {true};

// Up and down change the volume on the start screen
if (_dik in GVAR(keysDown) && {GVAR(state) == STATE_IDLE} && {_key != "clear"}) exitWith {true};

// Stop at an empty text or number instead of leaving one screen after another
private _isEmpty = if (_isWriting) then {GVAR(text) isEqualTo []} else {GVAR(input) == ""};

if (_dik in GVAR(keysDown) && {_key == "clear"} && {_isEmpty || {GVAR(state) != GVAR(clearState)}}) exitWith {true};

GVAR(clearState) = GVAR(state);
GVAR(keysDown) pushBackUnique _dik;
[_key] call FUNC(pressKey);
[_key, _dik] call FUNC(holdKey);

true // return
