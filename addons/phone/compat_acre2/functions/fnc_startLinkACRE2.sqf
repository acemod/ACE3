#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Connects two players by voice. Must be called on the server.
 *
 * Arguments:
 * 0: Link ID of the phone <STRING>
 * 1: Units <ARRAY>
 * 2: Quality from 0 to 1 for each unit <ARRAY>
 *
 * Return Value:
 * Players are connected <BOOL>
 *
 * Example:
 * ["ace_phone_1", [player, otherPlayer], [1, 0.5]] call ace_phone_fnc_startLinkACRE2
 *
 * Public: No
 */

params ["_linkID", "_units", "_qualities"];
TRACE_3("params",_linkID,_units,_qualities);

private _voiceLink = [_units, _qualities] call acre_api_fnc_createVoiceLink;

if (_voiceLink == "") exitWith {false};

GVAR(acre2Links) set [_linkID, _voiceLink];

true // return
