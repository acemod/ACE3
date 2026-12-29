#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Registers a phone number that executes code when it is called or gets a message. Replaces an earlier registration of the same number.
 * Must be called on the server, does nothing on clients. Code and condition are executed on the server (unscheduled).
 * Callers get a busy signal if the number can't be used at the moment. Messages are always sent, but have no effect then.
 *
 * Arguments:
 * 0: Number, up to 12 characters of 0-9, * and # <STRING>
 * 1: Code <CODE>
 * - 0: Caller or sender <OBJECT>
 * - 1: Number of the caller or sender <STRING>
 * - 2: Registered number <STRING>
 * - 3: Arguments <ANY>
 * - 4: Text of the message, empty for calls <STRING>
 * 2: Condition, gets the same arguments. The number can't be used if it doesn't return true <CODE> (default: {true})
 * 3: Arguments <ANY> (default: [])
 * 4: Reacts to calls (0), messages (1) or both (2) <NUMBER> (default: 0)
 * 5: Text a message must have, upper and lower case don't matter. Empty for any text <STRING> (default: "")
 * 6: How often it can be used, -1 for unlimited. See ace_phone_fnc_setNumberUses <NUMBER> (default: -1)
 * 7: Seconds until it can be used again <NUMBER> (default: 0)
 * 8: Message the caller or sender gets as an answer, empty for none <STRING> (default: "")
 * 9: Sound the caller hears: class of CfgSounds, or file with its extension in the mission or an addon <STRING> (default: "")
 * 10: Text that is shown during the call <STRING> (default: "")
 *
 * Return Value:
 * Number was registered <BOOL>
 *
 * Example:
 * ["5550123", {(_this select 3) animateSource ["Door_1_sound_source", 1]}, {side (_this select 0) == west}, gate] call ace_phone_fnc_registerNumber
 *
 * Public: Yes
 */

params [
    ["_number", "", [""]],
    ["_code", {}, [{}]],
    ["_condition", {true}, [{}]],
    ["_args", []],
    ["_trigger", TRIGGER_CALL, [0]],
    ["_keyword", "", [""]],
    ["_uses", USES_UNLIMITED, [0]],
    ["_cooldown", 0, [0]],
    ["_reply", "", [""]],
    ["_sound", "", [""]],
    ["_text", "", [""]]
];

if (!isServer) exitWith {false};

private _dialable = _number call FUNC(sanitizeNumber);

if (_dialable == "" || {_dialable != _number regexReplace ["\s", ""]}) exitWith {
    ERROR_1("Number [%1] can't be dialed",_number);

    false // return
};

if (_dialable in GVAR(sims)) exitWith {
    ERROR_1("Number [%1] already belongs to a phone",_number);

    false // return
};

if (_dialable in GVAR(services)) then {
    WARNING_1("Number [%1] was already registered - replacing it",_dialable);
};

GVAR(services) set [_dialable, createHashMapFromArray [
    ["code", _code],
    ["condition", _condition],
    ["args", _args],
    ["trigger", _trigger],
    ["keyword", toUpper trim _keyword],
    ["uses", round _uses max USES_UNLIMITED],
    ["cooldown", _cooldown],
    ["nextUse", -1],
    ["reply", _reply],
    ["sound", _sound],
    ["text", _text]
]];

true // return
