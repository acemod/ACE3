#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a key of the phone being clicked.
 *
 * Arguments:
 * 0: Key <CONTROL>
 * 1: Mouse button <NUMBER>
 * 2: Reported as a double click <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_ctrlKey, 0, false] call ace_phone_fnc_onMouseDown
 *
 * Public: No
 */

params ["_ctrlKey", "_button", "_isDoubleClick"];

if (_button != 0) exitWith {};

GVAR(mouse) params ["_isDown", "_frame"];

// The same click could be reported as a normal and as a double click, but only counts once
private _isSameFrame = _frame == diag_frameNo;
if (_isDoubleClick && {_isDown || _isSameFrame} || {_isDown && _isSameFrame}) exitWith {};

GVAR(mouse) = [true, diag_frameNo];

private _key = (GVAR(keys) select (ctrlIDC _ctrlKey - IDC_KEYS)) select 0;
[_key] call FUNC(pressKey);
[_key] call FUNC(holdKey);
