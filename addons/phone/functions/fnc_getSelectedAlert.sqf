#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Returns the ringtone and volume with the selected entry of the ringtones or volumes, which is not saved yet.
 * Everything else is returned as it is set.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * 0: Ringtone <STRING>
 * 1: Volume <NUMBER>
 *
 * Example:
 * call ace_phone_fnc_getSelectedAlert
 *
 * Public: No
 */

private _settings = +GVAR(alertSettings);

if (GVAR(state) == STATE_LIST && {GVAR(list) in [LIST_RINGTONES, LIST_VOLUMES]}) then {
    _settings set [parseNumber (GVAR(list) == LIST_VOLUMES), (GVAR(entries) select GVAR(index)) select 1];
};

_settings // return
