#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Creates a new phone with the given number. A number that already exists keeps its data, see FUNC(moveNumber).
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number <STRING>
 *
 * Return Value:
 * Class name of the phone, empty if there are no more phones available <STRING>
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_createDevice
 *
 * Public: No
 */

params ["_number"];

private _device = "";

// Blocked phones that don't exist anymore are used again, but looking for them takes a while
if (count GVAR(deviceNumbers) + count GVAR(blockedDevices) + count GVAR(foreignDevices) >= PHONE_MAX_DEVICES) then {
    {
        if !([objNull, _x] call FUNC(deviceExists)) then {
            GVAR(blockedDevices) deleteAt _x;
        };
    } forEach (keys GVAR(blockedDevices));
};

// Classes are used in turn. Skip phones that are in use and those that somebody has brought along from another mission
for "_i" from 1 to PHONE_MAX_DEVICES do {
    GVAR(deviceCount) = GVAR(deviceCount) mod PHONE_MAX_DEVICES + 1;
    private _class = format ["%1_%2", PHONE_CLASS, GVAR(deviceCount)];

    if !(_class in GVAR(deviceNumbers) || {_class in GVAR(blockedDevices)} || {_class in GVAR(foreignDevices)}) exitWith {
        _device = _class;
    };
};

if (_device == "") exitWith {
    ERROR_1("All %1 phones are in use",PHONE_MAX_DEVICES);

    "" // return
};

profileNamespace setVariable [QGVAR(deviceCount), GVAR(deviceCount)];

// Dedicated servers are often killed instead of being shut down
if (isDedicated && {!GVAR(isSaving)}) then {
    GVAR(isSaving) = true;

    [{
        GVAR(isSaving) = false;
        saveProfileNamespace;
    }, [], 10] call CBA_fnc_waitAndExecute;
};

GVAR(deviceNumbers) set [_device, _number];

if (_number in GVAR(sims)) then {
    (GVAR(sims) get _number) set ["device", _device];
} else {
    GVAR(sims) set [_number, createHashMapFromArray [["device", _device], ["unit", objNull], ["holder", objNull], ["isOn", true], ["reception", RECEPTION_MAX], ["nextPing", -1], ["log", []], ["number", _number], ["messages", []], ["contacts", []], ["explosives", []], ["owner", ""]]];
};

TRACE_2("created",_device,_number);

_device // return
