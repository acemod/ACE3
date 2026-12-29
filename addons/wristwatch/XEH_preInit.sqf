#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#include "initSettings.inc.sqf"

if (hasInterface) then {
    GVAR(mode) = MODE_TIME;
    GVAR(setField) = -1; // Index of the value that is being set, -1 if none
    GVAR(lastAdjustTime) = -1;
    // The watch keeps these three between missions
    GVAR(use24h) = profileNamespace getVariable [QGVAR(use24h), true] isEqualTo true;
    GVAR(useFahrenheit) = profileNamespace getVariable [QGVAR(useFahrenheit), false] isEqualTo true;
    GVAR(dayFirst) = profileNamespace getVariable [QGVAR(dayFirst), false] isEqualTo true; // Date page shows day-month
    GVAR(muted) = false; // Buttons don't beep, alarm and timer only beep once

    GVAR(alarmTime) = [6, 0]; // Hour, minute
    GVAR(alarmEnabled) = false;
    GVAR(lastDayTime) = 0;

    GVAR(timerDuration) = 300; // Seconds
    GVAR(timerRemaining) = 300;
    GVAR(timerEndTime) = -1; // CBA_missionTime, -1 if the timer isn't running

    GVAR(stopwatchElapsed) = 0;
    GVAR(stopwatchStartTime) = -1; // CBA_missionTime, -1 if the stopwatch isn't running

    GVAR(lightEndTime) = -1;
    GVAR(ringEndTime) = -1;

    GVAR(overlayShown) = false;
    GVAR(displayPFH) = -1;
    GVAR(monitorPFH) = -1;
    GVAR(ringPFH) = -1;

    #include "initKeybinds.inc.sqf"
};

ADDON = true;
