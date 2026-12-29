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
In cold weather, the breath of nearby units is visible as a small cloud. It starts to appear below 7°C, or up to 10°C in humid air, and becomes denser the colder it gets. Units breathe faster when they are exerted, and calm units breathe through their nose. When a player has breathing sounds because of exhaustion or injuries, their own breath appears when they exhale in these sounds. While speaking (ACRE, TFAR or in-game voice chat), a thin haze lingers in front of the mouth. Players can change how dense their own breath is in first person, and hide it while aiming.

The effect and its distance can be changed in the settings. As it can reveal positions, servers can force these settings for all players.
