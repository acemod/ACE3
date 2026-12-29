#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Executes the selected option.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_selectOption
 *
 * Public: No
 */

GVAR(target) params ["_number", "_messageID"];

switch ((GVAR(entries) param [GVAR(index), []]) param [1, ""]) do {
    case "call": {
        GVAR(input) = _number;
        call FUNC(startCall);
    };
    case "write": {
        [_number] call FUNC(writeMessage);
    };
    case "save": {
        [_number] call FUNC(writeContact);
    };
    case "store": {
        private _name = _number call FUNC(getName);
        private _isFull = count GVAR(contacts) >= CONTACTS_MAX;

        if (!_isFull) then {
            [_name, _number, true] call FUNC(saveContact);
        };

        GVAR(subject) = _name;
        [[LLSTRING(Saved), LLSTRING(MemoryFull)] select _isFull] call FUNC(showResult);
    };
    // The contact stays on the phone
    case "remove": {
        private _name = _number call FUNC(getName);
        [_name, _number, false] call FUNC(saveContact);

        GVAR(subject) = _name;
        [LLSTRING(Removed)] call FUNC(showResult);
    };
    case "delete": {
        if (_messageID == -1) then {
            GVAR(subject) = _number call FUNC(getName);
            ["", _number] call FUNC(saveContact);
            [LLSTRING(Deleted)] call FUNC(showResult);
        } else {
            private _messages = (GVAR(carried) get GVAR(device)) select 2;
            _messages deleteAt (_messages findIf {(_x select 0) == _messageID});
            [QGVAR(deleteMessage), [GVAR(device), _messageID]] call CBA_fnc_serverEvent;

            // Back to the message and from there to the list
            call FUNC(goBack);
            call FUNC(goBack);
        };
    };
};
