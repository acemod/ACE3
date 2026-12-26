#include "script_component.hpp"

if (!hasInterface) exitWith {};

["vehicle", {
    params ["_unit"];

    if (!XGVAR(lowerInVehicles)) exitWith {};

    if (isNull objectParent _unit) then {
        call FUNC(restoreVolume);
    } else {
        call FUNC(lowerVolume);
    };
}] call CBA_fnc_addPlayerEventHandler;

// Self-calling reminder
[FUNC(remind), [], REMINDER_DELAY] call CBA_fnc_waitAndExecute;

// Restore volume on respawn
ace_player addEventHandler ["Respawn", FUNC(restoreVolume)];
