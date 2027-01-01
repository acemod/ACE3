#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if the player can look at and operate the wristwatch.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Wristwatch can be shown <BOOL>
 *
 * Example:
 * call ace_wristwatch_fnc_canShow
 *
 * Public: No
 */

[ACE_player] call FUNC(hasWatch) && {ACE_player call EFUNC(common,isAwake)}
