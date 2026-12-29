#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the voice server and channel of the player. Players can only hear each other if both are the same.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Server and channel, empty if the player is not connected <STRING>
 *
 * Example:
 * call ace_phone_fnc_getRoomACRE2
 *
 * Public: No
 */

private _server = [] call acre_api_fnc_getVOIPServerUID;
private _channel = [] call acre_api_fnc_getVOIPChannelUID;

if (_server == "" || {_channel == ""}) exitWith {""};

format ["%1:%2", _server, _channel] // return
