#include "script_component.hpp"

GVAR(WindInfo) = false;

if (hasInterface) then {
    ["CBA_settingsInitialized", {
        if (!GVAR(enabled)) exitWith {};

        // Disabled for everyone. If only this client disabled it, the player's fatigue still has to be shared with others
        if (!GVAR(breathEffect) && {(QGVAR(breathEffect) call CBA_settings_fnc_priority) != "client"}) exitWith {};

        // The effect only runs while it's cold enough
        GVAR(breathEffectHandle) = -1;
        GVAR(breathIntensity) = 0;
        call FUNC(checkBreathTemperature);
        [LINKFUNC(checkBreathTemperature), 30] call CBA_fnc_addPerFrameHandler;

        // Match the breathing sounds of exhausted players
        [QEGVAR(advanced_fatigue,heavyBreath), LINKFUNC(breatheWithSound)] call CBA_fnc_addEventHandler;

        // Match the vanilla breathing sounds of exhausted (1) and injured (2) players. AI units have none
        ["CAManBase", "SoundPlayed", {
            params ["_unit", "_soundID"];

            if (_soundID in [1, 2]) then {
                // The sounds start with inhaling, but it's unknown which one is played. Exhaling starts after 0.3 to 1.2 s
                [_unit, 0.7] call FUNC(breatheWithSound);
            };
        }] call CBA_fnc_addClassEventHandler;

        // Fatigue is no longer updated for the old unit
        ["unit", {
            params ["", "_oldUnit"];

            if (_oldUnit getVariable [QGVAR(fatigue), 0] > 0) then {
                _oldUnit setVariable [QGVAR(fatigue), 0, true];
            };
        }] call CBA_fnc_addPlayerEventHandler;
    }] call CBA_fnc_addEventHandler;
};
