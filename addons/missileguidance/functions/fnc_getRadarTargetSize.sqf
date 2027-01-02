#include "..\script_component.hpp"
/*
 * Author: Snow(Dryden)
 * How large a target looks to radar next to the one the Doppler seeker's chaff and rotor return chances are tuned for:
 * its radarTargetSize over RADAR_SIZE_REFERENCE, kept between RADAR_SIZE_MIN and RADAR_SIZE_MAX. A class without a
 * radarTargetSize counts as 1. Cached per class.
 *
 * Arguments:
 * 0: Target <OBJECT>
 *
 * Return Value:
 * Size against the reference <NUMBER>
 *
 * Example:
 * cursorTarget call ace_missileguidance_fnc_getRadarTargetSize
 *
 * Public: No
 */

params ["_target"];

GVAR(radarTargetSizes) getOrDefaultCall [typeOf _target, {
    private _size = getNumber (configOf _target >> "radarTargetSize");
    if (_size <= 0) then { _size = 1 };
    ((_size / RADAR_SIZE_REFERENCE) max RADAR_SIZE_MIN) min RADAR_SIZE_MAX
}, true]
