#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Reads messages, calls or contacts that were written in a module, one per line and separated by |.
 * They can start with a time. A > in front of the name or number means that it was sent by this phone.
 *
 * Arguments:
 * 0: Text <STRING>
 *
 * Return Value:
 * Entries [time of day or -1, name or number, is outgoing, rest of the line] <ARRAY>
 *
 * Example:
 * "22:30 | Boris | The truck leaves at 5" call ace_phone_fnc_parseEntries
 *
 * Public: No
 */

params ["_text"];

((_text splitString toString [13, 10]) select {trim _x != ""}) apply {
    private _parts = (_x splitString "|") apply {trim _x};
    private _time = -1;

    if ((_parts param [0, ""]) regexMatch "([01]?[0-9]|2[0-3]):[0-5][0-9]") then {
        ((_parts deleteAt 0) splitString ":") params ["_hours", "_minutes"];
        _time = parseNumber _hours + parseNumber _minutes / 60;
    };

    private _other = _parts param [0, ""];
    private _isOutgoing = (_other select [0, 1]) == ">";

    if (_isOutgoing) then {
        _other = trim (_other select [1]);
    };

    [_time, _other, _isOutgoing, (_parts select [1]) joinString " | "]
} // return
