#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Handles a key while a call or an alarm is shown. Calls of the mission can be answered or declined, everything else is silenced.
 *
 * Arguments:
 * 0: Key <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["select"] call ace_phone_fnc_pressNoticeKey
 *
 * Public: No
 */

params ["_key"];

if ((GVAR(incoming) getOrDefault [GVAR(device), []]) param [2, false]) exitWith {
    [QGVAR(answerCall), [ACE_player, GVAR(device), _key in ["select", "call"], (GVAR(incoming) get GVAR(device)) select 0]] call CBA_fnc_serverEvent;
};

if (_key != "clear") then {
    call FUNC(silence);
};
