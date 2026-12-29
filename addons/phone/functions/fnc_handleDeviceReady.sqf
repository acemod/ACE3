#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles the server's answer for a phone: Swaps the item if needed and saves the data of the phone.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the item in the inventory <STRING>
 * 2: Class name of the phone, empty if there is none available <STRING>
 * 3: Number <STRING>
 * 4: Call list <ARRAY>
 * 5: Messages <ARRAY>
 * 6: Contacts <ARRAY>
 * 7: Uses the personal contacts of the player <BOOL>
 * 8: Switched on <BOOL>
 * 9: Bars of the reception <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone", "ACE_Phone_1", "12345678", [], [], [], true, true, 5] call ace_phone_fnc_handleDeviceReady
 *
 * Public: No
 */

params ["_unit", "_item", "_device", "_number", "_log", "_messages", "_contacts", "_isOwn", "_isOn", "_reception", "_explosives"];
TRACE_4("params",_unit,_item,_device,_number);

// Unit has been changed in the meantime
if (_unit != ACE_player) exitWith {};

// Ask again later if there are no phones available
if (_device == "") exitWith {
    GVAR(requestTimeout) = CBA_missionTime + 60;
};

GVAR(requestTimeout) = -1;

// An arsenal could have been opened or the item could be gone in the meantime. The phone could also be there already, if this is the second answer
if (!ARSENAL_OPEN && {_item == _device || {!(_device in (items _unit)) && {[_unit, _item, _device] call FUNC(swapPhone)}}}) then {
    GVAR(carried) set [_device, [_number, _log, _messages, _contacts, _isOwn, _isOn, _reception, _explosives]];

    // Somebody else could have changed them, or this is a new mission
    if (_isOwn) then {
        [QGVAR(uploadContacts), [_unit, _device, GVAR(contacts)]] call CBA_fnc_serverEvent;
    };

    [_device, _number] call FUNC(renamePhone);
    call FUNC(storeExplosives);
};

// There might be more phones
[LINKFUNC(handleLoadout), _unit] call CBA_fnc_execNextFrame;
