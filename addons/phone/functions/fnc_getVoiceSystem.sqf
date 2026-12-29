#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the voice system that connects two players.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Other unit <OBJECT>
 * 2: Class names of the voice systems <ARRAY> (default: all)
 *
 * Return Value:
 * Class name, empty if they can't talk to each other <STRING>
 *
 * Example:
 * [player, otherPlayer] call ace_phone_fnc_getVoiceSystem
 *
 * Public: No
 */

params ["_unit", "_other", ["_systems", GVAR(voiceOrder)]];

if (_unit == _other || {!isPlayer _unit} || {!isPlayer _other}) exitWith {""};

private _rooms = GVAR(voiceRooms) getOrDefault [owner _unit, createHashMap];
private _otherRooms = GVAR(voiceRooms) getOrDefault [owner _other, createHashMap];

private _index = _systems findIf {
    private _room = _rooms getOrDefault [_x, ""];

    _room != "" &&
    {_room == (_otherRooms getOrDefault [_x, ""])} &&
    {[[] call ((GVAR(voiceSystems) get _x) get "condition")] isEqualTo [true]}
};

if (_index == -1) then {""} else {_systems select _index} // return
