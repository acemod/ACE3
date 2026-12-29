#include "..\script_component.hpp"
#include "\a3\ui_f\hpp\defineDIKCodes.inc"
/*
 * Author: OverlordZorn
 * Updates the screen of the phone.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_updateDisplay
 *
 * Public: No
 */

private _display = PHONE_DISPLAY;

if (isNull _display || {!(GVAR(device) in GVAR(carried))}) exitWith {};

date params ["_year", "_month", "_day"];
private _monthName = localize ([
    "str_january", "str_february", "str_march", "str_april", "str_may", "str_june",
    "str_july", "str_august", "str_september", "str_october", "str_november", "str_december"
] select (_month - 1));
// Umlauts and Cyrillic only count as one character in an array
private _status = format ["%1  %2 %3 %4", [dayTime, "HH:MM"] call BIS_fnc_timeToString, _day, toString ((toArray _monthName) select [0, 3]), _year];

private _header = ""; // Title
private _line = "";
private _softkey = ""; // Left key
private _softkeyRight = "";
private _text = []; // Shown instead of the line
private _rows = []; // Entries of a list or menu, also shown instead of the line
private _icons = []; // Symbols in front of the rows
private _lineIcon = ""; // Symbol in front of the line
private _detail = ""; // More about the selected entry

// Everything else stays empty while the phone is off
private _isOn = GVAR(state) != STATE_OFF;

{
    (_display displayCtrl _x) ctrlShow _isOn;
} forEach [IDC_DIVIDERS, IDC_DIVIDERS + 1, IDC_RECEPTION, IDC_VOLUME];

if (!_isOn) then {
    _status = "";
};

private _field = []; // Arguments of FUNC(drawField)

// Calls and alarms are shown on the start screen and in applications
private _notice = if (GVAR(state) == STATE_APP || {GVAR(state) == STATE_IDLE && {GVAR(input) == ""}}) then {
    call FUNC(getNotice)
} else {
    []
};

