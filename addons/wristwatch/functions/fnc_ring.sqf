#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Rings the wristwatch of the player. It beeps once a second, until a button is pressed, the player looks at the watch or takes it off.
 * A muted watch only gives a single short beep.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_wristwatch_fnc_ring
 *
 * Public: No
 */

if !([ACE_player] call FUNC(hasWatch)) exitWith {};

if (GVAR(muted)) exitWith {
    [QPATHTO_R(sounds\button.ogg), BUTTON_DISTANCE] call FUNC(playSound);
};

GVAR(ringEndTime) = CBA_missionTime + RING_DURATION;

// Already ringing, or silenced less than a second ago
if (GVAR(ringPFH) != -1) exitWith {};

// First beep in the next frame, then one a second
GVAR(ringPFH) = [{
    params ["", "_pfhID"];

    if (CBA_missionTime >= GVAR(ringEndTime) || {!([ACE_player] call FUNC(hasWatch))}) exitWith {
        GVAR(ringEndTime) = -1;
        GVAR(ringPFH) = -1;
        _pfhID call CBA_fnc_removePerFrameHandler;
    };

    [QPATHTO_R(sounds\beep.ogg), RING_DISTANCE] call FUNC(playSound);
}, 1] call CBA_fnc_addPerFrameHandler;
