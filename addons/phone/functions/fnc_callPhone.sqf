#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Lets the mission call one or more phones. Players can answer and hear a sound that is only played for them.
 * Phones that can't be reached are called as soon as they can. Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers or an array of them <OBJECT, STRING or ARRAY>
 * 1: Name or number of the caller. Only numbers can be called back <STRING> (default: "")
 * 2: Sound: class of CfgSounds, or file with its extension in the mission or an addon. The call ends with it <STRING> (default: "")
 * 3: Text that is shown during the call <STRING> (default: "")
 * 4: Code, executed on the server when a player answers <CODE> (default: {})
 * - 0: Unit <OBJECT>
 * - 1: Number of the phone <STRING>
 * - 2: Caller <STRING>
 * - 3: Arguments <ANY>
 * 5: Arguments <ANY> (default: [])
 * 6: How often it calls if nobody answers, -1 until somebody does <NUMBER> (default: 1)
 * 7: Seconds between two calls <NUMBER> (default: 30)
 * 8: Code, executed on the server at the end. Gets the same arguments and the result: "completed", "ended" (hung up by the player) or "missed" (no calls left) <CODE> (default: {})
 *
 * Return Value:
 * Number of phones <NUMBER>
 *
 * Example:
 * [player, "Informant", "sounds\informant.ogg", "", {hint "Answered"}, [], -1, 60] call ace_phone_fnc_callPhone
 *
 * Public: Yes
 */

params [
    ["_recipients", "", ["", objNull, []]],
    ["_caller", "", [""]],
    ["_sound", "", [""]],
    ["_text", "", [""]],
    ["_code", {}, [{}]],
    ["_args", []],
    ["_attempts", 1, [0]],
    ["_pause", 30, [0]],
    ["_endCode", {}, [{}]]
];

if (!isServer || {_attempts == 0}) exitWith {0};

if !(_recipients isEqualType []) then {
    _recipients = [_recipients];
};

_caller = _caller call FUNC(cleanSender);

private _numbers = (_recipients apply {_x call FUNC(resolveNumber)}) select {_x in GVAR(sims)};
_numbers = _numbers arrayIntersect _numbers;

{
    GVAR(missionCallCount) = GVAR(missionCallCount) + 1;

    GVAR(missionCalls) set [format ["mission_%1", GVAR(missionCallCount)], createHashMapFromArray [
        ["number", _x],
        ["caller", _caller],
        ["sound", _sound],
        ["text", _text],
        ["code", _code],
        ["args", _args],
        ["attempts", round _attempts],
        ["pause", _pause max 0],
        ["endCode", _endCode],
        ["isRinging", false],
        ["nextTime", CBA_missionTime],
        ["endTime", -1]
    ]];
} forEach _numbers;

count _numbers // return
