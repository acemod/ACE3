---
layout: wiki
title: Rewater
component: rewater
description: Adds the option to pump water from water trucks into water tanks.
group: feature
category: interaction
parent: wiki
mod: ace
version:
  major: 3
  minor: 22
  patch: 0
---

## 1. Overview
Water can be pumped from a water source (e.g. a water truck or a well) into a water tank with a hose. It works the same way as [Refuel]({{ site.baseurl }}/wiki/feature/refuel.html).

The water level is shared with [Field Rations]({{ site.baseurl }}/wiki/feature/field-rations.html): water that was delivered can be used to drink and to refill bottles. Field Rations doesn't have to be enabled to deliver water. If it is enabled, the actions are part of its `Water` interaction, otherwise there is a separate `Rewater` interaction.

## 2. Usage

### 2.1 Filling a water tank
- Park the water truck close to the water tank.
- Interact with the water truck <kbd>⊞&nbsp;Win</kbd> (ACE3 default key bind `Interact Key`).
- Select `Rewater` (or `Water`) and `Take water hose`. Your character will holster their weapon and receive the nozzle.
- Walk to the water tank and follow the instructions on the screen to connect the hose.
- Pumping starts automatically and stops when the tank is full or the source is empty.

### 2.2 Returning the hose
- Interact with the nozzle <kbd>⊞&nbsp;Win</kbd>.
- Select `Stop pumping` if water is still being pumped.
- Select `Disconnect water hose`.
- Walk to the water truck and follow the instructions on the screen to return the hose.

The engine of the water truck can't be turned on while the hose is out.

### 2.3 Checking the water level
- Interact with a water source or water tank <kbd>⊞&nbsp;Win</kbd>.
- Select `Rewater` and `Check water level`, or `Water` and `Check Remaining Water`.

### 2.4 Refilling the water truck
- Take the hose from a source with infinite water, e.g. a well, and connect it to the water truck.

## 3. Dependencies

{% include dependencies_list.md component="rewater" %}
