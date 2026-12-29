#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Tells the server which voice systems the player can use at the moment.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_reportVoiceRooms
 *
 * Public: No
 */

private _rooms = createHashMap;

{
    private _system = GVAR(voiceSystems) get _x;

    if ([[] call (_system get "condition")] isEqualTo [true]) then {
        private _room = [] call (_system get "getRoom");

        if (!isNil "_room" && {_room isEqualType ""} && {_room != ""}) then {
            _rooms set [_x, _room];
        };
    };
} forEach GVAR(voiceOrder);

if (_rooms isEqualTo GVAR(ownVoiceRooms)) exitWith {};

GVAR(ownVoiceRooms) = _rooms;
[QGVAR(voiceRooms), [clientOwner, _rooms]] call CBA_fnc_serverEvent;
