#include "..\script_component.hpp"
/*
 * Author: LinkIsGrim, OverlordZorn
 * Checks if a step of a full repair can go on.
 *
 * Arguments:
 * 0: Arguments <ARRAY>
 *   0: Full repair data, see ace_repair_fnc_fullRepairStart <ARRAY>
 *   1: Element <NUMBER or STRING>
 * 1: Elapsed Time <NUMBER>
 * 2: Total Time <NUMBER>
 *
 * Return Value:
 * Continue Repair <BOOL>
 *
 * Example:
 * [[_data, 5], 5, 10] call ace_repair_fnc_fullRepairProgress
 *
 * Public: No
 */

params ["_barArgs", "_elapsedTime", "_totalTime"];
_barArgs params ["_data"];
_data params ["", "_args", "", "", "", "_condition"];

[_args, _elapsedTime, _totalTime, -1] call _condition
