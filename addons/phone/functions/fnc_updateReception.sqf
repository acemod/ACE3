#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Updates the reception of all phones, depending on the areas they are in. Phones that nobody carries are not in any area.
 * Must be called on the server.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_phone_fnc_updateReception
 *
 * Public: No
 */

// Areas of objects that are destroyed now
private _removed = (keys GVAR(receptionAreas)) select {
    (GVAR(receptionAreas) get _x) params ["", "", "", "_source", "_hasSource"];

    _hasSource && {!alive _source}
};

if (_removed isNotEqualTo []) then {
    {
        GVAR(receptionAreas) deleteAt _x;
    } forEach _removed;

    call FUNC(publishBlockedAreas);
};

private _areas = values GVAR(receptionAreas);
private _limits = createHashMap; // Number -> bars

if (_areas isNotEqualTo []) then {
    {
        private _unit = _x;
        private _phones = (items _unit) select {_x in GVAR(deviceNumbers)};

        if (_phones isEqualTo []) then {continue};

        private _limit = RECEPTION_MAX;

        {
            if ((_x select 1) < _limit && {_unit inArea (_x select 0)}) then {
                _limit = _x select 1;
            };
        } forEach _areas;

        {
            _limits set [GVAR(deviceNumbers) get _x, _limit];
        } forEach _phones;
    } forEach allUnits;
};

{
    private _reception = (_y getOrDefault ["maxReception", RECEPTION_MAX]) min (_limits getOrDefault [_x, RECEPTION_MAX]);

    if (_reception == (_y get "reception")) then {continue};

    _y set ["reception", _reception];

    private _holders = [_x] call FUNC(getHolders);

    if (_holders isNotEqualTo []) then {
        [QGVAR(updateReception), [_y get "device", _reception], _holders] call CBA_fnc_targetEvent;
    };
} forEach GVAR(sims);
