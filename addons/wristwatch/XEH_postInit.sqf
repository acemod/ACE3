#include "script_component.hpp"

if (!hasInterface) exitWith {};

#include "initKeybinds.inc.sqf"

// Inventory context menu of the watch that is worn
[
    "ACE_Wristwatch",
    "WATCH",
    LSTRING(Open),
    [],
    QPATHTOF(ui\icon_ca.paa),
    [
        {call FUNC(canShow)},
        {true}
    ],
    {
        // The inventory has to be gone before the watch can open
        (findDisplay 602) closeDisplay 0;

        [{isNull findDisplay 602}, FUNC(openDialog)] call CBA_fnc_waitUntilAndExecute;

        false
    }
] call CBA_fnc_addItemContextMenuOption;

{
    _x params ["_displayName", "_alarmEnabled"];

    [
        "ACE_Wristwatch",
        "WATCH",
        _displayName,
        [],
        QPATHTOF(ui\icon_ca.paa),
        [
            {call FUNC(canShow)},
            {
                params ["", "", "", "", "_alarmEnabled"];

                GVAR(alarmEnabled) isEqualTo _alarmEnabled
            }
        ],
        {
            true call FUNC(toggleAlarm);

            false
        },
        false,
        _alarmEnabled
    ] call CBA_fnc_addItemContextMenuOption;
} forEach [
    [LSTRING(AlarmOn), false],
    [LSTRING(AlarmOff), true]
];

{
    _x params ["_displayName", "_timerRunning"];

    [
        "ACE_Wristwatch",
        "WATCH",
        _displayName,
        [],
        QPATHTOF(ui\icon_ca.paa),
        [
            {call FUNC(canShow)},
            {
                params ["", "", "", "", "_timerRunning"];

                // A timer that is set to zero can't be started
                (GVAR(timerEndTime) >= 0) isEqualTo _timerRunning && {_timerRunning || {GVAR(timerRemaining) > 0}}
            }
        ],
        {
            true call FUNC(toggleTimer);

            false
        },
        false,
        _timerRunning
    ] call CBA_fnc_addItemContextMenuOption;
} forEach [
    [LSTRING(TimerStart), false],
    [LSTRING(TimerStop), true]
];

[
    "ACE_Wristwatch",
    "WATCH",
    LSTRING(Silence),
    [],
    QPATHTOF(ui\icon_ca.paa),
    [
        {true},
        {GVAR(ringEndTime) > CBA_missionTime}
    ],
    {
        call FUNC(silence);

        false
    }
] call CBA_fnc_addItemContextMenuOption;

// The watch of another player nearby, its wearer hears it without a direction
[QGVAR(playSound), {
    params ["_unit", "_sound", "_distance"];

    playSound3D [_sound, objNull, false, WATCH_POSITION(_unit), 1, 1, _distance, 0, true];
}] call CBA_fnc_addEventHandler;
