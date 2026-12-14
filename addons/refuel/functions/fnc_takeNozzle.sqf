#include "..\script_component.hpp"
/*
 * Author: GitHawk
 * Takes a fuel nozzle either from a fuel truck/station or from the ground.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Fuel Source or Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject] call ace_refuel_fnc_takeNozzle
 *
 * Public: No
 */

params ["_unit", "_object"];

[
    GVAR(progressDuration),
    [_unit, _object],
    {
        (_this select 0) params ["_unit", "_object"];

        private _source = _object;
        private _nozzle = _object;

        // Func is called on nozzle either connected or on ground
        if (typeOf _object isEqualTo QGVAR(fuelNozzle) || {_object getVariable [QGVAR(jerryCan), false]}) then {
            _source = _nozzle getVariable QGVAR(source);

            if (_nozzle getVariable [QGVAR(jerryCan), false]) then {
                _nozzle attachTo [_unit, [0, 1, 0], "pelvis"];
            } else {
                _nozzle attachTo [_unit, [-0.02, 0.05, -0.12], "righthandmiddle1"];
            };

            // Don't allow other players to take nozzle
            [_unit, _nozzle] call EFUNC(common,claim);
        } else {
            // Func is called on fuel truck
            _nozzle = QGVAR(fuelNozzle) createVehicle [0, 0, 0];
            _nozzle attachTo [_unit, [-0.02, 0.05, -0.12], "righthandmiddle1"];

            // Don't allow other players to take nozzle
            [_unit, _nozzle] call EFUNC(common,claim);

            private _ropeTarget = _source;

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

            private _attachPos = _source getVariable [QGVAR(hooks), getArray (configOf _source >> QGVAR(hooks))];

            if (_attachPos isEqualTo []) then {
                _attachPos = [[0, 0, 0]];
            };

            if (count _attachPos == 1) then {
                _attachPos = _attachPos select 0;
            } else {
                // Select closest hook
                private _hookDistances = _attachPos apply {_unit distance (_source modelToWorld _x)};
                _attachPos = _attachPos select (_hookDistances find selectMin _hookDistances);
            };

            private _hoseLength = _source getVariable [QGVAR(hoseLength), GVAR(hoseLength)];
            private _rope = ropeCreate [_ropeTarget, _attachPos, _nozzle, [0, -0.20, 0.12], _hoseLength, [], [], QGVAR(fuelHose)];
            _nozzle setVariable [QGVAR(rope), _rope, true];
            _nozzle setVariable [QGVAR(attachPos), _attachPos, true];
            _nozzle setVariable [QGVAR(source), _source, true];

            [_source, "blockEngine", QUOTE(ADDON), true] call EFUNC(common,statusEffect_set);
            _source setVariable [QGVAR(isConnected), true, true];
            _source setVariable [QGVAR(ownedNozzle), _nozzle, true];

            // Prevent moving the fuel source while the hose is out
            _source setVariable [QGVAR(canCarryLast), _source getVariable [QEGVAR(dragging,canCarry), false], true];
            _source setVariable [QGVAR(canDragLast),  _source getVariable [QEGVAR(dragging,canDrag),  false], true];

            _source setVariable [QEGVAR(dragging,canCarry), false, true];
            _source setVariable [QEGVAR(dragging,canDrag), false, true];
        };

        _unit setVariable [QGVAR(nozzle), _nozzle, true];
        _unit setVariable [QGVAR(isRefueling), true, true];

        // Holster weapon
        _unit setVariable [QGVAR(selectedWeaponOnRefuel), currentWeapon _unit];
        _unit call EFUNC(common,fixLoweredRifleAnimation);
        _unit action ["SwitchWeapon", _unit, _unit, [_unit] call EFUNC(common,getWeaponIndexEmpty)];

        [_unit, "forceWalk", QUOTE(ADDON), true] call EFUNC(common,statusEffect_set);
        [_unit, "blockThrow", QUOTE(ADDON), true] call EFUNC(common,statusEffect_set);

        [_unit, _nozzle] call FUNC(startNozzleInHandsPFH);
    },
    {
        // Drop nozzle on ground (if it exists)
        private _object = _this select 0 select 1;

        if (typeOf _object isEqualTo QGVAR(fuelNozzle) || {_object getVariable [QGVAR(jerryCan), false]}) then {
            (_this select 0) call FUNC(dropNozzle);
        };
    },
    localize ([LSTRING(takeNozzleAction), LSTRING(takeFuelCanisterAction)] select (_object getVariable [QGVAR(jerryCan), false])),
    {(_this select 0) call FUNC(canTakeNozzle)},
    [INTERACT_EXCEPTIONS_REFUELING]
] call EFUNC(common,progressBar);
