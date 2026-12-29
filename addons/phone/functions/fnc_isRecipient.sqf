#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Checks if a unit belongs to the recipients selected in a module.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Number of their phone <STRING>
 * 2: Recipients, see RECIPIENTS_ macros <NUMBER>
 * 3: Module for synchronized units, or numbers <OBJECT or ARRAY>
 *
 * Return Value:
 * Is recipient <BOOL>
 *
 * Example:
 * [player, "12345678", 1, objNull] call ace_phone_fnc_isRecipient
 *
 * Public: No
 */

params ["_unit", "_number", "_recipients", "_source"];

switch (_recipients) do {
    case RECIPIENTS_ALL: {isPlayer _unit};
    case RECIPIENTS_WEST: {isPlayer _unit && {side group _unit == west}};
    case RECIPIENTS_EAST: {isPlayer _unit && {side group _unit == east}};
    case RECIPIENTS_INDEPENDENT: {isPlayer _unit && {side group _unit == independent}};
    case RECIPIENTS_CIVILIAN: {isPlayer _unit && {side group _unit == civilian}};
    case RECIPIENTS_SYNCED: {_unit in (synchronizedObjects _source)};
    case RECIPIENTS_NUMBERS: {_number in _source};
    default {false};
} // return
