#include "script_component.hpp"

#include "XEH_PREP.hpp"

// Cache water sources, see XEH_postInit.sqf
private _staticClasses = [];
private _baseDynamicClasses = [];
private _cacheWaterCargo = createHashMap;

{
    private _waterSupply = getNumber (_x >> QEXGVAR(field_rations,waterSupply));
    private _waterCargo = [_x >> QGVAR(waterCargo), "NUMBER", _waterSupply] call CBA_fnc_getConfigEntry;

    if (_waterCargo in [0, WATER_DISABLED]) then {continue};

    private _sourceClass = configName _x;
    private _isPublic = getNumber (_x >> "scope") > 0;

    if (_isPublic) then {
        _cacheWaterCargo set [_sourceClass, _waterCargo];
    };

    // Check if we can use actions with inheritance
    if (
        isText (_x >> "EventHandlers" >> "CBA_Extended_EventHandlers" >> "init") // addActionToClass relies on XEH init
        && {!(_sourceClass isKindOf "Static")} // CBA_fnc_addClassEventHandler doesn't support "Static" class
    ) then {
        if (_baseDynamicClasses findIf {_sourceClass isKindOf _x} == -1) then {
            _baseDynamicClasses pushBack _sourceClass;
            TRACE_2("dynamic",_sourceClass,_waterCargo);
        };

        continue;
    };

    if (_isPublic) then {
        _staticClasses pushBack _sourceClass;
        TRACE_2("static",_sourceClass,_waterCargo);
    };
} forEach (QUOTE(isNumber (_x >> 'GVAR(waterCargo)') || {isNumber (_x >> 'EXGVAR(field_rations,waterSupply)')}) configClasses (configFile >> "CfgVehicles"));

uiNamespace setVariable [QGVAR(cacheClassesStatic), compileFinal (_staticClasses createHashMapFromArray [])];
uiNamespace setVariable [QGVAR(cacheClassesBaseDynamic), compileFinal (_baseDynamicClasses createHashMapFromArray [])];
uiNamespace setVariable [QGVAR(cacheWaterCargo), compileFinal _cacheWaterCargo];
