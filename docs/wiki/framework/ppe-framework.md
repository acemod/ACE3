---
layout: wiki
title: PPE Framework
description: Explains how to set up and query personal protective equipment.
group: framework
order: 5
parent: wiki
mod: ace
version:
  major: 3
  minor: 22
  patch: 0
---

## 1. Config Values

Levels are set directly on the item and are inherited by its variants. Supported are facewear (`CfgGlasses`) as well as headgear, NVGs, uniforms and vests (`CfgWeapons`).

```cpp
class CfgGlasses {
    class None;
    class MyGasMask: None {
        ace_ppe_eyes = 3;
        ace_ppe_airways = 3;
    };
};

class CfgWeapons {
    class Uniform_Base;
    class MySuit: Uniform_Base {
        ace_ppe_head = 3; // Suit has a hood
        ace_ppe_body = 3;
    };
};
```

| Level | Meaning |
| ----- | ------- |
| 0 | No protection or unknown (default) |
| 1 | Covered |
| 2 | Keeps out dust and smoke |
| 3 | Gas-tight |

Items with `ACE_Protection = 1` (see [Goggles Framework](https://ace3.acemod.org/wiki/framework/goggles-framework)) count as level 2 for the eyes, unless they define `ace_ppe_eyes`.

Levels assume that the item works as intended. Masks without a filter or hose are not detected, use limits for that (see 3.4).

## 2. Custom Items Setting

Items without config support can be added with the CBA setting `ace_ppe_customItems`. Each entry consists of the class name and the levels for eyes, airways, head and body. `-1` keeps the config value.

```sqf
[["My_Mask", 3, 3, -1, -1], ["My_Suit", -1, -1, 3, 3]]
```

Entries only apply to the exact class, not to its variants.

## 3. Functions

Zones are `"eyes"`, `"airways"`, `"head"` and `"body"`.

### 3.1 Getting the protection of a unit

`ace_ppe_fnc_getProtection`

| | Arguments | Type | Optional (default value) |
|---| --------- | ---- | ------------------------ |
| 0 | Unit | Object | Required |
| 1 | Zone | String | Required |
| **R** | Protection level | Number | Return value |

```sqf
[player, "airways"] call ace_ppe_fnc_getProtection;
```

### 3.2 Getting the exposed zones of a unit

`ace_ppe_fnc_getExposedZones`

| | Arguments | Type | Optional (default value) |
|---| --------- | ---- | ------------------------ |
| 0 | Unit | Object | Required |
| 1 | Required protection level | Number | Optional (default: `3`) |
| **R** | Zones below the required level | Array of strings | Return value |

```sqf
// Completely isolated from gas
([player, 3] call ace_ppe_fnc_getExposedZones) isEqualTo [];
```

### 3.3 Getting the protection of an item

`ace_ppe_fnc_getItemProtection`

| | Arguments | Type | Optional (default value) |
|---| --------- | ---- | ------------------------ |
| 0 | Item class name | String | Required |
| 1 | Zone | String | Required |
| **R** | Protection level | Number | Return value |

```sqf
["G_Combat", "eyes"] call ace_ppe_fnc_getItemProtection;
```

### 3.4 Limiting the protection of a unit

`ace_ppe_fnc_setLimit`

| | Arguments | Type | Optional (default value) |
|---| --------- | ---- | ------------------------ |
| 0 | Unit | Object | Required |
| 1 | Zone | String | Required |
| 2 | Unique ID of the limit | String | Required |
| 3 | Highest possible protection level, `3` removes the limit | Number | Optional (default: `3`) |
| **R** | None | None | Return value |

Limits can only lower the protection. If multiple limits are set for a zone, the lowest one counts. The function can be called on any machine and has a global effect. Limits are not bound to an item and are only removed automatically on respawn.

```sqf
// Filter is depleted
[player, "airways", "my_mod_filter", 0] call ace_ppe_fnc_setLimit;

// Filter was replaced
[player, "airways", "my_mod_filter"] call ace_ppe_fnc_setLimit;
```

## 4. Events

| Event Key | Parameters | Locality | Type | Description |
|---------- |------------|----------|------|-------------|
|`ace_ppe_protectionChanged` | [_unit, _protection (HASHMAP)] | Local | Listen | Protection of the player or the player unit changed. Zones are the keys, levels the values |

There is no event for AI or other players, use the functions above instead.

```sqf
["ace_ppe_protectionChanged", {
    params ["_unit", "_protection"];

    systemChat format ["Airways: %1", _protection get "airways"];
}] call CBA_fnc_addEventHandler;
```
