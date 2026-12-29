#include "..\script_component.hpp"
/*
 * Author: GitHawk et.al., Zorn
 * Calculates a connection point and connects the nozzle to an object.
 * With code from ace_attach
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Object to fill <OBJECT>
 * 2: Visual Position ASL <ARRAY>
 * 3: Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject, [0, 0, 0], _nozzle] call ace_rewater_fnc_connectNozzleAction
 *
 * Public: No
 */

params ["_unit", "_sink", "_startingPosASL", "_nozzle"];

private _bestPosASL = [];
private _bestPosDistance = 1e38;

{
    private _endPosASL = _x;
    // [_startingPosASL, _endPosASL, [1,0,0,1]] call EFUNC(common,addLineToDebugDraw); // Debug scan lines
    private _intersections = lineIntersectsSurfaces [_startingPosASL, _endPosASL, _unit];
    {
        _x params ["_intersectPosASL", "", "_intersectObject"];

        if (_intersectObject == _sink) then {
            private _distance = _startingPosASL distance _intersectPosASL;

            if (_distance < _bestPosDistance) then {
                _bestPosDistance = _distance;
                _bestPosASL = _intersectPosASL;
            };
        };
    } forEach _intersections;
} forEach [
    // Shoot rays towards player's view angle and see which spot is closest
    _startingPosASL vectorAdd (((positionCameraToWorld [0, 0, 0]) vectorFromTo (positionCameraToWorld [0, 0, 1])) vectorMultiply 3),
    _startingPosASL vectorAdd (((positionCameraToWorld [0, 0, 0]) vectorFromTo (positionCameraToWorld [-0.25, 0, 1])) vectorMultiply 3),
    _startingPosASL vectorAdd (((positionCameraToWorld [0, 0, 0]) vectorFromTo (positionCameraToWorld [0.25, 0, 1])) vectorMultiply 3),
    _startingPosASL vectorAdd (((positionCameraToWorld [0, 0, 0]) vectorFromTo (positionCameraToWorld [0, -0.25, 1])) vectorMultiply 3),
    _startingPosASL vectorAdd (((positionCameraToWorld [0, 0, 0]) vectorFromTo (positionCameraToWorld [-0.25, -0.25, 1])) vectorMultiply 3),
    _startingPosASL vectorAdd (((positionCameraToWorld [0, 0, 0]) vectorFromTo (positionCameraToWorld [0.25, -0.25, 1])) vectorMultiply 3),
    _sink modelToWorldWorld [0, 0, 0], // Try old method of just using model center
    _sink modelToWorldWorld [0, 0, -0.5]
];

// Checks (too close to center or can't attach)
if (_bestPosASL isEqualTo []) exitWith {
    [LSTRING(failed), nil, _unit] call EFUNC(common,displayTextStructured);
};

// Move it out slightly, for visibility sake (better to look a little funny than be embedded//sunk in the hull and be useless)
_bestPosASL = _bestPosASL vectorAdd ((_bestPosASL vectorFromTo _startingPosASL) vectorMultiply 0.05);

// Don't connect to objects that are too far away
private _source = _nozzle getVariable [QGVAR(source), objNull];

if ((_source getVariable [QGVAR(hoseLength), GVAR(hoseLength)]) < _bestPosASL distance (_source modelToWorldWorld (_nozzle getVariable [QGVAR(attachPos), [0, 0, 0]]))) exitWith {
    [LSTRING(hint_TooFar), 2, _unit] call EFUNC(common,displayTextStructured);
};

private _attachPosModel = _sink worldToModel (ASLToAGL _bestPosASL);

[
    GVAR(progressDuration),
    [_unit, _nozzle, _sink, _attachPosModel],
    {
        (_this select 0) params ["_unit", "_nozzle", "_sink", "_endPosTestOffset"];

        _unit setVariable [QGVAR(nozzle), nil, true];
        _unit setVariable [QGVAR(isCarryingNozzle), nil, true];

        private _source = _nozzle getVariable [QGVAR(source), objNull];

        detach _nozzle;
        _nozzle attachTo [_sink, _endPosTestOffset];

        _endPosTestOffset params ["_x", "_y"];

        (boundingBoxReal _sink) params ["_ll", "_rr"];
        _ll set [2, 0];
        _rr set [2, 0];
        _ll params ["_x1", "_y1"];
        _rr params ["_x2", "_y2"];

        private _c1 = _ll vectorCos _endPosTestOffset;
        private _c2 = _ll vectorCos [_x1, _y2, 0];
        private _cn = (_ll vectorCrossProduct [0, 0, 1]) vectorCos _endPosTestOffset;
        private _dirAndUp = if (_c1 > _c2 && (_cn > 0)) then {
            [[1, 0, 0.8], [0, 0, 1]]
        } else {
            _c1 = [_x1, _y2, 0] vectorCos _endPosTestOffset;
            _c2 = [_x1, _y2, 0] vectorCos _rr;
            _cn = ([_x1, _y2, 0] vectorCrossProduct [0, 0, 1]) vectorCos _endPosTestOffset;

            if (_c1 > _c2 && (_cn > 0)) then {
                [[0, -1, 0.8], [0, 0, 1]]
            } else {
                _c1 = _rr vectorCos _endPosTestOffset;
                _c2 = _rr vectorCos [_x2, _y1, 0];
                _cn = (_rr vectorCrossProduct [0, 0, 1]) vectorCos _endPosTestOffset;

                if (_c1 > _c2 && (_cn > 0)) then {
                    [[-1, 0, 0.8], [0, 0, 1]]
                } else {
                    [[0, 1, 0.8], [0, 0, 1]]
                };
            };
        };

        [QEGVAR(common,setVectorDirAndUp), [_nozzle, _dirAndUp], _nozzle] call CBA_fnc_targetEvent;

        _nozzle setVariable [QGVAR(sink), _sink, true];
        _nozzle setVariable [QGVAR(isConnected), true, true];
        _sink setVariable [QGVAR(nozzle), _nozzle, true];

        // Reset water counter
        _source setVariable [QGVAR(waterCounter), 0, true];
        _nozzle setVariable [QGVAR(waterCounter), 0, true];

        // Let other players access nozzle
        [objNull, _nozzle] call EFUNC(common,claim);

        // Does nothing if the server already handles the nozzle
        [QGVAR(monitorNozzle), [_source, _nozzle]] call CBA_fnc_serverEvent;

        if ([_unit, _nozzle] call FUNC(canTurnOn)) then {
            [_unit, _nozzle] call FUNC(turnOn);
        } else {
            [LSTRING(couldNotTurnOn), nil, _unit] call EFUNC(common,displayTextStructured);
        };
    },
    {},
    LLSTRING(connectAction),
    {
        (_this select 0) params ["_unit", "_nozzle", "_sink"];

        // Nozzle could be lost or object could be used by someone else in the meantime
        (_unit getVariable [QGVAR(nozzle), objNull]) == _nozzle &&
        {[_sink, _nozzle] call FUNC(canConnectNozzle)}
    },
    [INTERACT_EXCEPTIONS]
] call EFUNC(common,progressBar);
