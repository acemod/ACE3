#include "..\script_component.hpp"
/*
 * Author: KoffeinFlummi
 * Creates the flashbang effect and knock out AI units.
 *
 * Arguments:
 * 0: Flashbang position ASL <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [[0,0,0]] call ace_grenades_fnc_flashbangExplosionEH
 *
 * Public: No
 */

#define FLASHBANG_RADIUS 20

params ["_grenadePosASL"];
TRACE_1("params",_grenadePosASL);

// Compensate for grenade glitching into ground
private _grenadePosForCheckASL = _grenadePosASL vectorAdd [0, 0, 0.2];

// Affect local AI (players are not local, except for ACE_player)
private _affected = ([ASLToAGL _grenadePosASL, FLASHBANG_RADIUS, FLASHBANG_RADIUS, 0, false, FLASHBANG_RADIUS] nearEntities [["CAManBase"], false, true, true]) - [ACE_player];

{
    private _unit = _x;
    private _strength = 1 - (((eyePos _unit) vectorDistance _grenadePosASL) min FLASHBANG_RADIUS) / FLASHBANG_RADIUS;

    TRACE_3("FlashBangEffect Start",_unit,((eyePos _unit) vectorDistance _grenadePosASL),_strength);

    [_unit, true] call EFUNC(common,disableAI);

    // Make AI try to look away
    private _dirToFlash = _unit getDir _grenadePosASL;
    _unit setDir (_dirToFlash + linearConversion [0.2, 1, _strength, 40, 135] * selectRandom [-1, 1]);

    private _flashReactionDebounce = _unit getVariable [QGVAR(flashReactionDebounce), 0];
    _unit setVariable [QGVAR(flashReactionDebounce), _flashReactionDebounce max (CBA_missionTime + (7 * _strength))];

    if (_flashReactionDebounce >= CBA_missionTime) then {
        continue;
    };

    // Not used internally but could be useful for other mods
    _unit setVariable [QGVAR(flashStrength), _strength, true];

    [QGVAR(flashbangedAI), [_unit, _strength, _grenadePosASL]] call CBA_fnc_localEvent;

    {
        _unit setSkill [_x, (_unit skill _x) / 50];
    } forEach SUBSKILLS;

    [{
        CBA_missiontime >= _this getVariable [QGVAR(flashReactionDebounce), 0]
    }, {
        params ["_unit"];

        _unit setVariable [QGVAR(flashStrength), nil, true];

        // Make sure we don't enable AI for unconscious units
        if (_unit call EFUNC(common,isAwake)) then {
            [_unit, false] call EFUNC(common,disableAI);
        };

        {
            _unit setSkill [_x, (_unit skill _x) * 50];
        } forEach SUBSKILLS;
    }, _unit] call CBA_fnc_waitUntilAndExecute;
} forEach (_affected select {local _x && {_x call EFUNC(common,isAwake)} && {(lineIntersectsSurfaces [_grenadePosForCheckASL, eyePos _x, _x]) isEqualTo []}});

if (!hasInterface) exitWith {};

// Create flash to illuminate environment
private _light = "#lightpoint" createVehicleLocal ASLToAGL _grenadePosASL;
_light setPosASL _grenadePosASL;

_light setLightBrightness 20;
_light setLightAmbient [1, 1, 1];
_light setLightColor [1, 1, 1];
_light setLightDayLight true;
_light setLightAttenuation [0, 1, 5, 1000, 0, 20];

// Reduce the light after 0.1 seconds
[{
    _this setLightBrightness 5;

    // Delete the light after 0.2 more seconds
    [{deleteVehicle _this}, _this, 0.2] call CBA_fnc_waitAndExecute;
}, _light, 0.1] call CBA_fnc_waitAndExecute;

// Ignore dead and placeable logic (zeus / spectator)
if (!alive ACE_player || {(getNumber (configOf ACE_player >> "isPlayableLogic")) == 1}) exitWith {};

// Affect local player, independently of distance
// Check for line of sight to the grenade
private _eyePos = eyePos ACE_player; // PositionASL
private _strength = 1 - ((_eyePos vectorDistance _grenadePosASL) min FLASHBANG_RADIUS) / FLASHBANG_RADIUS;

// Check for line of sight (check 4 points in case grenade is stuck in an object or underground)
private _losCount = {
    !lineIntersects [_grenadePosForCheckASL vectorAdd _x, _eyePos, ACE_player]
} count [[0, 0, 0], [0, 0, 0.2], [0.1, 0.1, 0.1], [-0.1, -0.1, 0.1]];
TRACE_1("Line of sight count (out of 4)",_losCount);

