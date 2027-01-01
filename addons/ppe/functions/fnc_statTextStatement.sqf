#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Text statement for the protection stat. Only lists zones that are protected.
 *
 * Arguments:
 * Item config <CONFIG>
 *
 * Return Value:
 * Stat text, empty if the item doesn't protect <STRING>
 *
 * Example:
 * (configFile >> "CfgGlasses" >> "G_Combat") call ace_ppe_fnc_statTextStatement
 *
 * Public: No
 */

private _levels = (configName _this) call FUNC(getItemLevels);
private _text = [];

{
    private _level = _levels get _x;

    if (_level > LEVEL_NONE) then {
        _text pushBack format ["%1: %2", [LLSTRING(Eyes), LLSTRING(Airways), LLSTRING(Head), LLSTRING(Body)] select _forEachIndex, _level];
    };
} forEach ZONES;

_text joinString ", "
