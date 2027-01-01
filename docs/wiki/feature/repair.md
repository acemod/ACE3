---
layout: wiki
title: Repair
component: repair
description: Adds custom repair system.
group: feature
category: interaction
parent: wiki
mod: ace
version:
  major: 3
  minor: 3
  patch: 0
---

<div class="panel callout">
    <h5>For information on configuration see [Repair Framework]({{ site.baseurl }}/wiki/framework/repair-framework.html)</h5>
</div>

## 1. Overview

Adds a more realistic repair system.
- Replacing damaged wheels and tracks requires replacement items (using [Cargo System]({{ site.baseurl }}/wiki/framework/cargo-framework.html).
- By default vehicles will start with spare parts (1 wheel or 1 track).
- Can repair specific hitpoints on vehicles.
- Can designate buildings and/or vehicles as repair zones allowing the ability to do a full repair.

## 2. Repairing

- Vehicle's engine should be off
- A `ToolKit` item may be required based on settings (default: not required for wheels, required for tracks or hitpoint repair)

### 2.1 Replacing Wheels or Tracks

- Unload a spare wheel or track (using cargo interaction)
- Drag the spare next to the wheel/track that needs replacing
- Remove the damaged wheel (not needed for track repair)
- Install new wheel or track

### 2.2 Repairing hitpoints

- Amount repaired is based on settings and training level
- Using the interaction system select the hitpoint to repair

### 2.3 Patching Wheels

- Ensure the settings allow you to patch the wheel with your current engineer level and equipment
- Interact with the damaged wheel, either on a vehicle or on the ground

### 2.4 Full Repair

- Repairs the whole vehicle, including parts that can't be repaired on their own (e.g. glass)
- By default, only advanced engineers can do this and only in a repair facility
- Every repair step has its own progress bar, with the condition of the part and a counter for the steps, e.g. "Repairing Engine (40%)... (3/8)"
- Every step repairs a part by the damage per step from the settings. Everyone stays at their part until it is repaired, then the most damaged part comes next. A hull with at least 70% damage comes first, because vehicles explode if their hull is too damaged. Glass, ERA and slat armor come last
- Damage below 5% gets no step of its own, it is repaired with the last step
- All glass, all ERA and all slat armor are repaired as one part each. Their condition is the one of their most damaged piece
- Multiple people can work on the same vehicle. Everyone gets a part of their own while there are enough, then they help at the part with the most damage left
- Finished steps stay repaired if the repair is interrupted. If toolkits are consumed, the toolkit is used up as soon as the first step is finished
- How much damage every step repairs and how long a step takes is based on settings
