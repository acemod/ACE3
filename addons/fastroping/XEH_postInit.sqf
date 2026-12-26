#include "script_component.hpp"

[QGVAR(deployRopes), LINKFUNC(deployRopes)] call CBA_fnc_addEventHandler;

[QGVAR(startFastRope), {
    [LINKFUNC(fastRopeServerPFH), 0, _this] call CBA_fnc_addPerFrameHandler;
}] call CBA_fnc_addEventHandler;

if (isServer) then {
    ["Air", "init", {
        if (!GVAR(autoAddFRIES)) exitWith {};
        params ["_vehicle"];
        if (isNumber (configOf _vehicle >> QGVAR(enabled)) && {isNil {_vehicle getVariable [QGVAR(FRIES), nil]}}) then {
            [_vehicle] call FUNC(equipFRIES);
        };
    }, true, ["ACE_friesBase"], true] call CBA_fnc_addClassEventHandler;
};

// Handles the Vanilla respawn module
[missionNamespace, "respawn", {
    params ["_vehicle"];

    if !(_vehicle getVariable [QGVAR(addFRIESOnRespawn), false]) exitWith {};

    _vehicle call FUNC(equipFRIES);
}] call BIS_fnc_addScriptedEventHandler;

#ifdef DRAW_FASTROPE_INFO
addMissionEventHandler ["Draw3D", {
    if !(cursorObject isKindOf "Air") exitWith {};
    private _config = configOf cursorObject;
    private _enabled = getNumber (_config >> QGVAR(enabled));
    drawIcon3D ["", [.5,.5,1,1], (ASLToAGL getPosASL cursorObject), 0.5, 0.5, 0, format ["%1 = %2", typeOf cursorObject, _enabled], 0.5, 0.025, "TahomaB"];
    if (_enabled > 0) then {
        {
            private _hookAttachment = cursorObject getVariable [QGVAR(FRIES), cursorObject];
            private _ropeOrigin = if (_x isEqualType []) then {_x} else {_hookAttachment selectionPosition _x};
            drawIcon3D ["", [1,.5,.5,1], (_hookAttachment modelToWorld _ropeOrigin), 0.5, 0.5, 0, format ["Rope: %1", _forEachIndex], 0.5, 0.025, "TahomaB"];
        } forEach (getArray (_config >> QGVAR(ropeOrigins)));
    };
    if (_enabled == 2) then {
        drawIcon3D ["", [.5,1,.5,1], (cursorObject modelToWorld getArray (_config >> QGVAR(friesAttachmentPoint))), 0.5, 0.5, 0, format ["Fries: %1", getText (_config >> QGVAR(friesType))], 0.5, 0.025, "TahomaB"];
    };
}];
#endif
