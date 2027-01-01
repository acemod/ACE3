#include "script_component.hpp"

GVAR(shown) = false;
GVAR(data) = createHashMap;
GVAR(data) set ["latitude", EGVAR(common,mapLatitude)];


#ifdef ENABLE_QUICK_TESTING
#ifdef CREATE_MOCK_PLATFORMS
[player, "ace_xm157_mock_gl", 5] call bis_fnc_addWeapon;
#endif
player addPrimaryWeaponItem "ace_xm157_prototype";
[player] call CBA_fnc_addUnitTrackProjectiles;
player addItem "ACE_ATragMX";
player addItem "ace_rangecard";

["recompile", "recompile", "recompile", {
    private _start = diag_tickTime;
    [] call ACE_PREP_RECOMPILE;
    [] call ace_common_fnc_dumpPerformanceCounters;
    private _end = diag_tickTime;
    systemChat format ["recompile took [%1 ms]", (1000 * (_end - _start)) toFixed 1];

    if (productVersion #4 == "Diag") then {
        call compile "diag_mergeConfigFile ['P:\z\ace\addons\xm157\config.cpp']";
    };

    private _windSpd = vectorMagnitude wind;
    private _windDir = (wind select 0) atan2 (wind select 1);
    systemChat format ["Wind %1 @ %2", _windSpd, _windDir + 180];

    false
}, {false}, [0x21, [false, false, false]], false] call CBA_fnc_addKeybind; // F Key
#endif
