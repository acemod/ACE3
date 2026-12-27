#include "..\script_component.hpp"
/*
 * Author: GitHawk, Zorn
 * Takes a nozzle either from a water source or from the ground.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Water Source or Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_rewater_fnc_takeNozzle
 *
 * Public: No
 */

params ["_unit", "_object"];

[
    GVAR(progressDuration),
    [_unit, _object],
    {
        (_this select 0) params ["_unit", "_object"];

        private _nozzle = _object;

        // Func is called on water source
        if (typeOf _object != QGVAR(nozzle)) then {
            private _source = _object;
            _nozzle = QGVAR(nozzle) createVehicle [0, 0, 0];

            private _ropeTarget = _source;

            // Ropes can only start at vehicles
            if !(_source isKindOf "AllVehicles") then {
                private _helper = QGVAR(helper) createVehicle [0, 0, 0];

                [QEGVAR(common,hideObjectGlobal), [_helper, true]] call CBA_fnc_serverEvent;

                if ((getText (configOf _source >> "simulation")) == "thingX") then {
                    _helper attachTo [_source, [0, 0, 0]];
                } else {
                    _helper setPosWorld (getPosWorld _source);
                    _helper setDir (getDir _source);
                    _helper setVectorUp (vectorUp _source);
                };

                _nozzle setVariable [QGVAR(helper), _helper, true];
                _ropeTarget = _helper;
            };

            // Select closest hook
            private _hooks = _source call FUNC(getHooks);
            private _hookDistances = _hooks apply {_unit distance (_source modelToWorld _x)};
            private _attachPos = _hooks select (_hookDistances find selectMin _hookDistances);

            _nozzle attachTo [_unit, [-0.02, 0.05, -0.12], "righthandmiddle1"];

            private _hoseLength = _source getVariable [QGVAR(hoseLength), GVAR(hoseLength)];
            private _rope = ropeCreate [_ropeTarget, _attachPos, _nozzle, [0, -0.20, 0.12], _hoseLength, [], [], QGVAR(hose)];
            _nozzle setVariable [QGVAR(rope), _rope, true];
            _nozzle setVariable [QGVAR(attachPos), _attachPos, true];
            _nozzle setVariable [QGVAR(source), _source, true];

            [_source, "blockEngine", QUOTE(ADDON), true] call EFUNC(common,statusEffect_set);
            _source setVariable [QGVAR(isConnected), true, true];
            _source setVariable [QGVAR(ownedNozzle), _nozzle, true];

            // Prevent moving the water source while the hose is out
            _source setVariable [QGVAR(canCarryLast), _source getVariable [QEGVAR(dragging,canCarry), false], true];
            _source setVariable [QGVAR(canDragLast), _source getVariable [QEGVAR(dragging,canDrag), false], true];

            _source setVariable [QEGVAR(dragging,canCarry), false, true];
            _source setVariable [QEGVAR(dragging,canDrag), false, true];

            // Server handles pumping and cleanup
            [QGVAR(monitorNozzle), [_source, _nozzle]] call CBA_fnc_serverEvent;
        } else {
            _nozzle attachTo [_unit, [-0.02, 0.05, -0.12], "righthandmiddle1"];
        };

        // Don't allow other players to take nozzle
        [_unit, _nozzle] call EFUNC(common,claim);

        _unit setVariable [QGVAR(nozzle), _nozzle, true];
        _unit setVariable [QGVAR(isCarryingNozzle), true, true];

        // Holster weapon
        _unit setVariable [QGVAR(selectedWeapon), currentWeapon _unit];
        _unit call EFUNC(common,fixLoweredRifleAnimation);
        _unit call EFUNC(common,putWeaponAway);

        [_unit, "forceWalk", QUOTE(ADDON), true] call EFUNC(common,statusEffect_set);
        [_unit, "blockThrow", QUOTE(ADDON), true] call EFUNC(common,statusEffect_set);

        [_unit, _nozzle] call FUNC(startNozzleInHandsPFH);
    },
    {
        // Drop nozzle on ground, as it could have just been disconnected from an object
        (_this select 0) params ["", "_object"];

        if (typeOf _object == QGVAR(nozzle) && {isNull (_object getVariable [QEGVAR(common,owner), objNull])}) then {
            [objNull, _object] call FUNC(dropNozzle);
        };
    },
    LLSTRING(takeNozzleAction),
    {(_this select 0) call FUNC(canTakeNozzle)},
    [INTERACT_EXCEPTIONS_NOZZLE]
] call EFUNC(common,progressBar);
