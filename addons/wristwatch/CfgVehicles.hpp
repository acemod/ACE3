class CfgVehicles {
    class Man;
    class CAManBase: Man {
        class ACE_SelfActions {
            class ACE_Equipment {
                class GVAR(open) {
                    displayName = CSTRING(Open);
                    condition = QUOTE(call FUNC(canShow));
                    statement = QUOTE(call FUNC(openDialog));
                    exceptions[] = {"isNotInside", "isNotSitting", "isNotSwimming"};
                    icon = QPATHTOF(ui\icon_ca.paa);

                    class GVAR(toggleOverlay) {
                        displayName = CSTRING(ToggleOverlay);
                        condition = QUOTE(call FUNC(canShow));
                        statement = QUOTE(call FUNC(toggleOverlay));
                        exceptions[] = {"isNotInside", "isNotSitting", "isNotSwimming"};
                        icon = QPATHTOF(ui\icon_ca.paa);
                    };
                };
            };
        };
    };

    class Item_Base_F;
    class ACE_Item_Wristwatch: Item_Base_F {
        author = ECSTRING(common,ACETeam);
        scope = 2;
        scopeCurator = 2;
        displayName = CSTRING(DisplayName);
        vehicleClass = "Items";
        model = "\A3\Weapons_f\DummyWeapon.p3d"; // Lies on its back, like a dropped one
        class TransportItems {
            MACRO_ADDITEM(ACE_Wristwatch,1);
        };
    };

    class Box_NATO_Support_F;
    class ACE_Box_Misc: Box_NATO_Support_F {
        class TransportItems {
            MACRO_ADDITEM(ACE_Wristwatch,6);
        };
    };
};
