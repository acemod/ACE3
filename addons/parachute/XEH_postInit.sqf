#include "script_component.hpp"
/*
 * Author: Garth 'L-H' de Wet
 * Initialises the parachute system.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * None
 *
 * Public: No
 */

if (!hasInterface) exitWith {};

// Handle reserve chute based on current backpack (fires when parachute opens too)
["loadout", LINKFUNC(handleReserve), true] call CBA_fnc_addPlayerEventHandler;

// Don't show vanilla speed and height when in expert mode
["ace_infoDisplayChanged", LINKFUNC(handleInfoDisplayChanged)] call CBA_fnc_addEventHandler;

["vehicle", LINKFUNC(handleFailureChance)] call CBA_fnc_addPlayerEventHandler;
