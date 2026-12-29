#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds the contact of a module to the phones of its recipients, also to those of players who join later.
 * Must be called on the server.
 *
 * Arguments:
 * 0: Module <OBJECT>
 * 1: Recipients, see RECIPIENTS_ macros <NUMBER>
 * 2: Name <STRING>
 * 3: Number of the contact <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [LOGIC, 1, "HQ", "5550100"] call ace_phone_fnc_addModuleContact
 *
 * Public: No
 */

// Modules can be executed before the settings and the phones of AI units are available
[{
    [{
        params ["_logic", "_recipients", "_name", "_number"];

        [_recipients, _logic, {
            params ["_phone", "_args"];

            [_phone, _args select 0, _args select 1] call FUNC(addContact);
        }, [_name, _number], true] call FUNC(forEachPhone);
    }, _this] call CBA_fnc_waitAndExecute;
}, _this] call EFUNC(common,runAfterSettingsInit);
