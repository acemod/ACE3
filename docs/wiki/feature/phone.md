---
layout: wiki
title: Mobile Phone
component: phone
description: Adds a mobile phone with its own number.
group: feature
category: equipment
parent: wiki
mod: ace
version:
  major: 3
  minor: 22
  patch: 0
---

## 1. Overview
Adds a mobile phone. Every phone has its own number and keeps it when it changes hands.

- Shows the time and date of the mission.
- Call other phones. Players can talk to each other with a [voice system]({{ site.baseurl }}/wiki/framework/phone-framework.html#6-voice-systems) of another addon. Otherwise the other phone shows a missed call.
- Answer calls of the mission and of other players.
- Write messages to other phones and save contacts.
- Call numbers set up by the mission or send messages to them, e.g. to open a gate.
- Find contacts in the mission, e.g. on documents or laptops.
- Detonate explosives, in the same way as the Cellphone of ACE Explosives.
- Use the alarm and the timer.
- Play Snake.

## 2. Usage

### 2.1 Opening the phone
- Use Self Interact <kbd>Ctrl</kbd>+<kbd>⊞&nbsp;Win</kbd> (ACE3 default).
- Select the `Equipment` option.
- Select the `Mobile Phone` option.

The context menu of the phone in the inventory opens it as well.

`Toggle Handheld Device` <kbd>Home</kbd> (ACE3 default) opens and closes the phone as well. There is also a separate keybind, which is unbound by default.

With several phones, the keys open the one that was used last. If there is none, they open the own phone, otherwise the first one in the inventory. To use another phone, open it with its context menu or select its number in Self Interact.

### 2.2 Keys
All keys can be clicked or used with the keyboard. The display shows what the two keys below it do. Hovering over a key shows its keyboard key.

| Key | Keyboard |
| --- | -------- |
| 0 - 9 | <kbd>0</kbd> - <kbd>9</kbd>, also on the numpad |
| * | <kbd>Num *</kbd> |
| # | <kbd>Num /</kbd> |
| Left key below the display, e.g. menu, select, send | <kbd>Enter</kbd>, in lists and while reading also <kbd>Num Enter</kbd> |
| Right key below the display, e.g. back, delete | <kbd>Backspace</kbd> or <kbd>Num ,</kbd> |
| Call | <kbd>Num Enter</kbd>, except in lists and while reading |
| End call, back to the start screen, switch on or off when held | <kbd>Num -</kbd> |
| Up and down, volume when held on the start screen | <kbd>↑</kbd> and <kbd>↓</kbd>, in lists also <kbd>Num 8</kbd> and <kbd>Num 2</kbd> |

### 2.3 Calling
- Enter a number and press the call key.
- Without a number, use up and down to select one of the last calls or explosives and press the call key. The call key alone opens the call list.
- In lists and while reading a message, clicking the call key calls the selected number directly.
- After entering a number, use up and down for more options, e.g. to write a message or to save the number.

People nearby can hear the dial tone, up to 10 m on the highest volume. On volume 1, silent and vibrate only the caller can hear it.

The call list shows the direction of a call with an arrow. A cross means that the call was missed or didn't get through, a question mark that the number doesn't exist.

Calls can be answered with the left key or the call key, and declined with the right key or the end key. The phone can be put away during the call. Up and down scroll through longer texts.

### 2.4 Switching on and off
Hold the end key, or use the interaction or the context menu of the phone in the inventory.

A phone that is switched off can neither be called nor call others, and it doesn't show missed calls. Messages arrive once it is switched on again. A silent phone still is reachable.

Callers can't reach phones that are switched off or that nobody carries, and contacts that are not in the mission.

Phones without reception can't call, be called or send messages. Messages arrive once there is reception again. The bars on the left side of the screen show it.

Phones transmit during calls, when messages are sent or arrive, when they are switched on or off, and every few minutes to stay connected to the network (setting `Network Connection Interval`).

### 2.5 Ringtone and volume
- Press the left key on the start screen to open the menu.
- Select `Ringtone` or `Volume` to open the list.
- Up and down play a preview, the left key saves the selected one. The right key goes back without changing anything.
- On the start screen, hold up to make the phone louder or down to make it quieter.

The volume can be silent, vibrate or 1 to 5. It also applies to the sounds of the keys. On vibrate all keys except for `0` - `9`, `*` and `#` give a short buzz, on silent there is nothing. The symbol and the bars on the right side of the screen show it.

The phone rings while somebody is calling and shows who it is. The left key, the call key or the end key silences it. After the last call it plays a short tone and shows the missed call on its screen. The sounds can be heard by everybody nearby, depending on the volume. In vehicles only the crew can hear them. Vibrating can only be heard by the owner and right next to them.

### 2.6 Messages
- Select `Messages` in the menu and then `Write message`, write the text and press the left key.
- Enter a number or use up and down to select a contact, then press the left key again.

New messages are shown on the start screen and listed under `Messages` in the menu. An envelope marks unread ones on both screens. Messages you have sent are marked with an arrow, or with a check mark once they have arrived. Servers can disable these delivery reports.

Messages take a few seconds. Those to phones that can't be reached wait until the end of the mission, also if the player joins later. There is no error for a personal number that belongs to nobody. The left key opens the options while reading, e.g. to answer or delete the message. A phone keeps the last 20 messages. Players can use up to 160 characters by default, servers can change this with the setting `Maximum Message Length`.

### 2.7 Writing
Press a key repeatedly to get its other characters, or hold it for the digit. Wait a second to write two characters of the same key.

| Key | Characters |
| --- | ---------- |
| 0 | Space |
| 1 | Punctuation |
| 2 - 9 | Letters, special letters follow after the digit |
| * | Symbols |
| # | Switches between `abc`, `ABC` and `123`. Cyrillic letters are available if the game language is Russian |

- With the setting `Direct Keyboard Input` text is typed with the letters of the keyboard instead.
- With the setting `Numpad When Writing` the numpad can work by position, so <kbd>Num 7</kbd> is the key 1 at the top left of the phone. Numbers are always entered by digit.

### 2.8 Contacts
New contacts are only saved on the phone and last for the current mission. To keep one, select it in the contacts and then `Store on card`. Contacts on the card are saved in the player profile and are available in other missions as well. This also works for contacts from the mission. The card has space for 100 contacts.

- `Remove from card` removes the contact from the player profile, it stays on the phone for the current mission.
- `Delete` removes it from both the phone and the card.
- Renaming a contact on the card also changes it there.

Only the own phone has a card, and only with the default setting for `Number of New Phones`.

Phones of other players show all contacts on the phone, but only those from the card that exist in the current mission. Changes made there don't affect the card of the owner.

Explosives with a cellphone are in the folder `Explosives` at the top of the contacts. It is only shown while there are any. Their numbers are saved on the phone, so whoever has it can detonate them.

### 2.9 Alarm and timer
They are in the menu under `Apps`. Enter four digits and press the left key. The left key also deletes an alarm or stops a timer that is running.

- The alarm uses the time of the mission and rings once, today or tomorrow. It also rings if the time was skipped.
- The timer uses minutes and seconds.
- `Real Time` shows the time of your computer. Enter four digits for an alarm that uses this time.

The alarm and the timer are shown on the start screen. All of them keep running when the phone is put away. The phone rings with its ringtone and volume, so people nearby can hear it. The left key, the call key or the end key stops it.

There is no sound if the phone is switched off, or if the player doesn't carry it anymore. An alarm or timer that is due in the meantime is lost. Somebody else who gets the phone doesn't get its alarm or timer.

The alarm in `Real Time` belongs to the player instead of the phone. It is saved in the player profile and stays set after respawning and in other missions. It beeps like an alarm clock instead of playing the ringtone, but also depends on the volume. If the player has no phone that is switched on, or another alarm is not confirmed yet, it rings up to an hour later as soon as possible.

### 2.10 Snake
Select `Apps` and then `Snake` in the menu. Eat to grow and get points, and don't hit the walls or yourself. The snake gets faster over time.

| Key | Keyboard |
| --- | -------- |
| 2 and 8, or up and down | <kbd>↑</kbd> and <kbd>↓</kbd>, or <kbd>Num 8</kbd> and <kbd>Num 2</kbd> |
| 4 and 6 for left and right | <kbd>←</kbd> and <kbd>→</kbd>, or <kbd>Num 4</kbd> and <kbd>Num 6</kbd> |
| Left key below the display to start, pause and continue | <kbd>Enter</kbd> or <kbd>Num Enter</kbd> |

Incoming calls, alarms, leaving the game and closing the phone pause it. It can be continued later in the same mission. The best result is saved in the player profile, also from games that are not finished.

### 2.11 Modules
Mission makers can use these modules in Eden Editor:

- `Phone Number`: Something happens when the number is called or gets a message.
- `Phone Message`: Sends a message at the start of the mission or when a trigger is activated.
- `Phone Contact`: Adds a contact to phones, or lets players save it by interacting with an object.
- `Phone Call`: Calls players, who can answer and hear a sound. Can be repeated until they do.
- `Phone Object`: Hides a phone with messages, calls and contacts in an object.
- `Phone Reception`: Area with bad or no reception, also for jammers.

Zeus can send messages with `Phone Message` in the category `ACE Utility`. The [Phone Framework]({{ site.baseurl }}/wiki/framework/phone-framework.html) explains the options.

## 3. Numbers
The first phone of a player is their personal one. By default, its number is based on the player's Steam ID and is the same in all missions and on all servers. There is no Steam ID in singleplayer, so the number is a different one there. Any further phone gets a random number.

Every number only exists once. If a player without their personal phone gets a new one, e.g. after respawning or because the old one was stolen, the number moves to the new phone together with all messages, contacts and explosives. If the old phone still exists, its SIM card is blocked:

- It has no number and no network anymore, so it can't call, be called, send messages, detonate explosives or be tracked. A call ends at once.
- Everything that was on it until then can still be read, except for contacts on the card. The alarm, the timer and the applications still work.
- It stays blocked, also if the owner gets it back.

The personal phone in a saved loadout counts as a new one if the old phone still exists.

With the setting `Number of New Phones` every new phone can get a new number instead. Old phones keep working then, and the new one is empty. Numbers set by the mission always move to the new phone.

## 4. Dependencies

{% include dependencies_list.md component="phone" %}
