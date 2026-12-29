#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Executes code for the phone of every recipient of a module, after its delay. Waits for phones that are not ready yet.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Module <OBJECT>
 * 1: Code <CODE>
 * - 0: Number of the phone <STRING>
 * - 1: Arguments <ANY>
 * 2: Arguments <ANY>
 * 3: Checks if an entered number, passed as _this, can be used already <CODE>
 *
 * Return Value:
 * None
 *
 * Example:
 * [LOGIC, {systemChat (_this select 0)}, [], {true}] call ace_phone_fnc_runForRecipients
 *
 * Public: No
 */

params ["_logic", "_code", "_args", "_fnc_isAvailable"];

private _recipients = _logic getVariable ["recipients", RECIPIENTS_SYNCED];
private _source = _logic;

if (_recipients == RECIPIENTS_NUMBERS) then {
    _source = ((_logic getVariable ["numbers", ""]) splitString ",;") apply {_x call FUNC(sanitizeNumber)};
    _source = (_source arrayIntersect _source) - [""];
};

// Everything from the start of the mission is also meant for players who join later
private _includeLater = _recipients == RECIPIENTS_NUMBERS || {CBA_missionTime < 1};

// Modules can be executed before the settings and the phones of AI units are available
[{
    [{
        params ["_recipients", "_source", "_code", "_args", "_includeLater", "_fnc_isAvailable"];

        // Numbers set in the editor could belong to a player whose phone isn't ready yet
        if (_recipients == RECIPIENTS_NUMBERS) then {
            private _available = _source select {_x call _fnc_isAvailable};
            _source = _source - _available;

            {
                [_x, _args] call _code;
            } forEach _available;
        };

        [_recipients, _source, _code, _args, _includeLater] call FUNC(forEachPhone);
    }, _this select 0, _this select 1] call CBA_fnc_waitAndExecute;
}, [[_recipients, _source, _code, _args, _includeLater, _fnc_isAvailable], (_logic getVariable ["delay", 0]) max 0]] call EFUNC(common,runAfterSettingsInit);
