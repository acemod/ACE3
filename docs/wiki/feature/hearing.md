---
layout: wiki
title: Hearing
component: hearing
description: Combat deafness and ringing.
group: feature
category: realism
parent: wiki
mod: ace
version:
  major: 3
  minor: 0
  patch: 0
---

## 1. Overview

### 1.1 Hearing damage simulation
Introduces hearing damage caused by nearby explosions and large-caliber weapons.
Combat deafness can be enabled and disabled mid-mission. When it gets enabled, units receive earplugs according to `Add earplugs to units`.

### 1.2 Earplugs
Adds earplugs to mitigate that effect. Soldiers with high caliber weapons or missile launchers will be automatically equipped with those, but remember to put them in.
Their drawback is that they reduce the general hearing volume.

- `Allow Earplugs without Combat Deafness` makes earplugs usable to lower the game volume when combat deafness is disabled. They are not handed out automatically in that case.
- `Hearing Protection ACRE2/TFAR Attenuation` controls how much earplugs, headgear, goggles and electronic hearing protection lower the volume of ACRE2 and TFAR (radio and direct speech). At 100% they are lowered like the game volume, at 0% not at all. Deafness and unconsciousness are not affected by this setting.

### 1.3 Electronic hearing protection
Some types of helmets/hats with PELTOR-like earmuffs or 2-ear headsets can mitigate hearing damage by dropping the volume only when loud noises occur, without attenuating general hearing volume.
The `Electronic Hearing Protection` item provides the same effect, with usage similar to earplugs.

### 1.4 Crew hearing protection
Armored vehicle crew and pilot helmets provide the best hearing protection while also dropping general volume, which can be desirable in loud vehicles as most communication happens via intercom or radios.

## 2. Usage

### 2.1 Equipping Earplugs
- For this you need the `Earplugs` item.
- Press the self interaction key <kbd>Ctrl</kbd> + <kbd>⊞&nbsp;Win</kbd> (ACE3 default key bind `Self Interaction Key`).
- Select `Equipment`.
- Select `Earplugs in`.
- Same method to remove them but the option is `Earplugs out`.
- Note: you're able to re-use earplugs.

### 2.2 Equipping Electronic Hearing Protection
- For this you need the `Electronic Hearing Protection` item.
- Press the self interaction key <kbd>Ctrl</kbd> + <kbd>⊞&nbsp;Win</kbd> (ACE3 default key bind `Self Interaction Key`).
- Select `Equipment`.
- Select `Put on Electronic Hearing Protection`.
- Same method to remove it but the option is `Take off Electronic Hearing Protection`.
- Note: you're able to re-use Electronic Hearing Protection.
