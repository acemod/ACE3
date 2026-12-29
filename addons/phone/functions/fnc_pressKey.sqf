#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles pressing a key of the phone, by mouse or keyboard.
 *
 * Arguments:
 * 0: Key <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["5"] call ace_phone_fnc_pressKey
 *
 * Public: No
 */

params ["_key"];

private _isCharacter = count _key == 1;

// Light up the key
private _display = PHONE_DISPLAY;
private _ctrlGlow = _display displayCtrl (IDC_KEYS_GLOW + (GVAR(keys) findIf {(_x select 0) == _key}));
_ctrlGlow ctrlSetFade 0;
_ctrlGlow ctrlCommit 0;
_ctrlGlow ctrlSetFade 1;
_ctrlGlow ctrlCommit 0.35;

// Nothing works while the phone is off, holding the end key switches it on
if (GVAR(state) == STATE_OFF) exitWith {};

[_key] call FUNC(playKeySound);

GVAR(heldArrow) = "";

// Any key gets rid of the result of the last call
if (GVAR(state) == STATE_RESULT) then {
    stopSound GVAR(sound);
    GVAR(state) = STATE_IDLE;
};

// The call key calls the selected number, everywhere else it does the same as the left key
if (_key == "call" && {GVAR(state) != STATE_IDLE}) then {
    private _number = switch (GVAR(state)) do {
        case STATE_LIST: {
            if (GVAR(list) in [LIST_QUICK, LIST_CALLS, LIST_MESSAGES, LIST_CONTACTS, LIST_EXPLOSIVES]) then {
                (GVAR(entries) param [GVAR(index), []]) param [1, ""]
            } else {
                ""
            }
        };
        case STATE_OPTIONS;
        case STATE_READ: {GVAR(target) select 0};
        default {""};
    };

    // Mission scripts can use a name instead of a number
    if (_number != "" && {_number == _number call FUNC(sanitizeNumber)}) then {
        GVAR(input) = _number;
        call FUNC(startCall);
        _key = "";
    } else {
        _key = "select";
    };
};

