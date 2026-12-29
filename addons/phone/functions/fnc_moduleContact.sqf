#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds a contact to the phones of the recipients. It can be saved by players at synchronized objects.
 *
 * Arguments:
 * 0: Module <OBJECT>
 * 1: Synchronized units <ARRAY>
 * 2: Activated <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [LOGIC, [], true] call ace_phone_fnc_moduleContact
 *
 * Public: No
 */

params ["_logic", "", "_activated"];
TRACE_2("params",_logic,_activated);

// Contacts stay when the trigger isn't active anymore
if (!isServer || {!_activated} || {_logic getVariable [QGVAR(hasContact), false]}) exitWith {};

private _name = trim toString ((toArray (_logic getVariable ["contactName", ""])) select [0, CONTACT_NAME_MAX]);
private _number = (_logic getVariable ["number", ""]) call FUNC(sanitizeNumber);

if (_name == "" || {_number == ""}) exitWith {
    ERROR_2("Contact [%1] with number [%2] is invalid",_name,_number);
};

_logic setVariable [QGVAR(hasContact), true];

[_logic, _logic getVariable ["contactRecipients", RECIPIENTS_SYNCED], _name, _number] call FUNC(addModuleContact);

{
    // Triggers and other modules can be synchronized as well
    if !(_x isKindOf "CAManBase" || {_x isKindOf "Logic"} || {_x isKindOf "EmptyDetector"}) then {
        private _id = [QGVAR(addContactAction), [_x, _name, _number]] call CBA_fnc_globalEventJIP;
        [_id, _x] call CBA_fnc_removeGlobalEventJIP;
    };
} forEach (synchronizedObjects _logic);
