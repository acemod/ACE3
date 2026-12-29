#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds an area with bad or no reception. Phones without reception can't call, be called or send messages, and get messages later.
 * If areas overlap, the lowest value counts. Must be called on the server.
 *
 * Arguments:
 * 0: Area: trigger, marker, location or [center, a, b, angle, is rectangle, height] <OBJECT, STRING, LOCATION or ARRAY>
 * 1: Highest number of bars from 0 (no reception) to 5 <NUMBER> (default: 0)
 * 2: Explosives in the area can't be detonated by phones either <BOOL> (default: false)
 * 3: Object that causes it, e.g. a jammer. The area is removed once it is destroyed <OBJECT> (default: objNull)
 *
 * Return Value:
 * ID of the area, -1 if it is invalid <NUMBER>
 *
 * Example:
 * [[jammer, 200, 200], 0, true, jammer] call ace_phone_fnc_addReceptionArea
 *
 * Public: Yes
 */

params [["_area", "", ["", objNull, locationNull, []]], ["_reception", 0, [0]], ["_blocksExplosives", false, [false]], ["_source", objNull, [objNull]]];

if (!isServer) exitWith {-1};

private _isValid = switch (true) do {
    case (_area isEqualType ""): {_area in allMapMarkers};
    case (_area isEqualType []): {count _area > 2};
    default {!isNull _area};
};

if (!_isValid) exitWith {
    ERROR_1("Area [%1] doesn't exist",_area);

    -1 // return
};

GVAR(receptionAreaCount) = GVAR(receptionAreaCount) + 1;
GVAR(receptionAreas) set [GVAR(receptionAreaCount), [_area, 0 max round _reception min RECEPTION_MAX, _blocksExplosives, _source, !isNull _source]];

call FUNC(publishBlockedAreas);
call FUNC(updateReception);

GVAR(receptionAreaCount) // return
