#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Selects the current entry of a list.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_selectEntry
 *
 * Public: No
 */

if (GVAR(entries) isEqualTo []) exitWith {};

(GVAR(entries) select GVAR(index)) params ["", "_number", "", "_messageID"];

switch (GVAR(list)) do {
    case LIST_QUICK;
    case LIST_EXPLOSIVES: {
        GVAR(input) = _number;
        call FUNC(startCall);
    };
    case LIST_MESSAGES: {
        if (_messageID == -1) exitWith {
            [""] call FUNC(writeMessage);
        };

        [_messageID] call FUNC(readMessage);
    };
    case LIST_RECIPIENTS: {
        [_number] call FUNC(sendText);
    };
    case LIST_RINGTONES;
    case LIST_VOLUMES: {
        GVAR(alertSettings) = call FUNC(getSelectedAlert);
        profileNamespace setVariable [QGVAR(alertSettings), GVAR(alertSettings)];
        call FUNC(goBack);
    };
    case LIST_APPS: {
        [_number] call FUNC(openApp);
    };
    default {
        if (_number == LIST_EXPLOSIVES) exitWith {
            [STATE_LIST, LIST_EXPLOSIVES] call FUNC(openScreen);
        };

        if (_number == "") exitWith {
            [""] call FUNC(writeContact);
        };

        GVAR(target) = [_number, -1];
        [STATE_OPTIONS] call FUNC(openScreen);
    };
};
