#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Saves the numbers of the player's explosives on a phone, so that they are still there after respawning and whoever has the phone can use them.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_storeExplosives
 *
 * Public: No
 */

private _phones = (ACE_player call FUNC(getPhones)) select {((GVAR(carried) get _x) select 0) != ""};

if (_phones isEqualTo []) exitWith {};

private _known = [];

{
    _known append ((_y select 7) apply {_x select 1});
} forEach GVAR(carried);

private _new = ((ACE_player getVariable [QEGVAR(explosives,speedDial), []]) apply {
    [_x select 0, (_x select 1) call FUNC(sanitizeNumber)]
}) select {!((_x select 1) in _known)};

if (_new isEqualTo []) exitWith {};

// Preferably their own one
private _device = _phones param [_phones findIf {(GVAR(carried) get _x) select 4}, _phones select 0];
((GVAR(carried) get _device) select 7) append _new;

[QGVAR(addExplosives), [_device, _new]] call CBA_fnc_serverEvent;
