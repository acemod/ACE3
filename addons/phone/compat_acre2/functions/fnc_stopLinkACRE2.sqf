#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Disconnects the players. Must be called on the server.
 *
 * Arguments:
 * 0: Link ID of the phone <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ace_phone_1"] call ace_phone_fnc_stopLinkACRE2
 *
 * Public: No
 */

params ["_linkID"];
TRACE_1("params",_linkID);

if !(_linkID in GVAR(acre2Links)) exitWith {};

[GVAR(acre2Links) deleteAt _linkID] call acre_api_fnc_removeVoiceLink;
