#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a message written by a player.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Class name of the phone <STRING>
 * 2: Number of the recipient <STRING>
 * 3: Text <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, "ACE_Phone_1", "12345678", "Hello"] call ace_phone_fnc_submitMessage
 *
 * Public: No
 */

params ["_unit", "_device", "_number", "_text"];
TRACE_3("params",_unit,_device,_number);

private _sender = GVAR(deviceNumbers) get _device;

if (_device in GVAR(blockedDevices)) exitWith {
    [QGVAR(messageResult), [_unit, _device, false, _number, false], _unit] call CBA_fnc_targetEvent;
};

if (isNil "_sender" || {!alive _unit} || {!((GVAR(sims) get _sender) get "isOn")}) exitWith {};

_number = _number call FUNC(sanitizeNumber);

// Characters outside of ASCII only count as one in an array
_text = toString ((toArray _text) select [0, GVAR(messageLength)]);

if (_number == "" || {_text == ""}) exitWith {};

[_sender] call FUNC(transmit);

// Also limits how fast messages can be sent, the phone waits for the result
[{
    params ["_unit", "_device", "_number", "_text", "_sender"];

    if (((GVAR(sims) get _sender) get "reception") <= 0) exitWith {
        [QGVAR(messageResult), [_unit, _device, false, _number, false], _unit] call CBA_fnc_targetEvent;
    };

    private _isService = _number in GVAR(services);
    private _isSent = _isService || {[_number] call FUNC(canReceive)};

    if (_isSent) then {
        private _type = [MESSAGE_SENT, MESSAGE_DELIVERED] select (_isService && GVAR(deliveryReports));
        private _messageID = [_sender, _number, _text, _type] call FUNC(addMessage);

        if (!_isService) then {
            [_number, _sender, _text, [_sender, _messageID]] call FUNC(queueMessage);
        };
    };

    [QGVAR(messageResult), [_unit, _device, _isSent, _number], _unit] call CBA_fnc_targetEvent;

    // API
    if (_isSent) then {
        [QGVAR(messaged), [_unit, _sender, _number, _text]] call CBA_fnc_localEvent;
    };

    if (_isService) then {
        [_unit, _sender, _number, _text, true] call FUNC(triggerNumber);
    };
}, [_unit, _device, _number, _text, _sender], MESSAGE_DELAY] call CBA_fnc_waitAndExecute;
