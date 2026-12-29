#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Disconnects the player and resets the intercom.
 *
 * Arguments:
 * 0: Link ID of the phone <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ace_phone_1"] call ace_phone_fnc_stopLinkTFAR
 *
 * Public: No
 */

params ["_linkID"];
TRACE_1("params",_linkID);

// Already in another call
if (GVAR(tfarLink) param [0, ""] != _linkID) exitWith {};

GVAR(tfarLink) = [];
call FUNC(updateIntercomTFAR);

[GVAR(tfarPfhID)] call CBA_fnc_removePerFrameHandler;
GVAR(tfarPfhID) = -1;
