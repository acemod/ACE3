#include "..\script_component.hpp"
/*
 * Author: QuantX, Zorn
 * Checks if an object can have a nozzle connected to it.
 *
 * Arguments:
 * 0: Object <OBJECT>
 * 1: Nozzle <OBJECT>
 *
 * Return Value:
 * Can nozzle be connected <BOOL>
 *
 * Example:
 * [cursorObject, _nozzle] call ace_rewater_fnc_canConnectNozzle
 *
 * Public: No
 */

params ["_object", "_nozzle"];

alive _object &&
{_object != (_nozzle getVariable [QGVAR(source), objNull])} && // source can't fill itself
{isNull (_object getVariable [QGVAR(nozzle), objNull])} && // object already has a nozzle connected
{!((_object call FUNC(getCapacity)) in [WATER_INFINITE, WATER_DISABLED])} // return
