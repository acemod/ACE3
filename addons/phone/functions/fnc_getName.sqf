#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns how a number is shown on the open phone.
 *
 * Arguments:
 * 0: Number, or name of a sender without a number <STRING>
 *
 * Return Value:
 * Name of the contact or number <STRING>
 *
 * Example:
 * "12345678" call ace_phone_fnc_getName
 *
 * Public: No
 */

params ["_number"];

if (_number == "") exitWith {LLSTRING(UnknownSender)};

private _contacts = (GVAR(carried) getOrDefault [GVAR(device), ["", [], [], [], false]]) select 3;
private _index = _contacts findIf {(_x select 1) == _number};

if (_index != -1) exitWith {(_contacts select _index) select 0};

_number call FUNC(formatNumber) // return
