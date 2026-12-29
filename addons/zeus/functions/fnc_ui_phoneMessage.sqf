#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Initializes the "Phone Message" Zeus module display.
 *
 * Arguments:
 * 0: phoneMessage controls group <CONTROL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [CONTROL] call ace_zeus_fnc_ui_phoneMessage
 *
 * Public: No
 */

params ["_control"];

// Generic init
private _display = ctrlParent _control;
private _ctrlButtonOK = _display displayCtrl 1; // IDC_OK
private _logic = GETMVAR(BIS_fnc_initCuratorAttributes_target,objNull);
TRACE_1("Logic Object",_logic);

_control ctrlRemoveAllEventHandlers "SetFocus";

// Specific onLoad stuff
// The options depend on whether the module was placed on a unit
private _unit = effectiveCommander attachedTo _logic;
_display setVariable [QGVAR(unit), _unit];

(_display displayCtrl ([93532, 93531] select (isNull _unit))) ctrlShow false;

private _fnc_onUnload = {
    private _logic = GETMVAR(BIS_fnc_initCuratorAttributes_target,objNull);
    if (isNull _logic) exitWith {};

    deleteVehicle _logic;
};

private _fnc_onConfirm = {
    params [["_ctrlButtonOK", controlNull, [controlNull]]];

    private _display = ctrlParent _ctrlButtonOK;
    if (isNull _display) exitWith {};

    private _logic = GETMVAR(BIS_fnc_initCuratorAttributes_target,objNull);
    if (isNull _logic) exitWith {};

    private _unit = _display getVariable [QGVAR(unit), objNull];
    private _side = sideUnknown;
    private _units = [];

    if (isNull _unit) then {
        _side = [west, east, independent, civilian, sideUnknown] select (lbCurSel (_display displayCtrl 93532) max 0);
        _units = allPlayers;
    } else {
        switch (lbCurSel (_display displayCtrl 93531)) do {
            case 1: {
                _units = units _unit;
            };
            case 2: {
                _side = side group _unit;
                _units = allPlayers;
            };
            case 3: {
                _units = allPlayers;
            };
            default {
                _units = [_unit];
            };
        };
    };

    if (_side != sideUnknown) then {
        _units = _units select {side group _x == _side};
    };

    [_units, ctrlText (_display displayCtrl 93534), ctrlText (_display displayCtrl 93533)] call FUNC(modulePhoneMessage);

    deleteVehicle _logic;
};

_display displayAddEventHandler ["Unload", _fnc_onUnload];
_ctrlButtonOK ctrlAddEventHandler ["ButtonClick", _fnc_onConfirm];
