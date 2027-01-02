#include "..\script_component.hpp"
/*
 * Author: commy2, KoffeinFlummi, OverlordZorn
 * Installs everything that causes deafness. Called once, when combat deafness is enabled for the first time.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ace_hearing_fnc_initDeafness
 *
 * Public: No
 */

if (isServer) then {
    ["CAManBase", "Init", LINKFUNC(addEarPlugs), true, [], true] call CBA_fnc_addClassEventHandler;
};

if (isMultiplayer) then {
    [{ // Convert ace_common's local explosion to a hearing global explosion event
        params ["_projectile", "_pos"];
        TRACE_1("Explode",_this);
        if (!GVAR(enableCombatDeafness) || {typeOf _projectile isEqualTo "SmallSecondary"}) exitWith {};

        // If projectile is local only, don't raise event globally
        if ((netId _projectile) == "0:0") then {
            [QGVAR(explosion), [_projectile, _pos]] call CBA_fnc_localEvent;
        } else {
            [QGVAR(explosion), [_projectile, _pos]] call CBA_fnc_globalEvent;
        };
    }] call EFUNC(common,addExplosionEventHandler);
} else {
    [{
        params ["_projectile"];
        TRACE_1("Explode",_this);
        if (!GVAR(enableCombatDeafness) || {typeOf _projectile isEqualTo "SmallSecondary"}) exitWith {};
        [QGVAR(explosion), _this] call CBA_fnc_localEvent;
    }] call EFUNC(common,addExplosionEventHandler);
};

if (!hasInterface) exitWith {};

[QGVAR(explosion), LINKFUNC(explosion)] call CBA_fnc_addEventHandler;

// Update veh attunation when player veh changes
["vehicle", {
    params ["_player", "_vehicle"];

    TRACE_2("vehicle change",_player,_vehicle);

    if (!isNull GVAR(lastPlayerVehicle)) then {
        private _firedEH = GVAR(lastPlayerVehicle) getVariable [QGVAR(firedEH), -1];
        GVAR(lastPlayerVehicle) removeEventHandler ["FiredNear", _firedEH];
        GVAR(lastPlayerVehicle) setVariable [QGVAR(firedEH), nil];
        GVAR(lastPlayerVehicle) = objNull;
        TRACE_2("removed veh eh",_firedEH,GVAR(lastPlayerVehicle));
    };

    if ((!isNull _vehicle) && {_player != _vehicle}) then {
        private _firedEH = _vehicle addEventHandler ["FiredNear", LINKFUNC(firedNear)];
        _vehicle setVariable [QGVAR(firedEH), _firedEH];
        GVAR(lastPlayerVehicle) = _vehicle;
        TRACE_2("added veh eh",_firedEH,GVAR(lastPlayerVehicle));
    };
}, true] call CBA_fnc_addPlayerEventHandler;

[QGVAR(firedNear), "FiredNear", LINKFUNC(firedNear), true] call CBA_fnc_addBISPlayerEventHandler;
[QGVAR(slotItemChanged), "SlotItemChanged", {(_this select 2) call FUNC(updateHearingProtection)}, true] call CBA_fnc_addBISPlayerEventHandler;
