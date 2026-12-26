#include "script_component.hpp"

[QGVAR(handoff), LINKFUNC(handleHandoff)] call CBA_fnc_addEventHandler;

if (!hasInterface) exitWith {};

["up", {
    [[0, 0, 1], ACE_player] call FUNC(MCLOS_buttonPressed)
}, {
    [[0, 0, -1], ACE_player] call FUNC(MCLOS_buttonPressed)
}] call FUNC(keybind_add);
["down", {
    [[0, 0, -1], ACE_player] call FUNC(MCLOS_buttonPressed)
}, {
    [[0, 0, 1], ACE_player] call FUNC(MCLOS_buttonPressed)
}] call FUNC(keybind_add);
["left", {
    [[-1, 0, 0], ACE_player] call FUNC(MCLOS_buttonPressed)
}, {
    [[1, 0, 0], ACE_player] call FUNC(MCLOS_buttonPressed)
}] call FUNC(keybind_add);
["right", {
    [[1, 0, 0], ACE_player] call FUNC(MCLOS_buttonPressed)
}, {
    [[-1, 0, 0], ACE_player] call FUNC(MCLOS_buttonPressed)
}] call FUNC(keybind_add);

["ace_settingsInitialized", {
    ["turret", LINKFUNC(gps_setupVehicle), false] call CBA_fnc_addPlayerEventHandler;
    ["vehicle", LINKFUNC(gps_setupVehicle), true] call CBA_fnc_addPlayerEventHandler; // only one of these needs the retro flag

    // Add UAV Control Compatibility
    ["ACE_controlledUAV", {
        params ["_UAV", "_seatAI", "_turret", "_position"];
        TRACE_4("ACE_controlledUAV EH",_UAV,_seatAI,_turret,_position);
        if (!isNull _seatAI) then {
            [_seatAI] call FUNC(gps_setupVehicle);
        };
    }] call CBA_fnc_addEventHandler;
}] call CBA_fnc_addEventHandler;

// MCLOS - Mouse Input
["lock", {
    if (GVAR(MCLOS_mouseInput)) exitWith { GVAR(MCLOS_mouseInput) = false; };
    GVAR(MCLOS_mouseInput) = true;
    call FUNC(MCLOS_mouseInput);
}, {
    GVAR(MCLOS_mouseInput) = false;
}] call EFUNC(missileguidance,keybind_add);
