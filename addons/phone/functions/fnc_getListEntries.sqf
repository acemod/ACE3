#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the entries of the open list.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Entries [title, number, setting, folder or application, second line, message ID, symbol (optional)] <ARRAY>
 *
 * Example:
 * call ace_phone_fnc_getListEntries
 *
 * Public: No
 */

(GVAR(carried) getOrDefault [GVAR(device), ["", [], [], [], false, true, 0, []]]) params ["", "_log", "_messages", "_contacts", "", "", "", "_explosiveNumbers"];

private _fnc_getCalls = {
    _log apply {
        _x params ["_number", "_type", "_time"];

        private _details = format ["%1 %2", switch (_type) do {
            case CALL_MISSED: {LLSTRING(Missed)};
            case CALL_ANSWERED: {LLSTRING(Answered)};
            default {LLSTRING(Dialed)};
        }, [_time, "HH:MM"] call BIS_fnc_timeToString];
        private _icon = switch (_type) do {
            case CALL_CONNECTED: {QPATHTOF(ui\call_connected_ca.paa)};
            case CALL_MISSED: {QPATHTOF(ui\call_missed_ca.paa)};
            case CALL_ANSWERED: {""}; // Arrows are only for calls of the player
            case CALL_UNAVAILABLE: {QPATHTOF(ui\call_unavailable_ca.paa)};
            default {QPATHTOF(ui\call_failed_ca.paa)};
        };

        [_number call FUNC(getName), _number, _details, -1, _icon]
    }
};

private _fnc_getExplosives = {
    // The phone keeps explosives after they are gone
    private _explosives = missionNamespace getVariable [QEGVAR(explosives,cellphoneIEDs), createHashMap];

    (_explosiveNumbers apply {[_x select 0, _x select 1, (_x select 1) call FUNC(formatNumber), -1]}) select {
        private _number = _x select 1;

        !(_number in _explosives) || {!isNull ((_explosives get _number) select 0)}
    }
};

switch (GVAR(list)) do {
    // Explosives and calls
    case LIST_QUICK: {
        private _explosives = call _fnc_getExplosives;
        private _numbers = _explosives apply {_x select 1};

        _explosives + ((call _fnc_getCalls) select {!((_x select 1) in _numbers)})
    };
    case LIST_EXPLOSIVES: {
        call _fnc_getExplosives
    };
    case LIST_CALLS: {
        call _fnc_getCalls
    };
    case LIST_MESSAGES: {
        private _entries = _messages apply {
            _x params ["_id", "_other", "_text", "", "_type"];

            private _title = _other call FUNC(getName);

            [
                _title,
                _other,
                toString (((toArray _text) apply {[_x, 32] select (_x < 32)}) select [0, TEXT_COLUMNS]),
                _id,
                switch (_type) do {
                    case MESSAGE_UNREAD: {QPATHTOF(ui\unread_ca.paa)};
                    case MESSAGE_SENT: {QPATHTOF(ui\message_sent_ca.paa)};
                    case MESSAGE_DELIVERED: {QPATHTOF(ui\message_delivered_ca.paa)};
                    default {""};
                }
            ]
        };
        _entries insert [0, [[LLSTRING(WriteMessage), "", "", -1]]];

        _entries
    };
    case LIST_CONTACTS;
    case LIST_RECIPIENTS: {
        private _entries = _contacts apply {[_x select 0, _x select 1, (_x select 1) call FUNC(formatNumber), -1]};
        _entries sort true;

        if (GVAR(list) == LIST_CONTACTS) then {
            _entries insert [0, [[LLSTRING(NewContact), "", "", -1]]];

            // Folder at the top
            private _count = count call _fnc_getExplosives;

            if (_count > 0) then {
                _entries insert [0, [[format ["%1 (%2)", LLSTRING(Explosives), _count], LIST_EXPLOSIVES, "", -1]]];
            };
        };

        _entries
    };
    // The second entry is the value instead of a number
    case LIST_RINGTONES: {
        GVAR(ringtones) apply {[getText (configFile >> "ACE_Phone_Ringtones" >> _x >> "displayName"), _x, "", -1]}
    };
    case LIST_VOLUMES: {
        private _entries = [];

        // Up is louder
        for "_volume" from VOLUME_MAX to 1 step -1 do {
            _entries pushBack [str _volume, _volume, "", -1];
        };

        _entries + [[LLSTRING(Volume_Vibrate), VOLUME_VIBRATE, "", -1], [LLSTRING(Volume_Silent), VOLUME_SILENT, "", -1]]
    };
    // The second entry is the class name instead of a number
    case LIST_APPS: {
        (call FUNC(getApps)) apply {[(GVAR(apps) get _x) get "name", _x, "", -1]}
    };
    default {[]};
} // return