switch (GVAR(state)) do {
    case STATE_IDLE: {
        switch (true) do {
            case (_isCharacter): {
                if (count GVAR(input) < NUMBER_MAX_LENGTH) then {
                    GVAR(input) = GVAR(input) + _key;
                };
            };
            case (_key in ["select", "call", "end", "clear"] && {GVAR(input) == ""} && {(call FUNC(getNotice)) isNotEqualTo []}): {
                [_key] call FUNC(pressNoticeKey);
            };
            case (_key == "clear"): {
                GVAR(input) = GVAR(input) select [0, (count GVAR(input) - 1) max 0];
            };
            case (_key == "end"): {
                GVAR(input) = "";
            };
            case (_key == "call"): {
                if (GVAR(input) == "") then {
                    [STATE_LIST, LIST_CALLS] call FUNC(openScreen);
                } else {
                    call FUNC(startCall);
                };
            };
            case (_key == "select" && {GVAR(input) == ""}): {
                [STATE_MENU] call FUNC(openScreen);
            };
            // Up and down open the list when they are released, holding them changes the volume
            case (GVAR(input) == ""): {
                GVAR(heldArrow) = _key;
            };
            default {
                GVAR(target) = [GVAR(input), -1];
                [STATE_OPTIONS] call FUNC(openScreen);
            };
        };
    };
    case STATE_LIST;
    case STATE_OPTIONS;
    case STATE_MENU: {
        private _count = count GVAR(entries);

        // The volume doesn't jump from the loudest to silent
        private _isVolume = GVAR(state) == STATE_LIST && {GVAR(list) == LIST_VOLUMES};

        // Preview of the ringtone or volume
        stopSound GVAR(sound);

        switch (true) do {
            case (_isCharacter): {
                call FUNC(goIdle);
                GVAR(input) = _key;
            };
            case (_key == "clear"): {
                call FUNC(goBack);
            };
            case (_key == "end"): {
                call FUNC(goIdle);
            };
            case (_count == 0): {};
            case (_key == "up"): {
                GVAR(index) = [(GVAR(index) - 1 + _count) mod _count, (GVAR(index) - 1) max 0] select _isVolume;
            };
            case (_key == "down"): {
                GVAR(index) = [(GVAR(index) + 1) mod _count, (GVAR(index) + 1) min (_count - 1)] select _isVolume;
            };
            case (GVAR(state) == STATE_LIST): {
                call FUNC(selectEntry);
            };
            case (GVAR(state) == STATE_OPTIONS): {
                call FUNC(selectOption);
            };
            default {
                call FUNC(selectMenuItem);
            };
        };

        if (_key in ["up", "down"] && {GVAR(state) == STATE_LIST} && {GVAR(list) in [LIST_RINGTONES, LIST_VOLUMES]}) then {
            [GVAR(list) == LIST_RINGTONES, true] call FUNC(playAlert);
        };
    };
    case STATE_READ: {
        switch (_key) do {
            case "clear": {call FUNC(goBack)};
            case "end": {call FUNC(goIdle)};
            case "select": {[STATE_OPTIONS] call FUNC(openScreen)};
            case "up": {GVAR(index) = (GVAR(index) - 1) max 0};
            case "down": {GVAR(index) = (GVAR(index) + 1) min ((count GVAR(lines) - TEXT_ROWS) max 0)};
        };
    };
    case STATE_TEXT: {
        if (_key == "end") then {
            call FUNC(goIdle);
        } else {
            [_key] call FUNC(pressTextKey);
        };
    };
    // Number for the written text
    case STATE_NUMBER: {
        switch (true) do {
            case (_isCharacter): {
                if (count GVAR(input) < NUMBER_MAX_LENGTH) then {
                    GVAR(input) = GVAR(input) + _key;
                };
            };
            case (_key == "clear"): {
                if (GVAR(input) == "") then {
                    call FUNC(goBack);
                } else {
                    GVAR(input) = GVAR(input) select [0, count GVAR(input) - 1];
                };
            };
            case (_key == "end"): {
                call FUNC(goIdle);
            };
            case (_key == "select"): {
                [GVAR(input)] call FUNC(confirmNumber);
            };
            // Up and down
            case (!GVAR(isContact)): {
                [STATE_LIST, LIST_RECIPIENTS] call FUNC(openScreen);
            };
        };
    };
    case STATE_CALLING: {
        if (_key in ["clear", "end"]) then {
            [QGVAR(hangUp), [GVAR(caller)]] call CBA_fnc_serverEvent;
            stopSound GVAR(sound);
            call FUNC(goIdle);
        };
    };
    case STATE_TALKING: {
        switch (_key) do {
            case "clear";
            case "end": {[false] call FUNC(hangUp)};
            case "up": {GVAR(index) = (GVAR(index) - 1) max 0};
            case "down": {GVAR(index) = (GVAR(index) + 1) min ((count (GVAR(conversation) select 5) - TEXT_ROWS) max 0)};
        };
    };
    case STATE_APP: {
        private _hasNotice = (call FUNC(getNotice)) isNotEqualTo [];

        switch (true) do {
            case (_key == "end"): {
                if (_hasNotice) then {
                    [_key] call FUNC(pressNoticeKey);
                };

                call FUNC(goIdle);
            };
            case (_hasNotice && {_key == "select" || {_key == "clear" && {count call FUNC(getNotice) > 3}}}): {
                [_key] call FUNC(pressNoticeKey);
            };
            case (_hasNotice): {
                if (_key == "clear") then {
                    call FUNC(goBack);
                };
            };
            default {
                private _app = GVAR(apps) get GVAR(app);

                // The arrows are the same as the keys above and below 5
                if (_app get "directionKeys") then {
                    _key = switch (_key) do {
                        case "up": {"2"};
                        case "down": {"8"};
                        default {_key};
                    };
                };

                private _isHandled = [_key] call (_app get "onKey");

                if (_key == "clear" && {isNil "_isHandled" || {_isHandled isNotEqualTo true}}) then {
                    call FUNC(goBack);
                };
            };
        };
    };
    case STATE_SENDING: {
        if (_key == "end") then {
            call FUNC(goIdle);
        };
    };
};

call FUNC(updateDisplay);
