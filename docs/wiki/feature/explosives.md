---
layout: wiki
title: Explosives
component: explosives
description: Adds numerous improvements to using and handling explosives.
group: feature
category: interaction
parent: wiki
mod: ace
version:
  major: 3
  minor: 0
  patch: 0
---

## 1. Overview

### 1.1 Advanced explosives placement
Enables more precise placement of explosives.

### 1.2 Numerous trigger types
Offers different trigger types, like clackers and dead man switches.

### 1.3 Attach explosives to vehicles
Enables attaching explosives to vehicles.

### 1.4 Explosive with Scripted Damage
APERS/VS-50 `(Toe-Popper)` variant will only do damage to a unit's legs (if ace medical is enabled).

## 2. Usage

### 2.1 Placing explosives
- Use self interaction <kbd>Ctrl</kbd>+<kbd>⊞&nbsp;Win</kbd> (ACE3 default key bind `Self Interaction Key`).
- Select `Explosives`.
- Choose your explosive type and follow the instructions on the screen.

### 2.2 Arming and detonating explosives
- Interact with the explosive <kbd>⊞&nbsp;Win</kbd> (ACE3 default key bind `Interact Key`).
- Choose the arming method.
- For clackers use Self Interaction `Explosives` &rarr; `Detonate` and choose the corresponding Firing Device.
- Alternatively, use <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>C</kbd> (ACE3 default key bind `Detonate All on Active Clacker`) to detonate all explosives tied to the `Active Detonator`, which can be changed via the `Set Active Detonator` interaction on the desired Clacker / Dead Man Switch.

### 2.3 Using the timer
- Choose `Timer` as the arming method.
- Set the time until detonation with the slider or the scroll wheel (hold <kbd>Ctrl</kbd> for bigger steps).
- Use `Set Time of Day` to choose the time of day at which the explosive detonates instead, e.g. 10:30. This needs a watch in the watch slot, or a DAGR, MicroDAGR or Kestrel 4500. The available times depend on the minimum and maximum time in the settings.
- With one of these items, the dialog also shows the current in-game time and when the explosive is going to detonate.
- A timer set to a time of day follows the in-game clock, also if time is accelerated, skipped or set to another day. The countdown always shows the real time left and corrects itself.
- Supported explosives show the time left on a small screen, on their firing device if they have one. From 100 minutes on it shows hours and minutes instead of minutes and seconds. The setting `Show Countdown on Explosives` turns the screens off.

### 2.4 Defusing explosives
- A `Defusal Kit` is required.
- Interact with the explosive <kbd>⊞&nbsp;Win</kbd>.
- Select `Disarm`.
- You are safe to pick it up after the action has completed.

**Tip:** To increase the success rate when defusing, make sure you crawl up to the IED.
