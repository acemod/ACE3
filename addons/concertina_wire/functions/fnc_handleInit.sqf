#include "..\script_component.hpp"
/*
 * Author: Rocko, johnb43
 * Handles wire init.
 *
 * Arguments:
 * 0: Wire <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * cursorObject call ace_concertina_wire_fnc_handleInit
 *
 * Public: No
 */

params [["_wire", objNull, [objNull]]];

if (!isNull _wire && {GVAR(wires) pushBackUnique _wire != -1}) then {
    _wire addEventHandler ["HandleDamage", {call FUNC(handleDamage)}];
};

if (!isNil QGVAR(wireLoop) || {GVAR(wires) isEqualTo []}) exitWith {};

GVAR(wireLoop) = [{
    GVAR(wires) = GVAR(wires) select {!isNull _x};

    if (GVAR(wires) isEqualTo [] || {GVAR(tirePunctureProbability) == 0 && GVAR(wireTangledProbability) == 0}) exitWith {
        (_this select 1) call CBA_fnc_removePerFrameHandler;

        GVAR(wireLoop) = nil;
    };

    {
        private _wire = _x;
        private _vehicles = ([getPos _wire, 10, 10, 0, false, 5] nearEntities [["Car", "Motorcycle", "Tank"], false, true, false]) select {local _x && {isDamageAllowed _x} && {abs speed _x > 0.25}};

        if (_vehicles isEqualTo []) then {
            continue;
        };

        (boundingBoxReal _wire) params ["_min", "_max"];

        // Take wire length into account, as not necessarily fully deployed
        if (_wire isKindOf "ACE_ConcertinaWire") then {
            _min set [1, (_wire selectionPosition "deploy") select 1];
        };

        // Get the area that the wire covers in its model space
        // Models can have different scaling factors for each axis; inArea requires side / 2, hence the 0.5
        private _scaleVectorHalf = [0.5 / vectorMagnitude vectorSideVisual _wire, 0.5 / vectorMagnitude vectorDirVisual _wire, 0.5 / vectorMagnitude vectorUpVisual _wire];
        private _rectangle = (_max vectorDiff _min) vectorMultiply _scaleVectorHalf;
        private _area = [[0, 0, 0], _rectangle select 0, _rectangle select 1, 0, true, _rectangle select 2];

        {
            private _vehicle = _x;
            private _isTank = _vehicle isKindOf "Tank";
            private _hitSelections = if (_isTank) then {
                GVAR(trackHitSelections) getOrDefaultCall [typeOf _vehicle, {
                    (getAllHitPointsDamage _vehicle) params [["_hitPoints", []], ["_hitSelections", []]];

                    private _trackHitSelections = [];

                    {
                        private _trackSelection = _x;
                        private _index = _hitPoints findIf {_x == _trackSelection};

                        if (_index != -1) then {
                            _trackHitSelections pushBack (_hitSelections select _index);
                        };
                    } forEach ["hitltrack", "hitrtrack"];

                    _trackHitSelections
                }, true]
            } else {
                (_vehicle call EFUNC(common,getWheelHitPointsWithSelections)) select 1
            };

            if (_hitSelections isEqualTo []) then {
                continue;
            };

            {
                if (_vehicle getVariable [QGVAR(wireTangled), false] && {_vehicle getHit _x >= 1}) then {
                    continue;
                };

                if ((_wire worldToModel (_vehicle modelToWorld (_vehicle selectionPosition [_x, "HitPoints", "AveragePoint"]))) inArea _area) then {
                    if (!_isTank && {random 1 <= GVAR(tirePunctureProbability)} && {_vehicle getHit _x < 1}) then {
                        _vehicle setHit [_x, 1];
                    };

                    if (random 1 <= GVAR(wireTangledProbability) && {!(_vehicle getVariable [QGVAR(wireTangled), false])}) then {
                        _vehicle setVariable [QGVAR(wireTangled), true, true];

                        [_vehicle, "blockEngine", QUOTE(ADDON), true] call EFUNC(common,statusEffect_set);
                    };
                };
            } forEach _hitSelections;

            // TODO: Create broken geoless wire (two version)
        } forEach _vehicles;
    } forEach GVAR(wires);
}, 0.1] call CBA_fnc_addPerFrameHandler;
