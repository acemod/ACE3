#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Tells all clients in which areas explosives can't be detonated by phones.
 * Must be called on the server.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_publishBlockedAreas
 *
 * Public: No
 */

private _areas = ((values GVAR(receptionAreas)) select {_x select 2}) apply {[_x select 0, _x select 3, _x select 4]};

if (_areas isEqualTo GVAR(blockedAreas)) exitWith {};

GVAR(blockedAreas) = _areas;
publicVariable QGVAR(blockedAreas);
