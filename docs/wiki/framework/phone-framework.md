---
layout: wiki
title: Phone Framework
description: Explains how to use the mobile phone in missions and other addons.
group: framework
order: 5
parent: wiki
mod: ace
version:
  major: 3
  minor: 22
  patch: 0
---

## 1. Numbers
A number has up to 12 characters of `0-9`, `*` and `#`. Spaces are ignored. Avoid numbers with four digits, ACE Explosives uses them for explosives.

The number of a unit's first phone can be set with the `Phone Number` attribute in Eden Editor, for players and AI units. If two units have the same number, the second one gets an automatic number.

Numbers, messages and contacts can also be set up without scripts, see [Modules](#3-modules).

### 1.1 Registering a number

`ace_phone_fnc_registerNumber`
Must be called on the server. Registering a number again replaces everything, including the remaining uses.

Code and condition are executed on the server, in the unscheduled environment. Commands like `sleep` and `waitUntil` don't work there, use `CBA_fnc_waitAndExecute` and `CBA_fnc_waitUntilAndExecute` instead.

```sqf
 * Registers a phone number that executes code when it is called or gets a message. Replaces an earlier registration of the same number.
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
 * 6: How often it can be used, -1 for unlimited <NUMBER> (default: -1)
 * 7: Seconds until it can be used again <NUMBER> (default: 0)
 * 8: Message the caller or sender gets as an answer, empty for none <STRING> (default: "")
 * 9: Sound the caller hears: class of CfgSounds, or file with its extension in the mission or an addon <STRING> (default: "")
 * 10: Text that is shown during the call <STRING> (default: "")
 *
 * Return Value:
 * Number was registered <BOOL>
```

#### Examples

Opens a bar gate named `gate` for 10 seconds, but only for BLUFOR:

```sqf
["5550123", {
    params ["_caller", "_callerNumber", "_number", "_gate"];

    _gate animateSource ["Door_1_sound_source", 1];

    [{
        params ["_gate"];

        _gate animateSource ["Door_1_sound_source", 0];
    }, [_gate], 10] call CBA_fnc_waitAndExecute;
}, {
    params ["_caller"];

    side group _caller == west
}, gate] call ace_phone_fnc_registerNumber;
```

Calls in artillery up to three times with the message `FIRE`, at most once a minute, and confirms it:

```sqf
["5550199", {
    params ["_sender"];

    [_sender] call My_fnc_startArtillery;
}, {true}, [], 1, "FIRE", 3, 60, "Rounds on the way"] call ace_phone_fnc_registerNumber;
```

#### Changing the remaining uses

`ace_phone_fnc_setNumberUses`
Must be called on the server.

```sqf
 * Changes how often a phone number that was registered with ace_phone_fnc_registerNumber can still be used.
 *
 * Arguments:
 * 0: Number <STRING>
 * 1: Uses, -1 for unlimited <NUMBER>
 * 2: Add to the remaining uses instead of replacing them, can be negative. Unlimited numbers stay unlimited <BOOL> (default: false)
 *
 * Return Value:
 * Number is registered <BOOL>
```

```sqf
["5550199", 2, true] call ace_phone_fnc_setNumberUses; // Two more uses
```

### 1.2 Removing a number

`ace_phone_fnc_unregisterNumber`
Must be called on the server.

```sqf
["5550123"] call ace_phone_fnc_unregisterNumber;
```

### 1.3 Getting the number of a unit

`ace_phone_fnc_getNumber`
Must be called on the server. Returns the number of the first phone in the inventory, or an empty string if the unit has no phone in use.

Players get their number shortly after they have the phone in their inventory, so it isn't available yet when the mission starts. The event `ace_phone_ready` tells when it is.

```sqf
[_unit] call ace_phone_fnc_getNumber;
```

### 1.4 Sending a message

`ace_phone_fnc_sendMessage`
Must be called on the server. Every phone gets the message after its own random time, set by `Maximum Message Delivery Time`, so that a message to everybody doesn't arrive everywhere at once. Phones that are switched off or that nobody carries get it later, and so do personal numbers of players who haven't joined yet.

Units whose phone isn't ready yet are skipped, see [Getting the number of a unit](#13-getting-the-number-of-a-unit). The same applies to `ace_phone_fnc_addContact`. The [modules](#3-modules) wait for them.

```sqf
 * Sends a message to one or more phones. Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers or an array of them <OBJECT, STRING or ARRAY>
 * 1: Text, can have any length <STRING>
 * 2: Name or number of the sender. Only numbers can be called or answered, "0" or an empty string is an unknown sender <STRING> (default: "")
 * 3: Condition, checked for every recipient. They don't get the message if it doesn't return true <CODE> (default: {true})
 * - 0: Unit that has or had the phone, can be null <OBJECT>
 * - 1: Number of the recipient <STRING>
 * - 2: Text <STRING>
 * - 3: Arguments <ANY>
 * 4: Arguments <ANY> (default: [])
 *
 * Return Value:
 * Number of recipients, including personal numbers nobody has yet <NUMBER>
```

#### Examples

```sqf
[player_1, "Return to base", "HQ"] call ace_phone_fnc_sendMessage;
[allPlayers, "The gate opens with 555 0123", "555 0100"] call ace_phone_fnc_sendMessage;
[allPlayers, "Officers to the HQ", "HQ", {rankId (_this select 0) >= 3}] call ace_phone_fnc_sendMessage;
```

### 1.5 Adding a contact

`ace_phone_fnc_addContact`
Must be called on the server. The contact only exists in the current mission.

```sqf
 * Adds a contact to one or more phones for the current mission. Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Name, up to 14 characters <STRING>
 * 2: Number of the contact <STRING>
 *
 * Return Value:
 * Number of phones that have the contact now <NUMBER>
```

#### Example

```sqf
[allPlayers, "HQ", "555 0100"] call ace_phone_fnc_addContact;
```

`ace_phone_fnc_removeContact` removes it again, also if a player has saved the number on the phone. Contacts on the card of a player stay:

```sqf
[allPlayers, "555 0100"] call ace_phone_fnc_removeContact;
```

### 1.6 Switching phones on or off

`ace_phone_fnc_setPower`
Must be called on the server.

```sqf
 * Switches one or more phones on or off. Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Switch on <BOOL> (default: true)
 *
 * Return Value:
 * Number of phones that have been switched <NUMBER>
```

#### Example

```sqf
[allPlayers, false] call ace_phone_fnc_setPower;
```

### 1.7 Setting the reception

`ace_phone_fnc_setReception`
Must be called on the server. Phones only stop working without any reception: They can't call, be called or send messages, and get messages later.

```sqf
 * Sets the highest reception of one or more phones. Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Bars from 0 (no reception) to 5 <NUMBER> (default: 5)
 *
 * Return Value:
 * Number of phones that have been changed <NUMBER>
```

### 1.8 Areas without reception

`ace_phone_fnc_addReceptionArea`
Must be called on the server. Phones that nobody carries are not affected.

```sqf
 * Adds an area with bad or no reception. Phones without reception can't call, be called or send messages, and get messages later.
 * If areas overlap, the lowest value counts. Must be called on the server.
 *
 * Arguments:
 * 0: Area: trigger, marker, location or [center, a, b, angle, is rectangle, height] <OBJECT, STRING, LOCATION or ARRAY>
 * 1: Highest number of bars from 0 (no reception) to 5 <NUMBER> (default: 0)
 * 2: Explosives in the area can't be detonated by phones either <BOOL> (default: false)
 * 3: Object that causes it, e.g. a jammer. The area is removed once it is destroyed <OBJECT> (default: objNull)
 *
 * Return Value:
 * ID of the area, -1 if it is invalid <NUMBER>
```

```sqf
private _id = [[getPosATL tower, 500, 500], 1] call ace_phone_fnc_addReceptionArea; // Bad reception, only changes the display
[_id] call ace_phone_fnc_removeReceptionArea;

[[jammer, 200, 200], 0, true, jammer] call ace_phone_fnc_addReceptionArea; // Moves with the jammer until it is destroyed
```

### 1.9 Calling players

`ace_phone_fnc_callPhone`
Must be called on the server. The phone rings for 24 seconds per attempt. Declining a call counts as an attempt as well. The sound is only played for the player who has answered, and continues when the phone is put away.

```sqf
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
```

```sqf
[player_1, "Informant", "sounds\informant.ogg", "", {
    params ["_unit", "_number", "_caller", "_args"];

    (format ["%1 has answered", name _unit]) remoteExec ["systemChat"];
}, [], -1, 60, {
    params ["_unit", "_number", "_caller", "_args", "_result"];

    if (_result == "completed") then {
        ["informantHeard", "SUCCEEDED"] call BIS_fnc_taskSetState;
    };
}] call ace_phone_fnc_callPhone;
```

`ace_phone_fnc_cancelCall` stops calls that were not answered yet, without executing their code:

```sqf
[allPlayers, "Informant"] call ace_phone_fnc_cancelCall;
```

### 1.10 Phones in objects

`ace_phone_fnc_addPhoneObject`
Must be called on the server.

```sqf
 * Hides a phone in an object of the world, e.g. on a table. Players can take it with an interaction.
 * Use ace_phone_fnc_addContents with the returned number to fill it. Must be called on the server.
 *
 * Arguments:
 * 0: Object <OBJECT>
 * 1: Number of the phone, empty for a random one <STRING> (default: "")
 * 2: Code, executed on the server when it is taken <CODE> (default: {})
 * - 0: Unit <OBJECT>
 * - 1: Number of the phone <STRING>
 * - 2: Object <OBJECT>
 * - 3: Arguments <ANY>
 * 3: Arguments <ANY> (default: [])
 * 4: Delete the object when the phone is taken <BOOL> (default: true)
 *
 * Return Value:
 * Number of the phone, empty if it could not be created <STRING>
```

```sqf
private _number = [laptop_1, "", {"Phone found" remoteExec ["systemChat"]}] call ace_phone_fnc_addPhoneObject;
```

### 1.11 Contents of a phone

`ace_phone_fnc_addContents`
Must be called on the server.

```sqf
 * Adds messages, calls and contacts to one or more phones without a sound, as if they were already there.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Units, numbers of the phones or an array of them <OBJECT, STRING or ARRAY>
 * 1: Messages, oldest first <ARRAY> (default: [])
 * - 0: Name or number of the other side <STRING>
 * - 1: Text <STRING>
 * - 2: Time of day from 0 to 24, -1 for the current one <NUMBER> (default: -1)
 * - 3: Was sent by this phone <BOOL> (default: false)
 * 2: Calls, oldest first. Every number is only listed once <ARRAY> (default: [])
 * - 0: Name or number of the other side <STRING>
 * - 1: Time of day from 0 to 24, -1 for the current one <NUMBER> (default: -1)
 * - 2: Was called by this phone, otherwise it is a missed call <BOOL> (default: false)
 * 3: Contacts [name, number] <ARRAY> (default: [])
 *
 * Return Value:
 * Number of phones <NUMBER>
```

```sqf
["55501234", [["Boris", "The truck leaves at 5", 22.5], ["Boris", "Understood", 22.6, true]], [["5550100", 23]], [["Boris", "5550100"]]] call ace_phone_fnc_addContents;
```

`ace_phone_fnc_getContents` returns the messages, calls and contacts of a phone in the same format, but newest first:

```sqf
([player_1] call ace_phone_fnc_getContents) params ["_messages", "_calls", "_contacts"];
```

## 2. Events

### 2.1 Listenable

| Event Name | Description | Passed Parameter(s) | Locality |
| ---------- | ----------- | ------------------- | -------- |
| `ace_phone_answered` | A player has answered a call of the mission or of another player. | `[_unit, _number, _caller]` | Server |
| `ace_phone_called` | A call has ended or was connected. Results are `"connected"`, `"busy"` (also if the call was declined, or if the players can't talk to each other), `"no_answer"`, `"unreachable"` (switched off, not carried by anybody, or a contact of the caller that isn't here), `"unavailable"` (nobody has this number) and `"no_network"` (the caller has no reception). Not raised for explosives. | `[_caller, _callerNumber, _number, _result]` | Server |
| `ace_phone_conversationEnded` | A call of the mission, a call between players or an announcement has ended. Raised for both players. Results are `"completed"` and `"ended"` (hung up by the player). | `[_unit, _number, _otherNumber, _result]` | Server |
| `ace_phone_found` | A phone was taken from an object. | `[_unit, _number, _object]` | Server |
| `ace_phone_messaged` | A player has sent a message to a phone or to a number registered by a script. It may not have arrived yet. | `[_unit, _senderNumber, _number, _text]` | Server |
| `ace_phone_powered` | A phone was switched on or off. | `[_number, _isOn]` | Server |
| `ace_phone_ready` | A player has a phone that can be used. Also raised for phones taken from somebody else. | `[_unit, _number]` | Server |
| `ace_phone_transmitting` | A phone starts or stops to transmit, e.g. because of a call or a message or to stay connected to the network. | `[_unit, _number, _device, _isTransmitting]` | Server |

## 3. Modules
They are in the category `ACE` in Eden Editor. Code and conditions are executed on the server, in the unscheduled environment.

### 3.1 Phone Number
Registers a number, like `ace_phone_fnc_registerNumber`.

- `Reacts To`: Calls, messages or both. With a `Keyword` only messages with this text have an effect.
- `Code` and `Condition` get `[_unit, _theirNumber, _number, _module, _text]`. Use `synchronizedObjects _module` to get the synchronized objects, e.g. a gate.
- `Uses`: -1 for unlimited. It can be changed later with `ace_phone_fnc_setNumberUses`.
- `Cooldown`: Seconds until the number can be used again.
- `Answer`: Message the caller or sender gets from this number.
- `Announcement` and `Announcement Text`: Sound and text for the caller.
- `Contact Name` and `Contact For`: Adds the number to the contacts, also for players who join later.

If triggers are synchronized with the module, the number only works while they are active. The remaining uses are kept when a repeatable trigger is activated again.

The module counts how often the number was used. This activates a trigger after the first call, if the variable name of the module is `my_number`:

```sqf
(my_number getVariable ["ace_phone_useCount", 0]) > 0
```

### 3.2 Phone Message
Sends a message, like `ace_phone_fnc_sendMessage`.

- `Recipients`: Synchronized units, all players, a side or the numbers entered below.
- `Condition` gets `[_unit, _theirNumber, _text, _module]` and is checked for every recipient.
- `Delay`: Seconds until the message is sent.

Without triggers the message is sent at the start of the mission, and to players who join later once they have their phone. With synchronized triggers it is sent every time they are activated.

Zeus has this module as well, in the category `ACE Utility`. If it is placed on a unit, the message can be sent to this unit, its group, all players of its side or all players. Otherwise it can be sent to the players of a side or all players. There are no code and no condition in Zeus, because this would allow clients to execute code on the server.

### 3.3 Phone Contact
Adds any number to the contacts, for example the one of another player or an explosive.

- `Contact For`: Synchronized units, all players, a side or nobody. Players who join later get the contact as well.
- Objects synchronized with the module get an interaction that saves the contact on the phone of the player. Select `Nobody` if it should only be found there, e.g. on a document or a laptop.

With synchronized triggers the contact is added once they are activated. It isn't removed afterwards.

### 3.4 Phone Call
Calls players, like `ace_phone_fnc_callPhone`. They can answer the call and hear a sound that is only played for them.

- `Recipients`, `Condition` and `Delay` work like in `Phone Message`. The condition gets `[_unit, _theirNumber, _module]`.
- `Sound`: Class from `CfgSounds`, or a file with its extension, e.g. `sounds\call.ogg` in the mission folder. The call ends with the sound.
- `Text` is shown during the call. Without a sound the call lasts until the player hangs up.
- `Attempts` and `Pause`: Repeats the call until somebody answers. -1 for unlimited attempts.
- `Code When Answered` gets `[_unit, _theirNumber, _caller, _module]`.
- `Code At The End` gets `[_unit, _theirNumber, _caller, _module, _result]`. Results are `"completed"`, `"ended"` (hung up by the player) and `"missed"` (no attempts left).

Every recipient gets their own call. The module counts answered calls in the variable `ace_phone_useCount`, like `Phone Number`.

### 3.5 Phone Object
Hides a phone in an object, e.g. on a table or in a laptop. If several objects are synchronized with the module, a random one of them has the phone. Players take it with an interaction and can then read it like any other phone.

Messages, calls and contacts are written one per line, oldest first. The time is optional, and a `>` in front of the name or number means that it was sent or dialed by this phone:

```
22:30 | Boris | The truck leaves at 5
22:36 | > Boris | Understood
```

Calls only have a time and a number (`22:30 | 5550100`), contacts a name and a number (`Boris | 5550100`).

`Code` gets `[_unit, _number, _object, _module]` when the phone is taken. The variable `ace_phone_isFound` of the module can be used in a trigger:

```sqf
my_phone getVariable ["ace_phone_isFound", false]
```

### 3.6 Phone Reception
Area with bad or no reception. Phones only stop working at 0 bars.

- Objects synchronized with the module work as jammers: The area is around each of them until it is destroyed.
- With synchronized triggers the area only exists while they are active. For a radio tower that provides the reception, use a trigger with the condition `!alive tower`.
- `Block Explosives`: Phones can't detonate explosives in the area either. This includes the Cellphone of ACE Explosives.

## 4. Ringtones
Addons can add their own ringtones:

```cpp
class ACE_Phone_Ringtones {
    class My_Ringtone {
        displayName = "My Ringtone";
        sound = "my\addon\ringtone.wss"; // No leading backslash, is repeated without a pause while the phone rings
        duration = 3; // (Optional) Length of the sound in seconds, needed for explosives that are triggered by a cellphone, 3 by default
        volume = 1; // (Optional) Multiplier for the volume, 1 by default
    };
};
```

## 5. Applications
Addons and missions can add their own games and other applications. They are in the menu under `Apps`. For missions the class belongs in `description.ext`.

```cpp
class ACE_Phone_Apps {
    class My_App {
        displayName = "My App";
        condition = "true"; // (Optional) The application is hidden if this doesn't return true
        detail = "'Best: 5'"; // (Optional) Returns the text below the selected application
        directionKeys = 1; // (Optional) Arrow keys and numpad work by direction and don't repeat: "2" is up, "8" down, "4" left and "6" right, 0 by default
        onOpen = ""; // (Optional) The application is opened
        onKey = "_this call My_fnc_onKey"; // (Optional) A key is pressed
        onDraw = "call My_fnc_onDraw"; // Returns what the display shows
        onClose = ""; // (Optional) The player leaves the application or puts the phone away
    };
};
```

All of them are only executed for the player who uses the phone, in the unscheduled environment. Use a prefix for the class name.

- `onKey` gets `[_key]`: `"0"` - `"9"`, `"*"`, `"#"`, `"up"`, `"down"`, `"select"` (left key and call key) or `"clear"` (right key). The right key goes back, unless `onKey` returns `true` for it. The end key always closes the application.
- `onDraw` is called after each key and twice a second. Call `ace_phone_fnc_updateDisplay` to update the display in the meantime.
- Incoming calls are shown instead of the application. It doesn't get any keys until then. `ace_phone_fnc_getNotice` returns an empty array if there is nothing like that, e.g. to pause a game.

`onDraw` returns an array. Everything can be left out:

| Index | Content | Type |
| ----- | ------- | ---- |
| 0 | Title | String |
| 1 | One large line, or up to four lines with 18 characters each | String or Array of Strings |
| 2 | Small line at the bottom, not together with four lines or a field | String |
| 3 | Name of the left key | String |
| 4 | Name of the right key, `Back` by default | String |
| 5 | Field of 20 x 9 cells for games: `[_cells, _smallCells]`. Cells are numbered from 0 at the top left to 179 at the bottom right, row by row | Array |

#### Example

Shows how many units are left in the player's group:

```cpp
class ACE_Phone_Apps {
    class My_Group {
        displayName = "Group";
        onDraw = "['Group', format ['%1 alive', {alive _x} count units player]]";
    };
};
```

## 6. Voice systems
Players can only talk to each other on the phone with a voice system. Without one, or if one of them can't use it, the caller gets a busy signal and the other player a missed call. TFAR is supported by using its intercom, so the reception does not change the quality and players who use a radio are not heard on the phone in the meantime. Addons and missions can add their own ones. For missions the class belongs in `description.ext`.

```cpp
class ACE_Phone_VoiceSystems {
    class My_VoiceSystem {
        priority = 10; // The system with the highest priority that both players can use is taken
        condition = "true"; // Server and client: The system is available
        getRoom = "'lobby'"; // Client: Players can only talk if they are in the same room, empty if the player can't talk
        onStart = "_this call My_fnc_start"; // (Optional) Client: [_linkID, _otherUnit, _quality]
        onUpdate = "_this call My_fnc_update"; // (Optional) Client: [_linkID, _quality]
        onStop = "_this call My_fnc_stop"; // (Optional) Client: [_linkID]
        onServerStart = ""; // (Optional) Server: [_linkID, _units, _qualities], return false if there is no free line
        onServerUpdate = ""; // (Optional) Server: [_linkID, _qualities]
        onServerStop = ""; // (Optional) Server: [_linkID, _units]
    };
};
```

- `getRoom` returns a string and is checked every two seconds, e.g. the TeamSpeak server and channel. The call ends if the players are not in the same room anymore.
- The quality is between 0 and 1. It is what the player receives and depends on the reception of the own phone. On the server there is one for each unit, in the same order: caller, called player.
- The phone ends the call if a player hangs up, dies, is unconscious, leaves, or loses the phone or its reception. Units can be null in `onServerStop`.
- The code is executed in the unscheduled environment. Use private variables, and a prefix for the class name.

## 7. Items
`ACE_Phone` is replaced by a numbered class (e.g. `ACE_Phone_17`) as soon as a player has it in their inventory. Only use `ACE_Phone` in missions and loadouts.

Numbered classes only belong to a phone in the current mission. If a mission gives somebody the loadout of another player, both have the same phone. Replace the numbered classes with [`ace_arsenal_fnc_replaceUniqueItemsLoadout`](https://github.com/acemod/ACE3/blob/master/addons/arsenal/functions/fnc_replaceUniqueItemsLoadout.sqf) to avoid that. Loadouts saved in or exported from the arsenals already use `ACE_Phone`.

Phones from another mission are treated like new ones.

Check for any phone with `(items _unit) findIf {_x isKindOf ["ACE_Phone", configFile >> "CfgWeapons"]} != -1`.
