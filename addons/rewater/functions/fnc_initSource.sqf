#include "..\script_component.hpp"
/*
 * Author: Dystopian, Zorn
 * Adds rewater menu and event handlers to an object that isn't a water source in config.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * cursorObject call ace_rewater_fnc_initSource
 *
 * Public: No
 */

params ["_source"];
TRACE_2("init",_source,typeOf _source);

// Event is only relevant where the object is local, but locality can change
if (_source isKindOf "AllVehicles") then {
    _source addEventHandler ["RopeBreak", {call FUNC(handleRopeBreak)}];
};

if (!hasInterface) exitWith {};

[_source] call FUNC(addMenu);
_source call FUNC(addSharedActions);
