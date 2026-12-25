#include "script_component.hpp"

GVAR(WindInfo) = false;

["ACE3 Common", QGVAR(WindInfoKey), localize LSTRING(WindInfoKeyToggle),
{
    // Conditions: canInteract
    if !([ACE_player, ACE_player, ["isNotDragging", "isNotCarrying", "isNotSitting", "isNotInside"]] call EFUNC(common,canInteractWith)) exitWith {false};
    if !(isNull objectParent ACE_player || {objectParent ACE_player isKindOf "StaticWeapon"}) exitWith {false};

    // Statement
    [] call FUNC(displayWindInfo);
},
{false},
[37, [true, false, false]], false, 0] call CBA_fnc_addKeybind; // (SHIFT + K)

["ACE3 Common", QGVAR(WindInfoKey_hold), localize LSTRING(WindInfoKeyHold),
{
    // Conditions: canInteract
    if !([ACE_player, ACE_player, ["isNotDragging", "isNotCarrying", "isNotSitting", "isNotInside"]] call EFUNC(common,canInteractWith)) exitWith {false};
    if !(isNull objectParent ACE_player || {objectParent ACE_player isKindOf "StaticWeapon"}) exitWith {false};

    // Statement
    [] call FUNC(displayWindInfo);
},
{
    GVAR(WindInfo) = false;
    (["RscWindIntuitive"] call BIS_fnc_rscLayer) cutText ["", "PLAIN", 2];
},
[0, [false, false, false]], false, 0] call CBA_fnc_addKeybind; // (empty default key)

if (hasInterface) then {
    ["CBA_settingsInitialized", {
        if (!GVAR(enabled)) exitWith {};

        [LINKFUNC(breathEffectPFH), 0.25] call CBA_fnc_addPerFrameHandler;

        // Show breath in sync with the player's breathing sounds
        [QEGVAR(advanced_fatigue,heavyBreath), {
            params ["_unit"];

            // Skip if there was a breath just before
            if (CBA_missionTime - (_unit getVariable [QGVAR(lastBreath), -1]) < 0.5) exitWith {};

            _unit setVariable [QGVAR(nextBreath), 0];
            _unit setVariable [QGVAR(nextSpeakingBreath), 0];
            call FUNC(breathEffectPFH);
        }] call CBA_fnc_addEventHandler;

        // Fatigue is no longer updated for the old unit
        ["unit", {
            params ["", "_oldUnit"];

            if (_oldUnit getVariable [QGVAR(fatigue), 0] > 0) then {
                _oldUnit setVariable [QGVAR(fatigue), 0, true];
            };
        }] call CBA_fnc_addPlayerEventHandler;
    }] call CBA_fnc_addEventHandler;
};
