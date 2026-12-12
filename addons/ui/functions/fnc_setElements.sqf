#include "..\script_component.hpp"
/*
 * Author: Jonpas
 * Sets basic visible elements of the UI using showHUD setter.
 *
 * Arguments:
 * 0: Show Hint <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [false] call ace_ui_fnc_setElements
 *
 * Public: No
 */

params [["_showHint", false]];

if (isArray (missionConfigFile >> "showHUD")) exitWith {
    if (_showHint) then {
        [LSTRING(Disabled)] call EFUNC(common,displayTextStructured);
    };
};

private _binocularView = cameraView == "GUNNER" && {binocular ACE_player != ""} && {currentWeapon ACE_player == binocular ACE_player} && {ACE_player call CBA_fnc_canUseWeapon};

["ui", [
    true,
    GVAR(soldierVehicleWeaponInfo) || _binocularView,
    GVAR(vehicleRadar),
    GVAR(vehicleCompass),
    true,
    GVAR(commandMenu),
    GVAR(groupBar),
    true,
    true,
    true
]] call EFUNC(common,showHud);
