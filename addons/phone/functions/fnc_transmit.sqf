#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Lets a phone transmit for a few seconds.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Number of a phone <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["12345678"] call ace_phone_fnc_transmit
 *
 * Public: No
 */

params ["_number"];

GVAR(shortTransmissions) set [_number, CBA_missionTime + TRANSMISSION_SHORT];
