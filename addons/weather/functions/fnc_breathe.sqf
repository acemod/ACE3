#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Makes a unit exhale and schedules its next breath. Only has a local effect.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Unit is speaking <BOOL> (default: false)
 * 2: Breath belongs to a breathing sound <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, false, false] call ace_weather_fnc_breathe
 *
 * Public: No
 */

params ["_unit", ["_isSpeaking", false], ["_hasSound", false]];

private _exertion = _unit call FUNC(getExertion);

// Units with breathing sounds follow these sounds, so wait for the next one instead of breathing in between
// Otherwise randomize, so that units don't breathe in sync
private _interval = if (_hasSound) then {
    BREATH_SOUND_TIMEOUT
} else {
    linearConversion [0, 1, _exertion, 4, 1.5, true] * (0.85 + random 0.3)
};

_unit setVariable [QGVAR(nextBreath), [CBA_missionTime + _interval, CBA_missionTime + random 0.5]];

if (
    ((eyePos _unit) select 2) > 0 && // underwater command is not reliable for units
    {!(_unit getVariable [QEGVAR(medical,inCardiacArrest), false])} &&
    {!(_unit getVariable [QGVAR(disableBreath), false])} && // API, e.g. for units with closed helmets
    {!isObjectHidden _unit} &&
    {!(_unit isKindOf "VirtualMan_F")} && // Invisible units, e.g. Zeus, spectator and headless client
    {GVAR(breathEffectAiming) || {_unit != ACE_player} || {cameraView != "GUNNER"}}
) then {
    // Calm units breathe through their nose
    private _isNose = !_isSpeaking && {!_hasSound} && {_exertion < BREATH_NOSE_EXERTION};

    [_unit, GVAR(breathIntensity), _exertion, _isSpeaking, _isNose] call FUNC(createBreath);
};
