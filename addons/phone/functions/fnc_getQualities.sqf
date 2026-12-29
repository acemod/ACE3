#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns how well two phones receive each other.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Numbers <ARRAY>
 *
 * Return Value:
 * Quality from 0 to 1 for each number <ARRAY>
 *
 * Example:
 * [["12345678", "87654321"]] call ace_phone_fnc_getQualities
 *
 * Public: No
 */

params ["_numbers"];

_numbers apply {((GVAR(sims) get _x) get "reception") / RECEPTION_MAX} // return
