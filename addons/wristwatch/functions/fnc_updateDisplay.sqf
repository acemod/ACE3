#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Updates the LCD of the wristwatch on the dialog or the overlay.
 *
 * Arguments:
 * 0: Dialog or overlay of the wristwatch <DISPLAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [uiNamespace getVariable "ace_wristwatch_dialog"] call ace_wristwatch_fnc_updateDisplay
 *
 * Public: No
 */

params ["_display"];

// Values of the LCD, -1 for blank
private _hours = -1;
private _minutes = -1;
private _seconds = -1;
private _day = -1;
private _century = -1;
private _yearOfCentury = -1;
private _label = "";
private _hideLeadingZero = true;
private _isTimeOfDay = false;

date params ["_year", "_month", "_dayOfMonth"];

// Day of the week, 0 is Sunday
private _weekdayYear = [_year, _year - 1] select (_month < 3);
private _dayOfWeek = (_weekdayYear + floor (_weekdayYear / 4) - floor (_weekdayYear / 100) + floor (_weekdayYear / 400) + ([0, 3, 2, 5, 0, 3, 5, 1, 4, 6, 2, 4] select (_month - 1)) + _dayOfMonth) % 7;
private _weekday = ["su", "mo", "tu", "we", "th", "fr", "sa"] select _dayOfWeek;

switch (GVAR(mode)) do {
    case MODE_TIME: {
        private _time = floor (dayTime * 3600);

        _hours = floor (_time / 3600);
        _minutes = floor (_time / 60) % 60;
        _seconds = _time % 60;
        _isTimeOfDay = true;
        _day = _dayOfMonth;
        _label = _weekday;
    };
    case MODE_DATE: {
        // Month and day take the place of hours and minutes
        _hours = [_month, _dayOfMonth] select GVAR(dayFirst);
        _minutes = [_dayOfMonth, _month] select GVAR(dayFirst);
        _century = floor (_year / 100) % 100;
        _yearOfCentury = _year % 100;
        _hideLeadingZero = false;
        _label = _weekday;
    };
    case MODE_ALARM: {
        _hours = GVAR(alarmTime) select 0;
        _minutes = GVAR(alarmTime) select 1;
        _isTimeOfDay = true;
        _label = "alr";
    };
    case MODE_TIMER: {
        private _remaining = if (GVAR(timerEndTime) < 0) then {
            ceil GVAR(timerRemaining)
        } else {
            ceil (GVAR(timerEndTime) - CBA_missionTime) max 0
        };

        _hours = floor (_remaining / 3600);
        _minutes = floor (_remaining / 60) % 60;
        _seconds = _remaining % 60;
        _label = "tmr";
    };
    case MODE_STOPWATCH: {
        private _elapsed = GVAR(stopwatchElapsed);

        if (GVAR(stopwatchStartTime) >= 0) then {
            _elapsed = _elapsed + CBA_missionTime - GVAR(stopwatchStartTime);
        };

        // Minutes, seconds and hundredths of a second
        _elapsed = _elapsed % 3600;
        _hours = floor (_elapsed / 60);
        _minutes = (floor _elapsed) % 60;
        _seconds = floor ((_elapsed % 1) * 100);
        _hideLeadingZero = false;
        _label = "stp";
    };
};

private _isPM = false;

if (_isTimeOfDay) then {
    if (GVAR(use24h)) then {
        _hideLeadingZero = false;
    } else {
        _isPM = _hours >= 12;
        _hours = _hours % 12;

        if (_hours == 0) then {
            _hours = 12;
        };
    };
};

// The value that is being set blinks, but not right after it was changed
if (GVAR(setField) >= 0 && {diag_tickTime % 1 < 0.5} && {diag_tickTime > GVAR(lastAdjustTime) + 0.6}) then {
    switch (GVAR(setField)) do {
        case 0: {
            _hours = -1;
        };
        case 1: {
            _minutes = -1;
        };
        case 2: {
            _seconds = -1;
        };
    };
};

// Air temperature in whole degrees, next to the time of day
private _showTemperature = GVAR(mode) == MODE_TIME;
private _temperature = -1;
private _isBelowZero = false;
private _isHundred = false;

