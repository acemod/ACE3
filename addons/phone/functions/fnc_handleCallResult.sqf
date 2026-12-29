#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles the result of a call.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: Called number <STRING>
 * 3: Result <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone_1", "5550123", "busy"] call ace_phone_fnc_handleCallResult
 *
 * Public: No
 */

params ["_unit", "_device", "_number", "_result"];
TRACE_4("params",_unit,_device,_number,_result);

// Has been put away or hung up in the meantime
if (_unit != ACE_player || {GVAR(state) != STATE_CALLING} || {GVAR(device) != _device} || {GVAR(input) != _number}) exitWith {};

// ACE Explosives can only handle one call at a time
if (_result == RESULT_EXPLOSIVE && {_unit getVariable [QEGVAR(explosives,dialing), false]}) then {
    _result = RESULT_BUSY;
};

// ACE Explosives handles sounds and detonation
if (_result == RESULT_EXPLOSIVE) exitWith {
    GVAR(state) = STATE_EXPLOSIVE;
    call FUNC(updateDisplay);

    // Goes on with the dial tone
    [_unit, _number] call EFUNC(explosives,dialPhone);

    [{
        !(_this getVariable [QEGVAR(explosives,dialing), false])
    }, {
        if (GVAR(state) != STATE_EXPLOSIVE) exitWith {};

        GVAR(state) = STATE_RESULT;
        GVAR(result) = LLSTRING(CallEnded);
        GVAR(input) = "";
        call FUNC(updateDisplay);
    }, _unit] call CBA_fnc_waitUntilAndExecute;
};

stopSound GVAR(sound);
GVAR(state) = STATE_RESULT;
GVAR(input) = "";
GVAR(result) = switch (_result) do {
    case RESULT_CONNECTED: {LLSTRING(Connected)};
    case RESULT_BUSY: {LLSTRING(Busy)};
    case RESULT_UNREACHABLE: {LLSTRING(Unreachable)};
    case RESULT_NO_NETWORK: {LLSTRING(NoNetwork)};
    case RESULT_NO_ANSWER: {LLSTRING(NoAnswer)};
    default {LLSTRING(Unavailable)};
};
GVAR(sound) = playSoundUI [format [QPATHTOF(data\sounds\%1.wss), [_result, RESULT_UNAVAILABLE] select (_result in [RESULT_UNREACHABLE, RESULT_NO_NETWORK, RESULT_NO_ANSWER])], 0.5];

call FUNC(updateDisplay);