switch ([GVAR(state), SCREEN_NOTICE] select (_notice isNotEqualTo [])) do {
    case SCREEN_NOTICE: {
        _header = _notice select 0;
        _line = _notice select 1;
        _softkey = _notice select 2;

        _softkeyRight = _notice param [3, ["", LLSTRING(Back)] select (GVAR(state) == STATE_APP)];
    };
    case STATE_IDLE: {
        if (GVAR(input) != "") exitWith {
            _header = LLSTRING(Number);
            _line = GVAR(input);
            _softkey = LLSTRING(Options);
            _softkeyRight = LLSTRING(Delete);
        };

        (GVAR(carried) get GVAR(device)) params ["_number", "", "_messages"];
        private _newMessages = _messages select {(_x select 4) == MESSAGE_UNREAD};
        private _unread = GVAR(unread) getOrDefault [GVAR(device), []];

        _line = switch (true) do {
            case (_unread isNotEqualTo []): {
                _header = format ["%1: %2", LLSTRING(Missed), count _unread];
                _lineIcon = QPATHTOF(ui\call_missed_ca.paa);
                (_unread select -1) call FUNC(getName) // Newest one
            };
            case (_newMessages isNotEqualTo []): {
                _header = format ["%1: %2", LLSTRING(Messages), count _newMessages];
                _lineIcon = QPATHTOF(ui\unread_ca.paa);
                ((_newMessages select 0) select 1) call FUNC(getName)
            };
            case (_number == ""): {
                _header = LLSTRING(SimBlocked);
                LLSTRING(NoNetwork)
            };
            default {
                _header = LLSTRING(MyNumber);
                _number call FUNC(formatNumber)
            };
        };
        _softkey = LLSTRING(Menu);

        // Alarm and timer that are set
        private _alarms = [];
        {
            private _time = [GVAR(device), _x] call FUNC(getAlarmText);

            if (_time != "") then {
                _alarms pushBack format ["%1 %2", [LLSTRING(Alarm), LLSTRING(Timer)] select _x, _time];
            };
        } forEach [CLOCK_ALARM, CLOCK_TIMER];
        _detail = _alarms joinString "  ";
    };
    case STATE_LIST: {
        _softkeyRight = LLSTRING(Back);
        _header = switch (GVAR(list)) do {
            case LIST_MESSAGES: {LLSTRING(Messages)};
            case LIST_CONTACTS;
            case LIST_RECIPIENTS: {LLSTRING(Contacts)};
            case LIST_RINGTONES: {LLSTRING(Ringtone)};
            case LIST_VOLUMES: {LLSTRING(Volume)};
            case LIST_EXPLOSIVES: {LLSTRING(Explosives)};
            case LIST_APPS: {LLSTRING(Apps)};
            default {LLSTRING(CallList)};
        };

        if (GVAR(entries) isEqualTo []) exitWith {
            _line = LLSTRING(Empty);
        };

        _header = format ["%1 %2/%3", _header, GVAR(index) + 1, count GVAR(entries)];
        _rows = GVAR(entries) apply {_x select 0};
        _icons = GVAR(entries) apply {_x param [4, ""]};
        _detail = if (GVAR(list) == LIST_APPS) then {
            // Could change while the list is open
            private _app = GVAR(apps) get ((GVAR(entries) select GVAR(index)) select 1);

            if (isNil "_app") then {""} else {[] call (_app get "detail")}
        } else {
            (GVAR(entries) select GVAR(index)) select 2
        };
        _softkey = switch (GVAR(list)) do {
            case LIST_QUICK;
            case LIST_EXPLOSIVES: {LLSTRING(Key_Call)};
            case LIST_MESSAGES: {[LLSTRING(Read), LLSTRING(Select)] select (GVAR(index) == 0)};
            case LIST_RECIPIENTS: {LLSTRING(Send)};
            default {LLSTRING(Select)};
        };
    };
    case STATE_OPTIONS: {
        _header = (GVAR(target) select 0) call FUNC(getName);
        _rows = GVAR(entries) apply {_x select 0};
        _detail = format ["%1/%2", GVAR(index) + 1, count GVAR(entries)];
        _softkey = LLSTRING(Select);
        _softkeyRight = LLSTRING(Back);
    };
    case STATE_READ: {
        _header = (GVAR(target) select 0) call FUNC(getName);
        _text = GVAR(lines) select [GVAR(index), TEXT_ROWS];
        _softkey = LLSTRING(Options);
        _softkeyRight = LLSTRING(Back);
    };
    case STATE_TEXT: {
        _header = format ["%1 %2", (GVAR(textModes) select GVAR(textMode)) select 0, (call FUNC(getTextLimit)) - count GVAR(text)];

        // The cursor is hidden while the last character can still be changed
        private _cursor = [[], [95]] select (GVAR(tap) isEqualTo []);
        private _lines = [GVAR(text) + _cursor, TEXT_COLUMNS] call FUNC(wrapText);
        _text = _lines select [(count _lines - TEXT_ROWS) max 0, TEXT_ROWS];
        _softkey = switch (true) do {
            case (GVAR(recipient) == ""): {LLSTRING(Continue)};
            case (GVAR(isContact)): {LLSTRING(Save)};
            default {LLSTRING(Send)};
        };
        _softkeyRight = [LLSTRING(Delete), LLSTRING(Back)] select (GVAR(text) isEqualTo []);
    };
    case STATE_NUMBER: {
        _header = LLSTRING(Number);
        _line = GVAR(input) + "_";
        _softkey = [LLSTRING(Send), LLSTRING(Save)] select GVAR(isContact);
        _softkeyRight = [LLSTRING(Delete), LLSTRING(Back)] select (GVAR(input) == "");
    };
    case STATE_SENDING: {
        _header = LLSTRING(Sending);
        _line = GVAR(subject);
    };
    case STATE_MENU: {
        GVAR(alertSettings) params ["_ringtone", "_volume"];

        _header = format ["%1 %2/%3", LLSTRING(Menu), GVAR(index) + 1, count GVAR(entries)];
        _rows = GVAR(entries) apply {_x select 0};
        _detail = switch ((GVAR(entries) select GVAR(index)) select 1) do {
            case LIST_RINGTONES: {
                getText (configFile >> "ACE_Phone_Ringtones" >> _ringtone >> "displayName")
            };
            case LIST_VOLUMES: {
                switch (_volume) do {
                    case VOLUME_SILENT: {LLSTRING(Volume_Silent)};
                    case VOLUME_VIBRATE: {LLSTRING(Volume_Vibrate)};
                    default {format ["%1/%2", _volume, VOLUME_MAX]};
                }
            };
            default {""};
        };
        _softkey = LLSTRING(Select);
        _softkeyRight = LLSTRING(Back);
    };
    case STATE_APP: {
        ([] call ((GVAR(apps) get GVAR(app)) get "onDraw")) params [
            ["_title", "", [""]],
            ["_content", "", ["", []]], // Large line or up to TEXT_ROWS lines of text
            ["_info", "", [""]],
            ["_leftKey", "", [""]],
            ["_rightKey", LLSTRING(Back), [""]],
            ["_cells", [], [[]]]
        ];

        _header = _title;
        _detail = _info;
        _softkey = _leftKey;
        _softkeyRight = _rightKey;
        _field = _cells;

        if (_content isEqualType "") then {
            _line = _content;
        } else {
            _text = _content;
        };
    };
    case STATE_CALLING: {
        _header = LLSTRING(Calling);
        _line = GVAR(subject);
        _softkeyRight = LLSTRING(Key_End);
    };
    case STATE_TALKING: {
        GVAR(conversation) params ["", "", "_other", "", "_startTime", "_lines"];

        _header = _other call FUNC(getName);
        _softkeyRight = LLSTRING(Key_End);

        if (_lines isEqualTo []) then {
            _line = [CBA_missionTime - _startTime, "MM:SS"] call BIS_fnc_secondsToString;
        } else {
            _text = _lines select [GVAR(index), TEXT_ROWS];
        };
    };
    case STATE_EXPLOSIVE: {
        _header = LLSTRING(Calling);
        _line = GVAR(subject);
    };
    case STATE_RESULT: {
        _header = GVAR(subject);
        _line = GVAR(result);
        _softkeyRight = LLSTRING(Back);
    };
};

