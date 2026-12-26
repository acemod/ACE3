---
layout: wiki
title: Weather
component: weather
description: The Weather module overrides the mission/editor weather setting with a synchronized realistic weather simulation.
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

ACE3 Weather extends the existing weather by temperature, humidity and air pressure according to the geographic location, season and time of day. It also ensures that all players experience the same weather effects.

## 2. Usage

### 2.1 Wind info
- Wind info is toggled on/off using <kbd>SHIFT</kbd> + <kbd>K</kbd>.
- The arrow representing wind info is based on [Beaufort scale](http://en.wikipedia.org/wiki/Beaufort_scale#Modern_scale)

### 2.2 Visible breath
In cold weather, the breath of nearby units is visible as a small cloud. It starts to appear below 7°C, or up to 10°C in humid air, and becomes denser the colder it gets. Units breathe faster when they are exerted. With Advanced Fatigue, breath appears when exhausted players exhale in their breathing sounds, which is also visible to other players. Players also exhale thinner clouds more frequently while speaking (ACRE, TFAR or in-game voice chat).

The effect and its distance can be changed in the settings. As it can reveal positions, servers can force these settings for all players.
