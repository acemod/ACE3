#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Connects a player with a caller or a number of the mission.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: Number of the phone <STRING>
 * 3: Name or number of the other side <STRING>
 * 4: Sound <STRING>
 * 5: Text <STRING>
 * 6: Code for the end <CODE> (default: {})
 * 7: Arguments <ANY> (default: [])
 * 8: The player has called <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone_1", "12345678", "HQ", "", "Hello"] call ace_phone_fnc_startConversation
 *
 * Public: No
 */

params ["_unit", "_device", "_number", "_other", "_sound", "_text", ["_endCode", {}], ["_args", []], ["_isOutgoing", false]];

GVAR(callCount) = GVAR(callCount) + 1;
GVAR(conversations) set [_number, [GVAR(callCount), _unit, _other, _endCode, _args]];

[QGVAR(conversation), [_unit, _device, GVAR(callCount), _other, _sound, _text, _isOutgoing], _unit] call CBA_fnc_targetEvent;
