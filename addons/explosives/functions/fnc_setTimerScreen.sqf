#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Puts a (local) screen on an explosive, it shows the time left until detonation.
 * If the explosive already has a screen, its time is set instead.
 * Does nothing if the explosive's ammo has no ace_explosives_timerScreen config entry that fits its model.
 *
 * Arguments:
 * 0: Explosive <OBJECT>
 * 1: Detonation time (CBA_missionTime) <NUMBER>
 * 2: Detonation time of a running timer was corrected <BOOL> (default: false)
 * 3: Day and time of day the explosive detonates at, counts down in in-game time if given <ARRAY> (default: [])
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, CBA_missionTime + 60] call ace_explosives_fnc_setTimerScreen
 *
 * Public: No
 */

params [["_explosive", objNull, [objNull]], ["_endTime", 0, [0]], ["_isCorrection", false, [false]], ["_clockTarget", [], [[]]]];
TRACE_4("setTimerScreen",_explosive,_endTime,_isCorrection,_clockTarget);

// Explosive can already be gone for JIP clients
if (isNull _explosive) exitWith {};

private _index = GVAR(timerScreens) findIf {(_x select 0) isEqualTo _explosive};

if (_index != -1) exitWith {
    private _timerScreen = GVAR(timerScreens) select _index;

    // If the explosive has several timers, the first one to run out detonates it
    // A corrected time replaces the one shown, also if another timer of the explosive runs out earlier
    if (_isCorrection || {_endTime < _timerScreen select 1}) then {
        _timerScreen set [1, _endTime];
        _timerScreen set [6, _clockTarget];
    };
};

if (!GVAR(showTimerScreen)) exitWith {};

private _config = configOf _explosive;
private _entry = _config >> QGVAR(timerScreen);

if (!isArray _entry) exitWith {};

// Position only fits the model of the class that defines it, an inheriting class can have another model
private _definedIn = (configHierarchy _entry) select -2;

if (getText (_definedIn >> "model") != getText (_config >> "model")) exitWith {};

(getArray _entry) params [["_position", [], [[]]], ["_vectorDir", [0, 1, 0], [[]], 3], ["_vectorUp", [0, 0, 1], [[]], 3], ["_scale", 1, [0]], ["_class", "ACE_Explosives_TimerScreen", [""]]];

if (count _position != 3) exitWith {};

// Displays of removed screens stay loaded, so use them again
private _uiName = if (GVAR(timerScreensUnused) isEqualTo []) then {
    GVAR(timerScreenCount) = GVAR(timerScreenCount) + 1;
    format [QGVAR(timerScreen_%1), GVAR(timerScreenCount)]
} else {
    GVAR(timerScreensUnused) deleteAt 0
};

// Put in place by the PFH, as explosives are still turned after their timer was started
// Not a simple object, as the game often does not draw ones as small as this
private _object = createVehicleLocal [_class, [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object enableSimulation false;
_object allowDamage false;
_object setObjectTexture [0, format ['#(rgb,256,128,1)ui("%1","%2")', QGVAR(timerScreenUI), _uiName]];

// Show only one variant of the screen's model. It has to be the same one for all players, so it depends on the net ID
private _screenConfig = configOf _object;
private _variants = getArray (_screenConfig >> QGVAR(variants));

if (_variants isNotEqualTo []) then {
    // Net IDs of explosives often have the same distance to each other, the golden ratio spreads them evenly
    private _id = parseNumber ((netId _explosive splitString ":") param [1, "0"]);
    private _shown = floor (((_id % 1000) * 0.618034 % 1) * count _variants);
    private _selections = getArray (_screenConfig >> "hiddenSelections");

    {
        if (_forEachIndex != _shown) then {
            _object setObjectTexture [_selections find _x, ""];
        };
    } forEach _variants;
};

GVAR(timerScreens) pushBack [_explosive, _endTime, _object, _uiName, [_position, vectorNormalized _vectorDir, vectorNormalized _vectorUp, _scale], [], _clockTarget];

if (count GVAR(timerScreens) == 1) then {
    [LINKFUNC(updateTimerScreens), 0.25] call CBA_fnc_addPerFrameHandler;
};