private _losCoefficient = [1, 0.1] select (_losCount <= 1);
_strength = _strength * _losCoefficient;

// Add ace_hearing ear ringing sound effect
if (["ace_hearing"] call EFUNC(common,isModLoaded) && {_strength > 0} && {EGVAR(hearing,damageCoefficent) > 0.25}) then {
    private _earringingStrength = 40 * _strength;
    [_earringingStrength] call EFUNC(hearing,earRinging);
    TRACE_1("Earringing Strength",_earringingStrength);
};

// Add ace_medical pain effect
if (GETEGVAR(medical,enabled,false) && {_strength > 0.1} && {isDamageAllowed ACE_player} && {ACE_player getVariable [QEGVAR(medical,allowDamage), true]}) then {
    [ACE_player, _strength / 2] call EFUNC(medical,adjustPainLevel);
};

// Effect on vision has a wider range, with a higher falloff
_strength = 1 - (((_eyePos vectorDistance _grenadePosASL) min 25) / 25) ^ 0.4;
_strength = _strength * _losCoefficient;

// Account for people looking away by slightly reducing the effect for visual effects.
private _eyeDir = ((AGLToASL positionCameraToWorld [0, 0, 1]) vectorDiff (AGLToASL positionCameraToWorld [0, 0, 0]));
private _dirToUnitVector = _eyePos vectorFromTo _grenadePosASL;
private _angleDiff = acos (_eyeDir vectorDotProduct _dirToUnitVector);
TRACE_2("",_angleDiff,((1 - (_angleDiff - 45) / (120 - 45)) max 0));

// From 0-45°, full effect
if (_angleDiff > 45) then {
    _strength = _strength * ((1 - (_angleDiff - 45) / (120 - 45)) max 0);
};

// Blind player
if (_strength > 0.1) then {
    (ACE_player getVariable [QGVAR(flashInfo), [0, 0, 0]]) params ["_currentStrength", "_startTime"];

    // Only overwrite if new flash strength is bigger than the old one
    if (_currentStrength >= _strength && {CBA_missionTime - _startTime <= 7 * _currentStrength}) exitWith {};

    ACE_player setVariable [QGVAR(flashInfo), [_strength, CBA_missionTime, false]];

    GVAR(flashbangPPEffectCC) ppEffectAdjust [1, 1, (0.8 + _strength) min 1, [[1, 1, 1, 0], [0.3, 0.3, 0.3, 1]] select EGVAR(common,epilepsyFriendlyMode), [0, 0, 0, 1], [0, 0, 0, 0]];
    GVAR(flashbangPPEffectCC) ppEffectCommit 0.01;

    // If enabled, means PFH is running - only have 1 PFH at a time
    if (ppEffectEnabled GVAR(flashbangPPEffectCC)) exitWith {};

    GVAR(flashbangPPEffectCC) ppEffectEnable true;

    [{
        params ["_player", "_pfhID"];

        (_player getVariable [QGVAR(flashInfo), [0, 0, false]]) params ["_currentStrength", "_startTime", "_recovering"];

        private _timeDiff = CBA_missionTime - _startTime;

        // FULLRECOVERY - end effect
        if (!alive _player || {_player != ACE_player} || {_recovering && {_timeDiff > (17 * _currentStrength)}}) exitWith {
            _pfhID call CBA_fnc_removePerFrameHandler;

            _player setVariable [QGVAR(flashInfo), nil];

            GVAR(flashbangPPEffectCC) ppEffectEnable false;
        };

        // PARTIALRECOVERY - start decreasing effect over time
        if (!_recovering && {_timeDiff > (7 * _currentStrength)}) then {
            (_player getVariable QGVAR(flashInfo)) set [2, true];

            GVAR(flashbangPPEffectCC) ppEffectAdjust [1, 1, 0, [[1, 1, 1, 0], [0.3, 0.3, 0.3, 1]] select EGVAR(common,epilepsyFriendlyMode), [0, 0, 0, 1], [0, 0, 0, 0]];
            GVAR(flashbangPPEffectCC) ppEffectCommit (10 * _currentStrength);
        };
    }, 0.25, ACE_player] call CBA_fnc_addPerFrameHandler;
};

// Make player flinch
if (_strength <= 0.2) exitWith {};

private _minFlinch = linearConversion [0.2, 1, _strength, 0, 60, true];
private _maxFlinch = linearConversion [0.2, 1, _strength, 0, 95, true];
private _flinch    = (_minFlinch + random (_maxFlinch - _minFlinch)) * selectRandom [-1, 1];
ACE_player setDir (getDir ACE_player + _flinch);

[QGVAR(flashbangedPlayer), [_strength, _grenadePosASL]] call CBA_fnc_localEvent;
