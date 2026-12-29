---
layout: wiki
title: Rewater Framework
description: Explains how to set-up water sources and water tanks with the ACE3 rewater system.
group: framework
parent: wiki
mod: ace
version:
  major: 3
  minor: 22
  patch: 0
---

Every water source has a capacity and can be filled, unless its water is infinite. The water level is shared with [Field Rations]({{ site.baseurl }}/wiki/framework/field-rations-framework.html).

## 1. Config Values

{% raw %}
```cpp
class CfgVehicles {
    class MyWaterTruck {
        ace_rewater_waterCargo = 10000; // Water capacity (in liters, -1 - disabled, -10 - infinite)
        ace_rewater_hooks[] = {{0.38, -3.17, -0.7}, {-0.41, -3.17, -0.7}}; // Hose attach positions
    };
};
```
{% endraw %}

Both entries are optional:
- `ace_rewater_waterCargo` falls back to `acex_field_rations_waterSupply`. All water sources of Field Rations can therefore be used without any changes.
- `ace_rewater_hooks` falls back to `ace_refuel_hooks` and then to `acex_field_rations_offset`. The hose is drawn about 0.33 m above a hook, so hooks have to be placed that far below the visible connection.

Vehicles with `ace_rewater_hooks` or `ace_refuel_hooks` have their own `Rewater` interaction point at the closest hose attach position. All other water sources use the main interaction point. If Field Rations is enabled, its `Water` interaction is used instead, which is placed with `acex_field_rations_offset`.

## 2. Functions

### 2.1 Make an object into a water source
Meant to be called on server only.

`ace_rewater_fnc_makeSource`

|    | Arguments | Type(s) | Optional (default value) |
|----| --------- | ------- | ------------------------ |
| 0  | Water source | Object | Required |
| 1  | Water capacity (in liters, -1 - disabled, -10 - infinite) | Number | Optional (default: `0`) |
| 2  | Hooks positions | Array | Optional (default: hooks from config or `[[0, 0, 0]]`) |
| 3  | Water amount (in liters) | Number | Optional (default: same as argument 1) |
| **R** | None | None | Return value |

The capacity can't be lower than the capacity from config. Disabling a water source also disables it for Field Rations.

#### 2.1.1 Example

`[waterTank, 2400, nil, 0] call ace_rewater_fnc_makeSource;`

|    | Arguments | Explanation |
|----| --------- | ----------- |
| 0  | `waterTank` | Water tank object |
| 1  | `2400` | Water capacity (in liters) |
| 2  | `nil` | Hooks positions from config |
| 3  | `0` | Tank is empty |

<div class="panel callout">
    <h5>Note:</h5>
    <p>Water tanks that are part of the terrain have infinite water by default. Use this function to make them fillable.</p>
</div>

### 2.2 Getting the water level

`ace_rewater_fnc_getWater`

|    | Arguments | Type(s) | Optional (default value) |
|----| --------- | ------- | ------------------------ |
| 0  | Water source | Object | Required |
| **R** | Water amount left (in liters, -1 - disabled, -10 - infinite) | Number | Return value |

#### 2.2.1 Example

`[waterTank] call ace_rewater_fnc_getWater;`

### 2.3 Setting the water level

`ace_rewater_fnc_setWater`

|    | Arguments | Type(s) | Optional (default value) |
|----| --------- | ------- | ------------------------ |
| 0  | Water source | Object | Required |
| 1  | Amount (in liters) | Number | Required |
| **R** | None | None | Return value |

#### 2.3.1 Example

`[waterTank, 428] call ace_rewater_fnc_setWater;`

### 2.4 Getting the water capacity

`ace_rewater_fnc_getCapacity`

|    | Arguments | Type(s) | Optional (default value) |
|----| --------- | ------- | ------------------------ |
| 0  | Water source | Object | Required |
| **R** | Water capacity (in liters, -1 - disabled, -10 - infinite) | Number | Return value |

#### 2.4.1 Example

`[waterTank] call ace_rewater_fnc_getCapacity;`

## 3. Variables

The length of the hose can be changed for a single water source:

```sqf
waterTruck setVariable ["ace_rewater_hoseLength", 30, true];
```

## 4. Events

| Event Name | Passed Parameter(s) | Locality | Description |
| ---------- | ------------------- | -------- | ----------- |
| `ace_rewater_sourceInitialized` | [_source] | Global | Object was made into a water source by script. Not raised for objects that already are a water source from config |
| `ace_rewater_started` | [_source, _target, _nozzle, _unit] | Global | Pumping has started |
| `ace_rewater_tick` | [_source, _target, _amount, _nozzle] | Server | Amount of water transferred in a tick |
| `ace_rewater_stopped` | [_source, _target, _nozzle, _reason, _amount] | Global | Pumping has stopped |

- `_reason` is `"full"`, `"empty"`, `"manual"` or `"disconnected"`.
- `_amount` is the amount of water (in liters) pumped since the hose was connected.

## 5. Mission objective example

Place a water tank with config support (e.g. `Land_WaterTank_01_F`) and set its `Water Supply` attribute in Eden Editor to `0`, so that the tank is empty.

The condition of a trigger or a task can then be:

```sqf
([waterTank] call ace_rewater_fnc_getWater) >= 2000
```

Alternatively with an event, for example in `initServer.sqf`:

```sqf
["ace_rewater_stopped", {
    params ["", "_target", "", "_reason"];

    if (_target == waterTank && {_reason == "full"}) then {
        ["TaskWater", "SUCCEEDED"] call BIS_fnc_taskSetState;
    };
}] call CBA_fnc_addEventHandler;
```
