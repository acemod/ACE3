#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the protection levels of an item for all zones. Results are cached.
 *
 * Arguments:
 * Item class name <STRING>
 *
 * Return Value:
 * Protection levels, zones as keys <HASHMAP>
 *
 * Example:
 * "G_Combat" call ace_ppe_fnc_getItemLevels
 *
 * Public: No
 */

private _item = _this;

GVAR(itemCache) getOrDefaultCall [_item, {
    private _config = configFile >> "CfgGlasses" >> _item;

    if (!isClass _config) then {
        _config = configFile >> "CfgWeapons" >> _item;
    };

    private _customLevels = GVAR(customLevels) getOrDefault [toLowerANSI _item, []];
    private _levels = createHashMap;

    {
        private _level = _customLevels param [_forEachIndex, -1];

        // Negative custom levels keep the config value
        if (_level < 0) then {
            private _entry = _config >> format [QGVAR(%1), _x];

            _level = switch (true) do {
                case (isNumber _entry): {getNumber _entry};
                // Items that already protect from rotor wash and explosions
                case (_x == "eyes" && {getNumber (_config >> "ACE_Protection") > 0}): {LEVEL_PARTICLES};
                default {LEVEL_NONE};
            };
        };

        _levels set [_x, LEVEL_NONE max round _level min LEVEL_SEALED];
    } forEach ZONES;

    TRACE_2("Cached item",_item,_levels);

    _levels
}, true]
