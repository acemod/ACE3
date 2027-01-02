#include "..\script_component.hpp"
/*
 * Author: Brett Mayson
 * Patch a wheel that is not on a vehicle
 *
 * Arguments:
 * 0: Unit that does the patching <OBJECT>
 * 1: Wheel to patch <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [unit, vehicle] call ace_repair_fnc_patchRemovedWheel
 *
 * Public: No
 */

params ["_unit", "_target"];

[_unit, "Acts_carFixingWheel"] call EFUNC(common,doAnimation);

[ceil (damage _target / PATCH_WHEEL_STEP_TIME) * GVAR(patchWheelTime), [_target], {}, {}, LLSTRING(PatchingWheel), {
    params ["_args", "_elapsedTime", "_totalTime"];
    _args params ["_target"];
    private _damage = damage _target;

    // stop if the wheel was damaged beyond patching in the meantime
    if (_damage > GVAR(patchWheelDamageThreshold)) exitWith {false};

    private _iterationsRemaining = ceil (_damage / PATCH_WHEEL_STEP_TIME) - 1;
    if ((_totalTime - _elapsedTime) > _iterationsRemaining * GVAR(patchWheelTime)) exitWith {true};

    _damage = (_damage - PATCH_WHEEL_STEP_TIME) max 0;

    _target setDamage _damage;

    _damage > 0
}] call EFUNC(common,progressBar);