if (_showTemperature) then {
    private _degrees = if (missionNamespace getVariable [QEGVAR(weather,enabled), false]) then {
        ((getPosASL ACE_player) select 2) call EFUNC(weather,calculateTemperatureAtHeight)
    } else {
        ambientTemperature select 0
    };

    if (GVAR(useFahrenheit)) then {
        _degrees = _degrees * 1.8 + 32;
    };

    _degrees = round _degrees;

    _isBelowZero = _degrees < 0;
    _isHundred = _degrees >= 100;
    _temperature = (abs _degrees) % 100;
};

{
    _x params ["_idcTens", "_idcOnes", "_value", "_hideZero", ["_texture", QPATHTOF(ui\digit_%1_ca.paa)]];

    private _ctrlTens = _display displayCtrl _idcTens;
    private _ctrlOnes = _display displayCtrl _idcOnes;
    private _tens = floor (_value / 10);

    _ctrlTens ctrlShow (_value >= 0 && {!_hideZero || {_tens > 0}});
    _ctrlOnes ctrlShow (_value >= 0);

    if (_value >= 0) then {
        _ctrlTens ctrlSetText format [_texture, _tens];
        _ctrlOnes ctrlSetText format [_texture, _value % 10];
    };
} forEach [
    [IDC_HOUR_1, IDC_HOUR_2, _hours, _hideLeadingZero],
    [IDC_MINUTE_1, IDC_MINUTE_2, _minutes, false],
    [IDC_SECOND_1, IDC_SECOND_2, _seconds, false],
    [IDC_DAY_1, IDC_DAY_2, _day, true, QPATHTOF(ui\matrix_%1_ca.paa)],
    [IDC_YEAR_1, IDC_YEAR_2, _century, false],
    [IDC_YEAR_3, IDC_YEAR_4, _yearOfCentury, false],
    [IDC_TEMPERATURE_1, IDC_TEMPERATURE_2, _temperature, !_isHundred]
];

(_display displayCtrl IDC_LABEL) ctrlSetText format [QPATHTOF(ui\label_%1_ca.paa), _label];
(_display displayCtrl IDC_BELL) ctrlShow GVAR(alarmEnabled);
(_display displayCtrl IDC_TIMER) ctrlShow (GVAR(timerEndTime) >= 0);
(_display displayCtrl IDC_STOPWATCH) ctrlShow (GVAR(stopwatchStartTime) >= 0);
(_display displayCtrl IDC_FORMAT_PM) ctrlShow _isPM;
(_display displayCtrl IDC_FORMAT_24H) ctrlShow (_isTimeOfDay && GVAR(use24h));
(_display displayCtrl IDC_MUTE) ctrlShow GVAR(muted);
(_display displayCtrl IDC_COLON) ctrlSetText ([QPATHTOF(ui\colon_ca.paa), QPATHTOF(ui\dash_ca.paa)] select (GVAR(mode) == MODE_DATE));
(_display displayCtrl IDC_TEMPERATURE_MINUS) ctrlShow _isBelowZero;
(_display displayCtrl IDC_TEMPERATURE_HUNDRED) ctrlShow _isHundred;

private _ctrlUnit = _display displayCtrl IDC_TEMPERATURE_UNIT;

_ctrlUnit ctrlShow _showTemperature;
_ctrlUnit ctrlSetText ([QPATHTOF(ui\unit_c_ca.paa), QPATHTOF(ui\unit_f_ca.paa)] select GVAR(useFahrenheit));

// The watch is as dark as its surroundings
private _brightness = call EFUNC(common,ambientBrightness);
private _color = linearConversion [0, 1, _brightness, 0.2, 1, true];

(_display displayCtrl IDC_BACKGROUND) ctrlSetTextColor [_color, _color, _color, 1];

// The LCD glows slightly once the sun is low, the light button adds a brighter glow for a few seconds
private _glow = linearConversion [0.7, 0, _brightness, 0, 0.2, true];

if (CBA_missionTime < GVAR(lightEndTime)) then {
    _glow = _glow + linearConversion [0, 1, _brightness, 0.3, 0.05, true];
};

private _ctrlLight = _display displayCtrl IDC_LIGHT;

_ctrlLight ctrlShow (_glow > 0);
_ctrlLight ctrlSetBackgroundColor [0.35, 0.92, 0.6, _glow];
