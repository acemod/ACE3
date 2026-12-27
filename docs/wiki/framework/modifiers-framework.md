---
layout: wiki
title: Modifiers Framework
description: Explains how to change fatigue, SpO2, weapon sway and temperature from other mods and missions.
group: framework
order: 5
parent: wiki
mod: ace
version:
  major: 3
  minor: 22
  patch: 0
---

## 1. Overview

Some values in ACE3 can be changed by any number of mods and missions at the same time. This uses CBA Modifiers and requires a CBA version that includes `CBA_fnc_addModifier`. With older versions of CBA the entries below have no effect.

The functions `ace_advanced_fatigue_fnc_addDutyFactor`, `ace_medical_vitals_fnc_addSpO2DutyFactor`, `ace_common_fnc_addSwayFactor` and `ace_weather_fnc_setTemperatureShift` still work. Their factors are combined with the sources of the same target, so don't add the same factor twice. They have to be removed with the matching ACE3 function, not with `CBA_fnc_removeModifier`.

| Target | Combined by | Meaning |
| ------ | ----------- | ------- |
| `ace_advanced_fatigue` | Product | Factor for physical effort. `1` is no effect, `2` is twice as exhausting |
| `ace_medical_vitals_spo2` | Product | Effectiveness of breathing. `1` is no effect, `0` is completely blocked breathing |
| `ace_common_swayBaseline` | Highest value | Baseline of the weapon sway |
| `ace_common_swayMultiplier` | Product | Factor for the weapon sway |
| `ace_weather_temperature` | Sum | Temperature shift in °C |

The component that uses the target has to be enabled.

### 1.1 Where and When Sources Are Used

Sources are not synchronized. A source only has an effect if it exists on the machine in the "Used on" column.

- Sources in config are loaded on every machine that runs the mod or mission, nothing else is needed.
- Sources added by script only exist on the machine where the script ran. For example, a temperature source that is added on a client has no effect.

| Target | Used on | Event script for sources added by a mission |
| ------ | ------- | ------- |
| `ace_advanced_fatigue`, `ace_common_swayBaseline`, `ace_common_swayMultiplier` | Client of the player | `initPlayerLocal.sqf` |
| `ace_medical_vitals_spo2` | Machine where the unit is local, including AI | `init.sqf` (runs on every machine) |
| `ace_weather_temperature` | Server | `initServer.sqf` |

Code is run each time ACE3 calculates the value, so keep it short. That is every 0.5 seconds for sway, about every second for fatigue (only while the player moves on foot) and for the SpO2 of each unit, and with every weather update for the temperature.

## 2. Adding Sources in Config

Works in `config.cpp` of mods and `description.ext` of missions. No dependency on ACE3 is needed, sources for targets that don't exist are ignored.

`code` is a number, the name of a function or code. For functions and code, the unit is passed as `_this` (`objNull` for the temperature) and a number has to be returned. Functions have to exist before the target is used for the first time, so define them in `CfgFunctions` or preInit.

```cpp
class CBA_Modifiers {
    class ace_advanced_fatigue {
        class Sources {
            class my_mod_heavy {
                code = "[1, 1.3] select (_this getVariable ['my_mod_heavy', false])";
            };
        };
    };
    class ace_weather_temperature {
        class Sources {
            class my_mission {
                code = -5;
            };
        };
    };
};
```

## 3. Adding Sources by Script

Has to run on the machine where the target is used, see section 1.1.

```sqf
// Number or code
["ace_medical_vitals_spo2", "my_mod_mask", {[1, 0.8] select (goggles _this == "My_Mask")}] call CBA_fnc_addModifier;

// Increase the temperature by 10 °C over 10 minutes, on the server
["ace_weather_temperature", "my_mission", 10, 600] call CBA_fnc_addModifier;

// Remove
["ace_medical_vitals_spo2", "my_mod_mask"] call CBA_fnc_removeModifier;
```
