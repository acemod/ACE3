#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Starts a full repair, which shows one progress bar for every repair step. Used instead of ace_common_fnc_progressBar and takes the same arguments.
 *
 * Arguments:
 * 0: Total time <NUMBER>
 * 1: Arguments of the repair action <ARRAY>
 * 2: On Finish <CODE>
 * 3: On Failure <CODE>
 * 4: Localized title, only used if no element is damaged <STRING>
 * 5: Code to check each frame <CODE>
 * 6: Exceptions for checking ace_common_fnc_canInteractWith <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [45, [player, cursorObject, "", "FullRepair", [], [], []], {}, {}, "Title", {true}, []] call ace_repair_fnc_fullRepairStart
 *
 * Public: No
 */

params ["_totalTime", "_args", "_onFinish", "_onFail", "_title", "_condition", "_exceptions"];
_args params ["", "_vehicle"];

// Prevents starting another repair until ace_repair_fnc_fullRepairStop is called
GVAR(fullRepairActive) = true;

// Spread the total time evenly, it might come from the vehicle's config
([_vehicle] call FUNC(getFullRepairParts)) params ["", "_totalSteps"];
private _stepTime = _totalTime / (_totalSteps max 1);
TRACE_3("fullRepairStart",_vehicle,_totalTime,_stepTime);

[[_stepTime, _args, _onFinish, _onFail, _title, _condition, _exceptions]] call FUNC(fullRepairNext);
