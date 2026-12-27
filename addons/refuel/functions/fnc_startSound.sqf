#include "..\script_component.hpp"
/*
 * Author: Zorn
 * Plays the start sound of a nozzle, followed by a looped sound until FUNC(stopSound) is called. Handled by the server.
 *
 * Arguments:
 * 0: Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call ace_refuel_fnc_startSound
 *
 * Public: No
 */

params ["_nozzle"];

if (!isServer) exitWith {
    [QGVAR(startSound), [_nozzle]] call CBA_fnc_serverEvent;
};

// Could have been stopped or deleted before the event was handled
if (isNull _nozzle) exitWith {};

TRACE_1("startSound",_nozzle);

if (isNil {_nozzle getVariable QGVAR(soundID)}) then {
    _nozzle addEventHandler ["Deleted", {
        params ["_nozzle"];

        deleteVehicle (_nozzle getVariable [QGVAR(soundSource), objNull]);
    }];
};

deleteVehicle (_nozzle getVariable [QGVAR(soundSource), objNull]);

// Changes every time the sound is started or stopped, so that a loop from a previous start isn't created
private _soundID = (_nozzle getVariable [QGVAR(soundID), 0]) + 1;
_nozzle setVariable [QGVAR(soundID), _soundID];

// No random pitch, as the loop has to continue seamlessly
[_nozzle, QGVAR(nozzle_start), nil, true, false, false] call CBA_fnc_globalSay3D;

[{
    params ["_nozzle", "_soundID"];

    if (isNull _nozzle || {(_nozzle getVariable [QGVAR(soundID), 0]) != _soundID}) exitWith {};

    // Sound sources are looped and synchronized for JIP by the engine
    private _soundSource = createSoundSource [QGVAR(nozzleLoop), ASLToAGL getPosASL _nozzle, [], 0];
    _soundSource attachTo [_nozzle, [0, 0, 0]];
    _nozzle setVariable [QGVAR(soundSource), _soundSource];
}, [_nozzle, _soundID], NOZZLE_LOOP_DELAY] call CBA_fnc_waitAndExecute;