// Space for the symbol
if (_lineIcon != "") then {
    _line = "  " + _line;
};

// Every screen has the same layout: time and date, title, content and what the two keys below the display do
private _texts = [
    [IDC_STATUS, _status, 17],
    [IDC_HEADER, _header, 18],
    [IDC_LINE, _line, 30],
    [IDC_DETAIL, _detail, 17],
    [IDC_SOFTKEY_LEFT, _softkey, 20, SOFTKEY_WIDTH],
    [IDC_SOFTKEY_RIGHT, _softkeyRight, 20, SOFTKEY_WIDTH]
];

// The entries around the selected one
private _firstRow = ((GVAR(index) - 1) min (count _rows - LIST_ROWS)) max 0;

for "_i" from 0 to LIST_ROWS - 1 do {
    private _row = _firstRow + _i;
    private _isSelected = _row == GVAR(index) && {_row < count _rows};
    private _ctrlRow = _display displayCtrl (IDC_ROWS + _i);
    private _color = [[0.08, 0.11, 0.07, 0.95], [0.8, 0.88, 0.72, 1]] select _isSelected;
    _ctrlRow ctrlSetTextColor _color;
    _ctrlRow ctrlSetBackgroundColor ([[0, 0, 0, 0], [0.08, 0.11, 0.07, 0.9]] select _isSelected);

    private _title = _rows param [_row, ""];
    private _icon = _icons param [_row, ""];
    private _ctrlIcon = _display displayCtrl (IDC_ROW_ICONS + _i);
    _ctrlIcon ctrlShow (_icon != "");
    _ctrlIcon ctrlSetText _icon;
    _ctrlIcon ctrlSetTextColor _color;

    // Space for the symbol, long titles need more because they are smaller
    if (_icon != "") then {
        for "_j" from 1 to (2 max ceil (count toArray _title / 9)) do {
            _title = " " + _title;
        };
    };

    _texts pushBack [IDC_ROWS + _i, _title, 21];
};

