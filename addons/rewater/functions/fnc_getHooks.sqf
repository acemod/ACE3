#include "..\script_component.hpp"
/*
 * Author: Zorn
 * Returns the positions where a hose can be attached to a water source.
 * Falls back to the refuel hooks and the field rations offset if there are no hooks defined.
 *
 * Arguments:
 * 0: Water Source <OBJECT>
 *
 * Return Value:
 * Hooks positions in model space <ARRAY>
 *
 * Example:
 * cursorObject call ace_rewater_fnc_getHooks
 *
 * Public: No
 */

params ["_source"];

private _hooks = _source getVariable QGVAR(hooks);

if (!isNil "_hooks") exitWith {_hooks};

private _config = configOf _source;

_hooks = getArray (_config >> QGVAR(hooks));
if (_hooks isNotEqualTo []) exitWith {_hooks};

// Water trucks usually inherit from fuel trucks
_hooks = getArray (_config >> QEGVAR(refuel,hooks));
if (_hooks isNotEqualTo []) exitWith {_hooks};

private _offset = getArray (_config >> QEXGVAR(field_rations,offset));

if (_offset isEqualTo []) exitWith {[[0, 0, 0]]};

// Offset is the exact position of the tap
[_offset vectorDiff [0, 0, WATER_HOSE_OFFSET]] // return
