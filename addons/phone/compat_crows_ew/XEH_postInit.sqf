#include "script_component.hpp"

if (!isServer) exitWith {};

GVAR(crowsSignals) = createHashMap; // Class name of the phone -> [unit, frequency, range]

[QGVAR(transmitting), {
    params ["_unit", "", "_device", "_isTransmitting"];

    if (_isTransmitting) exitWith {
        if (GVAR(crowsRange) == 0) exitWith {};

        // Class names of phones end with a number from 1 to 999
        private _frequency = FREQUENCY_MIN + FREQUENCY_STEP * parseNumber ((_device splitString "_") select -1);

        GVAR(crowsSignals) set [_device, [_unit, _frequency, GVAR(crowsRange)]];
        ["crowsEW_spectrum_addBeacon", [_unit, _frequency, GVAR(crowsRange), SIGNAL_TYPE]] call CBA_fnc_localEvent;
    };

    if !(_device in GVAR(crowsSignals)) exitWith {};

    GVAR(crowsSignals) deleteAt _device;
    ["crowsEW_spectrum_removeBeacon", [_unit, SIGNAL_TYPE]] call CBA_fnc_localEvent;

    // Removes the signals of all phones, but the unit could have another one that is still transmitting
    {
        _x params ["_otherUnit", "_frequency", "_range"];

        if (_otherUnit == _unit) then {
            ["crowsEW_spectrum_addBeacon", [_unit, _frequency, _range, SIGNAL_TYPE]] call CBA_fnc_localEvent;
        };
    } forEach (values GVAR(crowsSignals));
}] call CBA_fnc_addEventHandler;
