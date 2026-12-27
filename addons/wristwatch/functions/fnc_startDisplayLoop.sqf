#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Keeps the LCD of the shown wristwatch up to date, until neither the dialog nor the overlay are shown anymore.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_wristwatch_fnc_startDisplayLoop
 *
 * Public: No
 */

if (GVAR(displayPFH) != -1) exitWith {};

GVAR(displayPFH) = [{
    params ["", "_pfhID"];

    private _dialog = uiNamespace getVariable [QGVAR(dialog), displayNull];
    private _displays = [_dialog];

    if (GVAR(overlayShown)) then {
        _displays pushBack (uiNamespace getVariable [QGVAR(overlay), displayNull]);
    };

    _displays = _displays select {!isNull _x};

    // Nothing is shown anymore, or the player lost the watch or fell unconscious
    if (_displays isEqualTo [] || {!(call FUNC(canShow))}) exitWith {
        call FUNC(hideOverlay);

        if (!isNull _dialog) then {
            _dialog closeDisplay 2; // IDC_CANCEL
        };

        _pfhID call CBA_fnc_removePerFrameHandler;
        GVAR(displayPFH) = -1;
    };

    {
        _x call FUNC(updateDisplay);
    } forEach _displays;
}, 0] call CBA_fnc_addPerFrameHandler;
