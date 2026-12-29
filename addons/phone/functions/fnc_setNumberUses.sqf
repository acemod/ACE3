#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Changes how often a phone number that was registered with ace_phone_fnc_registerNumber can still be used.
 * Must be called on the server, does nothing on clients.
 *
 * Arguments:
 * 0: Number <STRING>
 * 1: Uses, -1 for unlimited <NUMBER>
 * 2: Add to the remaining uses instead of replacing them, can be negative. Unlimited numbers stay unlimited <BOOL> (default: false)
 *
 * Return Value:
 * Number is registered <BOOL>
 *
 * Example:
 * ["5550123", 2, true] call ace_phone_fnc_setNumberUses
 *
 * Public: Yes
 */

params [["_number", "", [""]], ["_uses", USES_UNLIMITED, [0]], ["_isRelative", false, [false]]];

if (!isServer) exitWith {false};

private _service = GVAR(services) get (_number call FUNC(sanitizeNumber));

if (isNil "_service") exitWith {
    WARNING_1("Number [%1] is not registered",_number);

    false // return
};

_uses = round _uses;

if (_isRelative) then {
    private _remaining = _service get "uses";

    _uses = [(_remaining + _uses) max 0, USES_UNLIMITED] select (_remaining == USES_UNLIMITED);
};

_service set ["uses", _uses max USES_UNLIMITED];

true // return
