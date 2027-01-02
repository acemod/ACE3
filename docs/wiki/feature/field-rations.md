---
layout: wiki
title: Field Rations
component: field_rations
description: Adds a thirst and hunger system, along with food to replenish those.
group: feature
category: realism
parent: wiki
mod: acex
version:
  major: 3
  minor: 4
  patch: 0
---

## 1. Overview
Simulates hunger and thirst which need to be replenished. This system is affected by other modules, such as weather and medical, and can in turn affect fatigue.

## 2. Usage

### 2.1 Satiate hunger/Quench thirst via self-interaction
- Pick up a drink.
- Use Self Interact <kbd>Ctrl</kbd>+<kbd>⊞&nbsp;Win</kbd> (ACE3 default).
- Select the `Survival` option.
- Choose an item to consume.

### 2.2 Satiate hunger/Quench thirst via context menu
- Open your inventory and find the item you want to consume.
- Double click the item.
- Click `Eat/Drink`.

### 2.3 Temperature effects
With ACE Weather enabled, the air temperature affects how quickly thirst and hunger increase. The temperature at sea level is used, regardless of the altitude of the unit. Both effects can be toggled in the settings.
- Heat: Thirst increases faster above 25°C, up to a limit at 50°C.
- Cold: Hunger increases faster below 10°C, up to a limit at -20°C.

These temperatures can be shifted per unit, see the [weather framework]({{ site.baseurl }}/wiki/framework/weather-framework.html).