// The font has a fixed width, long texts are shown smaller. Sizes are pixels of the background, see gui.hpp
{
    _x params ["_idc", "_string", "_size", ["_width", LINE_WIDTH]];

    private _control = _display displayCtrl _idc;
    _control ctrlSetText _string;
    _control ctrlSetFontHeight ((_size min (_width / (FONT_ASPECT * (count toArray _string max 1)))) / 1024 * 0.85 * safeZoneH);
} forEach _texts;

// The line is centered, so the symbol moves with the length of the name
private _ctrlLineIcon = _display displayCtrl IDC_LINE_ICON;
_ctrlLineIcon ctrlShow (_lineIcon != "");

if (_lineIcon != "") then {
    _ctrlLineIcon ctrlSetText _lineIcon;

    private _ctrlLine = _display displayCtrl IDC_LINE;
    (ctrlPosition _ctrlLine) params ["_lineX", "_lineY", "_lineW", "_lineH"];
    private _height = 0.85 * ctrlFontHeight _ctrlLine;

    _ctrlLineIcon ctrlSetPosition [
        _lineX + (_lineW - ctrlTextWidth _ctrlLine) / 2 + 0.008, // Includes the margin of the text
        _lineY + (_lineH - _height) / 2,
        _height * 3 / 4,
        _height
    ];
    _ctrlLineIcon ctrlCommit 0;
};

for "_i" from 0 to TEXT_ROWS - 1 do {
    (_display displayCtrl (IDC_TEXT + _i)) ctrlSetText (_text param [_i, ""]);
};

private _hasField = _field isNotEqualTo [];
(_display displayCtrl IDC_FIELD) ctrlShow _hasField;

if (_hasField) then {
    _field call FUNC(drawField);
};

// Volume of the phone or the selected one, one bar for each step
private _volume = (call FUNC(getSelectedAlert)) select 1;
(_display displayCtrl IDC_VOLUME) ctrlSetText (switch (_volume) do {
    case VOLUME_SILENT: {QPATHTOF(ui\volume_silent_ca.paa)};
    case VOLUME_VIBRATE: {QPATHTOF(ui\volume_vibrate_ca.paa)};
    default {QPATHTOF(ui\volume_ca.paa)};
});

for "_i" from 1 to VOLUME_MAX do {
    (_display displayCtrl (IDC_VOLUME + _i)) ctrlShow (_isOn && {_i <= _volume});
};

private _reception = RECEPTION(GVAR(device));
(_display displayCtrl IDC_RECEPTION) ctrlSetText ([QPATHTOF(ui\reception_none_ca.paa), QPATHTOF(ui\reception_ca.paa)] select (_reception > 0));

for "_i" from 1 to RECEPTION_MAX do {
    (_display displayCtrl (IDC_RECEPTION + _i)) ctrlShow (_isOn && {_i <= _reception});
};

// Tooltips of the keys with a changing function
{
    _x params ["_key", "_name"];

    private _index = GVAR(keys) findIf {(_x select 0) == _key};
    private _keyNames = ((GVAR(keys) select _index select 1) apply {(keyName _x) trim ["""", 0]}) joinString " / ";
    (_display displayCtrl (IDC_KEYS + _index)) ctrlSetTooltip format ["%1: %2", _name, _keyNames];
} forEach [["select", [_softkey, LLSTRING(Select)] select (_softkey == "")], ["clear", [_softkeyRight, LLSTRING(Key_Clear)] select (_softkeyRight == "")]];
