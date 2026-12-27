#define XEH_INHERITED class EventHandlers {class CBA_Extended_EventHandlers: CBA_Extended_EventHandlers {};}

#define HOSE_TEXTURE "#(argb,8,8,3)color(0.03,0.15,0.5,1.0,co)"

// Interaction point slightly above the water tap, which is used by field_rations
#define MAIN_ACTIONS(POS) \
    class ACE_Actions { \
        class ACE_MainActions { \
            displayName = ECSTRING(interaction,MainAction); \
            position = POS; \
            distance = 4; \
            condition = "true"; \
        }; \
    }

class CBA_Extended_EventHandlers;

class CfgNonAIVehicles {
    class EGVAR(refuel,fuelHoseSegment);
    class GVAR(hoseSegment): EGVAR(refuel,fuelHoseSegment) {
        displayName = "Water Hose";
        hiddenSelections[] = {"rope"};
        hiddenSelectionsTextures[] = {HOSE_TEXTURE};
    };
};

class CfgVehicles {
    class ThingX;
    class GVAR(nozzle): ThingX {
        XEH_INHERITED;

        displayName = CSTRING(Nozzle);
        scope = 1;
        scopeCurator = 1;
        model = QPATHTOF(data\nozzle.p3d);
        destrType = "DestructNo";

        class ACE_Actions {
            class ACE_MainActions {
                displayName = CSTRING(DisplayName);
                distance = WATER_ACTION_DISTANCE;
                position = "[0, -0.025, 0.125]";
                condition = "true";
                statement = "";
                exceptions[] = {INTERACT_EXCEPTIONS};
                showDisabled = 0;
                icon = QPATHTOEF(field_rations,ui\icon_water_tap.paa);
                class GVAR(pickUpNozzle) {
                    displayName = CSTRING(takeNozzle);
                    condition = QUOTE([ARR_2(_player,_target)] call FUNC(canTakeNozzle));
                    statement = QUOTE([ARR_2(_player,_target)] call FUNC(takeNozzle));
                    exceptions[] = {INTERACT_EXCEPTIONS_NOZZLE};
                    icon = QPATHTOEF(field_rations,ui\icon_water_tap.paa);
                };
                class GVAR(turnOn) {
                    displayName = CSTRING(turnOn);
                    condition = QUOTE([ARR_2(_player,_target)] call FUNC(canTurnOn));
                    statement = QUOTE([ARR_2(_player,_target)] call FUNC(turnOn));
                    exceptions[] = {INTERACT_EXCEPTIONS};
                    icon = QPATHTOEF(field_rations,ui\icon_water_tap.paa);
                };
                class GVAR(turnOff) {
                    displayName = CSTRING(turnOff);
                    condition = QUOTE([ARR_2(_player,_target)] call FUNC(canTurnOff));
                    statement = QUOTE([ARR_2(_player,_target)] call FUNC(turnOff));
                    exceptions[] = {INTERACT_EXCEPTIONS};
                    icon = QPATHTOEF(field_rations,ui\icon_water_tap.paa);
                };
                class GVAR(disconnect) {
                    displayName = CSTRING(disconnect);
                    condition = QUOTE([ARR_2(_player,_target)] call FUNC(canDisconnect));
                    statement = QUOTE([ARR_3(_player,_target,false)] call FUNC(disconnect); [ARR_2(_player,_target)] call FUNC(takeNozzle));
                    exceptions[] = {INTERACT_EXCEPTIONS_NOZZLE};
                    icon = QPATHTOEF(field_rations,ui\icon_water_tap.paa);
                };
            };
        };
    };

    class EGVAR(refuel,fuelHose);
    class GVAR(hose): EGVAR(refuel,fuelHose) {
        hiddenSelectionsTextures[] = {HOSE_TEXTURE};
        segmentType = QGVAR(hoseSegment);
    };

    // Helper object for non-AllVehicles objects
    // Inherits from the refuel helper, so that it is ignored by the same components (e.g. markinglaser, repair)
    class EGVAR(refuel,helper);
    class GVAR(helper): EGVAR(refuel,helper) {
        displayName = "Rewater Helper";
    };

    class Items_base_F;
    class Land_WaterTank_F: Items_base_F {
        MAIN_ACTIONS("[1.15, 0, 0.87]");
        GVAR(hooks)[] = {{1.25, 0, 0.32}}; // In front of the pipe, otherwise the hose goes through the tank
    };
    class Land_WaterCooler_01_new_F: Items_base_F {
        GVAR(waterCargo) = WATER_DISABLED;
    };

    class Infrastructure_base_F;
    class Land_WaterTank_01_F: Infrastructure_base_F {
        MAIN_ACTIONS("[0, -1.42, -0.43]");
    };
    class Land_WaterTank_02_F: Infrastructure_base_F {
        MAIN_ACTIONS("[-0.09, -1.45, 0.88]");
    };
    class Land_WaterTank_03_F: Infrastructure_base_F {
        MAIN_ACTIONS("[0, 0, 0.79]");
    };
    class Land_WaterTank_04_F: Infrastructure_base_F {
        MAIN_ACTIONS("[-0.155, -0.72, 0.72]");
    };

    class Stall_base_F;
    class Land_StallWater_F: Stall_base_F {
        MAIN_ACTIONS("[0, -0.33, 0.75]");
    };

    class StorageBladder_base_F;
    class Land_StorageBladder_02_F: StorageBladder_base_F {
        MAIN_ACTIONS("[-2.02, 1.47, 0.33]");
    };

    class NonStrategic;
    class Land_Water_source_F: NonStrategic {
        MAIN_ACTIONS("[0, -0.12, 0.1]");
    };

    class House_Small_F;
    class Land_ConcreteWell_02_F: House_Small_F {
        MAIN_ACTIONS("[0, 0, 0.1]");
    };

    class Land_WaterPump_01_F;
    class WaterPump_01_forest_F: Land_WaterPump_01_F {
        MAIN_ACTIONS("[0, -1.8, 0.41]");
    };
    class WaterPump_01_sand_F: Land_WaterPump_01_F {
        MAIN_ACTIONS("[0, -1.8, 0.41]");
    };

    class Truck_02_water_base_F;
    class C_IDAP_Truck_02_water_F: Truck_02_water_base_F {
        GVAR(hooks)[] = {{0.47, -3.6, -1.32}, {-0.52, -3.6, -1.32}}; // Pipes below the tank, see WATER_HOSE_OFFSET
    };
};
