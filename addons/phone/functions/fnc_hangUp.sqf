#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Ends the conversation of the player.
 *
 * Arguments:
 * 0: Was heard completely <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [false] call ace_phone_fnc_hangUp
 *
 * Public: No
 */

params ["_isComplete"];

if (GVAR(conversation) isEqualTo []) exitWith {};

GVAR(conversation) params ["", "_id", "_other", "_soundID", "", "", "", "_voice"];

if (_soundID != -1) then {
    stopSound _soundID;
};

GVAR(conversation) = [];
[QGVAR(endConversation), [_id, _isComplete]] call CBA_fnc_serverEvent;

if (GVAR(state) == STATE_TALKING) then {
    GVAR(subject) = _other call FUNC(getName);
    [LLSTRING(CallEnded)] call FUNC(showResult);
    call FUNC(updateDisplay);
};

if (_voice isNotEqualTo []) then {
    _voice params ["_system", "_linkID"];

    [_linkID] call ((GVAR(voiceSystems) get _system) get "onStop");
};
