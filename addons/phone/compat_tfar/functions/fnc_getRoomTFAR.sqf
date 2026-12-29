#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the TeamSpeak server and channel of the player. Players can only hear each other if both are the same.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Server and channel, empty if the player is not connected <STRING>
 *
 * Example:
 * call ace_phone_fnc_getRoomTFAR
 *
 * Public: No
 */

if !(call TFAR_fnc_isTeamSpeakPluginEnabled) exitWith {""};

format ["%1:%2", call TFAR_fnc_getTeamSpeakServerUID, call TFAR_fnc_getTeamSpeakChannelID] // return
