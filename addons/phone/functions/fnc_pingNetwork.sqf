#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Phones that are switched on transmit from time to time to stay connected to the network.
 * Runs every second on the server.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_pingNetwork
 *
 * Public: No
 */

// The setting can be changed during a mission
if (GVAR(pingInterval) != GVAR(lastPingInterval)) then {
    GVAR(lastPingInterval) = GVAR(pingInterval);

    {
        _y set ["nextPing", -1];
    } forEach GVAR(sims);
};

if (GVAR(pingInterval) == 0) exitWith {};

private _interval = GVAR(pingInterval) * 60;

{
    private _nextPing = _y get "nextPing";

    if (_nextPing > CBA_missionTime) then {continue};

    // Between half and one and a half intervals, new phones start at any time in the first one
    _y set ["nextPing", CBA_missionTime + ([_interval / 2 + random _interval, random _interval] select (_nextPing == -1))];

    if (_nextPing != -1 && {_y get "isOn"}) then {
        [_x] call FUNC(transmit);
    };
} forEach GVAR(sims);
