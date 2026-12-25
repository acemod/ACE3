#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Sets the four digits of a timer display.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 * 1: Number left of the separator (0-99) <NUMBER>
 * 2: Number right of the separator (0-99) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_display, 12, 34] call ace_explosives_fnc_setTimerDigits
 *
 * Public: No
 */

params ["_display", "_left", "_right"];

private _digits = [floor (_left / 10), _left % 10, floor (_right / 10), _right % 10];

{
    (_display displayCtrl _x) ctrlSetText format [QPATHTOF(UI\seven_segment_%1.paa), _digits select _forEachIndex];
} forEach TIMER_DIGIT_IDCs;
