#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a missed call.
 *
 * Arguments:
 * 0: Class name of the phone <STRING>
 * 1: Number of the caller <STRING>
 * 2: Somebody else is still calling <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * ["ACE_Phone_1", "12345678", false] call ace_phone_fnc_handleMissedCall
 *
 * Public: No
 */

params ["_device", "_number", ["_isCalled", false]];

(GVAR(unread) getOrDefault [_device, [], true]) pushBack _number;

// Zeus only notices calls for their own phone once they don't control another unit anymore
if !(_device in GVAR(carried)) exitWith {};

// The caller is only shown on the display. The tone follows after the last call
if (!_isCalled) then {
    [{
        // Has been given away, was switched off or rings again in the meantime
        if (!(_this in GVAR(carried)) || {!IS_ON(_this)} || {_this in GVAR(ringing)}) exitWith {};

        [false, false] call FUNC(playAlert);
    }, _device, MISSED_CALL_DELAY] call CBA_fnc_waitAndExecute;
};

call FUNC(updateDisplay);
