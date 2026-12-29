#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Changes how well the players hear each other. Must be called on the server.
 *
 * Arguments:
 * 0: Link ID of the phone <STRING>
 * 1: Quality from 0 to 1 for each unit <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ace_phone_1", [1, 0.5]] call ace_phone_fnc_updateLinkACRE2
 *
 * Public: No
 */

params ["_linkID", "_qualities"];
TRACE_2("params",_linkID,_qualities);

if !(_linkID in GVAR(acre2Links)) exitWith {};

[GVAR(acre2Links) get _linkID, _qualities] call acre_api_fnc_updateVoiceLink;
