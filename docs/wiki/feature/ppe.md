---
layout: wiki
title: Personal Protective Equipment
component: ppe
description: Framework for protection of eyes, airways, head and body.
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

Assigns protection levels to masks, goggles, helmets, vests and uniforms. This component has no effect on gameplay by itself, it only provides information for other components and mods.

Protection is split into four zones: eyes, airways, head and body.

| Level | Meaning | Examples |
| ----- | ------- | -------- |
| 0 | No protection or unknown | Sunglasses, regular uniforms |
| 1 | Covered | Bandana, balaclava |
| 2 | Keeps out dust and smoke | Combat goggles, dust mask |
| 3 | Gas-tight | Full face respirator, CBRN suit |

The best worn item counts for each zone. A unit is completely isolated if all zones are at level 3.

## 2. Usage

### 2.1 Checking the protection of an item

- Open the ACE Arsenal.
- Select a uniform, vest, headgear, facewear or NVG.
- The `Protection level` stat lists all protected zones and their levels.

### 2.2 Adding items without config support

Mission makers can assign levels to any item with the `Custom items` setting, see the [framework documentation](https://ace3.acemod.org/wiki/framework/ppe-framework).
