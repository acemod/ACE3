#include "..\script_component.hpp"
/*
 * Author: Rocko, Ruthberg
 * Dismounts the concertina wire.
 *
 * Arguments:
 * 0: Wire <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * cursorObject call ace_concertina_wire_fnc_dismountSuccess
 *
 * Public: No
 */

params ["_wire"];

{
    _wire animate [_x, 1];
} forEach WIRE_FAST;

[{
    params ["_wire", "_idPFH"];

    if (_wire animationPhase "wire_2" == 1) then {
        _idPFH call CBA_fnc_removePerFrameHandler;

        private _dir = getDir _wire;
        private _pos = getPosASL _wire;

        private _wirecoil = "ACE_ConcertinaWireCoil" createVehicle [0, 0, 0];

        deleteVehicle _wire;

        _wirecoil setDir _dir;
        _wirecoil setPosASL _pos;
        _wirecoil setVelocity [0, 0, 0];
    };
}, 0, _wire] call CBA_fnc_addPerFrameHandler;
