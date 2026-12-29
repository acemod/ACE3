#include "..\script_component.hpp"
/*
 * Author: GitHawk, QuantX, johnb43, Zorn
 * Handles pumping and cleanup for as long as the nozzle is out.
 * Run on server only.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 * 1: Nozzle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, _nozzle] call ace_rewater_fnc_monitorNozzle
 *
 * Public: No
 */

if (!isServer) exitWith {};

params ["_source", "_nozzle"];
TRACE_2("monitorNozzle",_source,_nozzle);

// Event is raised when taking and when connecting the nozzle, in case the nozzle was not yet known to the server the first time
if (isNull _nozzle || {_nozzle getVariable [QGVAR(isMonitored), false]}) exitWith {};

_nozzle setVariable [QGVAR(isMonitored), true];

// Does nothing if pumping was already stopped, e.g. by FUNC(removeNozzle)
_nozzle addEventHandler ["Deleted", {
    params ["_nozzle"];

    [_nozzle, "disconnected"] call FUNC(stopPump);
}];

[{
    params ["_args", "_pfhID"];
    _args params ["_source", "_nozzle", "_rope", "_helper"];

    if (isNull _nozzle) exitWith {
        // Nozzle was deleted by something else, FUNC(removeNozzle) resets the variable
        if (isNull _source || {!isNil {_source getVariable QGVAR(ownedNozzle)} && {isNull (_source getVariable QGVAR(ownedNozzle))}}) then {
            [_source, _rope, _helper] call FUNC(releaseSource);
        };

        _pfhID call CBA_fnc_removePerFrameHandler;
    };

    if (!alive _source) exitWith {
        [_nozzle] call FUNC(removeNozzle);

        _pfhID call CBA_fnc_removePerFrameHandler;
    };

    private _sink = _nozzle getVariable [QGVAR(sink), objNull];

    if (_nozzle getVariable [QGVAR(isConnected), false] && {!alive _sink}) exitWith {
        [objNull, _nozzle] call FUNC(disconnect);
    };

    if (alive _sink && {_nozzle getVariable [QGVAR(isPumping), false]}) then {
        [_source, _sink, _nozzle] call FUNC(pump);
    } else {
        _nozzle setVariable [QGVAR(lastTickMissionTime), nil];
    };
}, 1, [
    _source,
    _nozzle,
    _nozzle getVariable [QGVAR(rope), objNull],
    _nozzle getVariable [QGVAR(helper), objNull]
]] call CBA_fnc_addPerFrameHandler;
