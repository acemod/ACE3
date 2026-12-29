#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Plays the tone a player hears while calling somebody.
 * Others can hear it as well if they are close enough, depending on the volume of the mobile phone (ace_phone).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Sound ID of the player's own tone <NUMBER>
 *
 * Example:
 * call ace_explosives_fnc_playDialTone
 *
 * Public: No
 */

// Only the caller hears it on the lowest volume, silent and vibrating phones are below that. The cellphone of ACE Explosives has no settings
private _volume = (missionNamespace getVariable [QEGVAR(phone,alertSettings), ["", 3]]) select 1;

if (_volume > 1) then {
    private _range = (_volume - 1) * DIAL_TONE_RANGE;
    private _vehicle = objectParent ACE_player;

    // In vehicles only the crew can hear it
    private _listeners = [crew _vehicle, ACE_player nearEntities ["CAManBase", _range]] select (isNull _vehicle);
    _listeners = (_listeners - [ACE_player]) select {_x call EFUNC(common,isPlayer)};

    if (_listeners isNotEqualTo []) then {
        [QGVAR(dialTone), [ACE_player, _volume, _range], _listeners] call CBA_fnc_targetEvent;
    };
};

GVAR(lastDialTone) = CBA_missionTime;

playSoundUI [QPATHTOF(Data\Audio\DialTone.wss), DIAL_TONE_VOLUME] // return
