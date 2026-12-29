#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Ends the conversation once the sound is over or the player can't use the phone anymore. Repeats itself until then.
 *
 * Arguments:
 * 0: ID <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * 1 call ace_phone_fnc_updateConversation
 *
 * Public: No
 */

params ["_id"];

if ((GVAR(conversation) param [1, -1]) != _id) exitWith {};

GVAR(conversation) params ["_device", "", "", "_soundID", "_startTime", "_lines", "_unit"];

if (
    _unit != ACE_player ||
    {!alive _unit} ||
    {_unit getVariable ["ACE_isUnconscious", false]} ||
    {!(_device in GVAR(carried))} ||
    {!IS_ON(_device)} ||
    {RECEPTION(_device) <= 0}
) exitWith {
    [false] call FUNC(hangUp);
};

if (_soundID != -1 && {(soundParams _soundID) isEqualTo []}) then {
    // The text can still be read if the file doesn't work
    if (_lines isNotEqualTo [] && {CBA_missionTime < _startTime + 2 * CONVERSATION_INTERVAL}) then {
        _soundID = -1;
        GVAR(conversation) set [3, -1];
    } else {
        [true] call FUNC(hangUp);
    };
};

if (GVAR(conversation) isEqualTo []) exitWith {};

if (GVAR(state) == STATE_TALKING) then {
    call FUNC(updateDisplay);
};

[LINKFUNC(updateConversation), _id, CONVERSATION_INTERVAL] call CBA_fnc_waitAndExecute;
