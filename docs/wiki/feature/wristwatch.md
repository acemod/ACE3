---
layout: wiki
title: Wristwatch
component: wristwatch
description: Digital wristwatch with alarm, countdown timer and stopwatch.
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

Adds a digital wristwatch for the watch slot. It shows the time of day, the date and the air temperature, and has an alarm, a countdown timer and a stopwatch.

- The alarm follows the time of day of the mission. It rings every day until it is switched off.
- The timer and the stopwatch count seconds of mission time.
- Alarm and timer keep running while the watch is not shown. They only ring while the watch is worn.
- The watch beeps for 10 seconds. Depending on the setting `Watch Audible to Others`, players within 15 metres hear it too.
- Buttons beep when pressed, which players within 5 metres hear too, depending on the same setting. The light button stays silent while it only switches on the light. The mute button switches these beeps off, and alarm and timer then only give a single short beep.
- The display glows slightly once the sun is low. The light adds a brighter glow for a few seconds.

## 2. Usage

### 2.1 Looking at the watch

- For this you need to have a `Digital Wristwatch` in the watch slot.
- Press <kbd>O</kbd> (Arma 3 default key bind `Watch`) to show or hide the watch. This switches on the light and silences a ringing alarm.

### 2.2 Operating the watch

- Press <kbd>Ctrl</kbd> + <kbd>O</kbd>, or open the self interaction menu <kbd>Ctrl</kbd> + <kbd>⊞&nbsp;Win</kbd> and select `Equipment` and `Open Wristwatch`.
- Click the buttons on the sides of the watch.

Button | Function
------ | --------
`MODE` (bottom left) | Switches between time, date, alarm (`ALR`), timer (`TMR`) and stopwatch (`STP`).
`LIGHT` (top left) | Switches on the light.
`START · STOP` (bottom right) | Depends on the mode, see below.
`MUTE` (top right) | Switches the beeps of the buttons off and on, and shortens alarm and timer to a single beep. The display shows a crossed-out speaker while they are off.

While the watch rings, any button silences it. So does the key bind `Silence Wristwatch`, which has no key by default.

### 2.3 Inventory

Double click the watch in its slot of the inventory for these actions:

- `Open Wristwatch` opens the watch like <kbd>Ctrl</kbd> + <kbd>O</kbd>.
- `Switch Alarm On` and `Switch Alarm Off` switch the alarm without opening the watch. The watch beeps and a hint shows the time it is set to.
- `Start Timer` and `Stop Timer` start and pause the timer, with a beep and a hint with the remaining time.
- `Silence Wristwatch` is offered while the watch rings.

### 2.4 Time

- The top row shows the day of the week, the day of the month and the air temperature.
- `START · STOP` switches through 24 and 12 hours with degrees Celsius, then 24 and 12 hours with degrees Fahrenheit. The watch keeps the choice for later missions.

### 2.5 Date

- Shows the day of the week, the year, and month and day in the large digits.
- `START · STOP` switches between month-day and day-month. The watch keeps the choice for later missions.

### 2.6 Alarm

- `START · STOP` switches the alarm on and off. A bell is shown while it is on.
- `LIGHT` starts setting the alarm, the hours blink. Change them with `START · STOP` or the mouse wheel.
- `LIGHT` again selects the minutes, a third press ends setting. `MODE` ends setting too.

### 2.7 Timer

- `START · STOP` starts and pauses the timer. An hourglass is shown in every mode while it runs.
- `LIGHT` resets the paused timer and starts setting it. Hours, minutes and seconds are set like the alarm.
- When the timer is due, the watch rings and the timer is reset to its duration.

### 2.8 Stopwatch

- `START · STOP` starts and stops the stopwatch. A stopwatch is shown in every mode while it runs.
- `LIGHT` resets the stopped stopwatch.
