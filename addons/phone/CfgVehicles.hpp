#define RECIPIENT_VALUES \
    class All { \
        name = CSTRING(Module_Recipients_All); \
        value = RECIPIENTS_ALL; \
    }; \
    class West { \
        name = "$STR_WEST"; \
        value = RECIPIENTS_WEST; \
    }; \
    class East { \
        name = "$STR_EAST"; \
        value = RECIPIENTS_EAST; \
    }; \
    class Independent { \
        name = "$STR_guerrila"; \
        value = RECIPIENTS_INDEPENDENT; \
    }; \
    class Civilian { \
        name = "$STR_Civilian"; \
        value = RECIPIENTS_CIVILIAN; \
    }; \
    class Synced { \
        name = CSTRING(Module_Recipients_Synced); \
        value = RECIPIENTS_SYNCED; \
    }

class CfgVehicles {
    class Man;
    class CAManBase: Man {
        class ACE_SelfActions {
            class ACE_Equipment {
                class GVAR(open) {
                    displayName = CSTRING(DisplayName);
                    condition = QUOTE(_player call FUNC(canOpen));
                    statement = QUOTE([ARR_1((_player call FUNC(getPhones)) select 0)] call FUNC(openPhone));
                    exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "notOnMap"};
                    insertChildren = QUOTE(_player call FUNC(addPhoneActions));
                    showDisabled = 0;
                    icon = QPATHTOEF(explosives,Data\UI\Cellphone_UI.paa);
                };
            };
        };
    };

    class Box_NATO_Support_F;
    class ACE_Box_Misc: Box_NATO_Support_F {
        class TransportItems {
            MACRO_ADDITEM(ACE_Phone,6);
        };
    };

    class Logic;
    class Module_F: Logic {
        class AttributesBase {
            class Checkbox;
            class Combo;
            class Edit;
            class ModuleDescription;
        };
        class ModuleDescription;
    };

    class GVAR(moduleBase): Module_F {
        author = ECSTRING(common,ACETeam);
        category = "ACE";
        icon = QPATHTOEF(explosives,Data\UI\Cellphone_UI.paa);
        scope = 1;
        scopeCurator = 1;
        isGlobal = 0; // Only on the server
        isTriggerActivated = 1;
        isDisposable = 0; // Triggers can be repeatable
        functionPriority = 1;
    };

    class GVAR(moduleNumber): GVAR(moduleBase) {
        scope = 2;
        displayName = CSTRING(ModuleNumber_DisplayName);
        function = QFUNC(moduleNumber);
        class Attributes: AttributesBase {
            class number: Edit {
                property = QGVAR(moduleNumber_number);
                displayName = CSTRING(Module_Number);
                tooltip = CSTRING(Module_Number_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class trigger: Combo {
                property = QGVAR(moduleNumber_trigger);
                displayName = CSTRING(ModuleNumber_Trigger);
                typeName = "NUMBER";
                defaultValue = QUOTE(TRIGGER_CALL);
                class Values {
                    class Call {
                        name = CSTRING(ModuleNumber_Trigger_Call);
                        value = TRIGGER_CALL;
                    };
                    class Message {
                        name = CSTRING(ModuleNumber_Trigger_Message);
                        value = TRIGGER_MESSAGE;
                    };
                    class Both {
                        name = CSTRING(ModuleNumber_Trigger_Both);
                        value = TRIGGER_BOTH;
                    };
                };
            };
            class keyword: Edit {
                property = QGVAR(moduleNumber_keyword);
                displayName = CSTRING(ModuleNumber_Keyword);
                tooltip = CSTRING(ModuleNumber_Keyword_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class code: Edit {
                property = QGVAR(moduleNumber_code);
                displayName = CSTRING(ModuleNumber_Code);
                tooltip = CSTRING(ModuleNumber_Code_Tooltip);
                control = "EditCodeMulti5";
                validate = "expression";
                typeName = "STRING";
                defaultValue = "''";
            };
            class condition: Edit {
                property = QGVAR(moduleNumber_condition);
                displayName = CSTRING(Module_Condition);
                tooltip = CSTRING(ModuleNumber_Condition_Tooltip);
                control = "EditCodeMulti3";
                validate = "condition";
                typeName = "STRING";
                defaultValue = "'true'";
            };
            class uses: Edit {
                property = QGVAR(moduleNumber_uses);
                displayName = CSTRING(ModuleNumber_Uses);
                tooltip = CSTRING(ModuleNumber_Uses_Tooltip);
                validate = "number";
                typeName = "NUMBER";
                defaultValue = USES_UNLIMITED;
            };
            class cooldown: Edit {
                property = QGVAR(moduleNumber_cooldown);
                displayName = CSTRING(ModuleNumber_Cooldown);
                tooltip = CSTRING(ModuleNumber_Cooldown_Tooltip);
                validate = "number";
                typeName = "NUMBER";
                defaultValue = "0";
            };
            class reply: Edit {
                property = QGVAR(moduleNumber_reply);
                displayName = CSTRING(ModuleNumber_Reply);
                tooltip = CSTRING(ModuleNumber_Reply_Tooltip);
                control = "EditMulti3";
                typeName = "STRING";
                defaultValue = "''";
            };
            class sound: Edit {
                property = QGVAR(moduleNumber_sound);
                displayName = CSTRING(ModuleNumber_Sound);
                tooltip = CSTRING(Module_Sound_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class text: Edit {
                property = QGVAR(moduleNumber_text);
                displayName = CSTRING(ModuleNumber_Text);
                tooltip = CSTRING(Module_Text_Tooltip);
                control = "EditMulti3";
                typeName = "STRING";
                defaultValue = "''";
            };
            class contactName: Edit {
                property = QGVAR(moduleNumber_contactName);
                displayName = CSTRING(Module_ContactName);
                tooltip = CSTRING(ModuleNumber_ContactName_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class contactRecipients: Combo {
                property = QGVAR(moduleNumber_contactRecipients);
                displayName = CSTRING(Module_ContactRecipients);
                typeName = "NUMBER";
                defaultValue = QUOTE(RECIPIENTS_ALL);
                class Values {
                    class Nobody {
                        name = CSTRING(Module_Recipients_Nobody);
                        value = RECIPIENTS_NOBODY;
                    };
                    RECIPIENT_VALUES;
                };
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = CSTRING(ModuleNumber_Description);
        };
    };

    class GVAR(moduleMessage): GVAR(moduleBase) {
        scope = 2;
        displayName = CSTRING(ModuleMessage_DisplayName);
        function = QFUNC(moduleMessage);
        class Attributes: AttributesBase {
            class recipients: Combo {
                property = QGVAR(moduleMessage_recipients);
                displayName = CSTRING(ModuleMessage_Recipients);
                typeName = "NUMBER";
                defaultValue = QUOTE(RECIPIENTS_SYNCED);
                class Values {
                    RECIPIENT_VALUES;
                    class Numbers {
                        name = CSTRING(Module_Recipients_Numbers);
                        value = RECIPIENTS_NUMBERS;
                    };
                };
            };
            class numbers: Edit {
                property = QGVAR(moduleMessage_numbers);
                displayName = CSTRING(ModuleMessage_Numbers);
                tooltip = CSTRING(ModuleMessage_Numbers_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class sender: Edit {
                property = QGVAR(moduleMessage_sender);
                displayName = CSTRING(ModuleMessage_Sender);
                tooltip = CSTRING(ModuleMessage_Sender_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class text: Edit {
                property = QGVAR(moduleMessage_text);
                displayName = CSTRING(ModuleMessage_Text);
                control = "EditMulti5";
                typeName = "STRING";
                defaultValue = "''";
            };
            class condition: Edit {
                property = QGVAR(moduleMessage_condition);
                displayName = CSTRING(Module_Condition);
                tooltip = CSTRING(ModuleMessage_Condition_Tooltip);
                control = "EditCodeMulti3";
                validate = "condition";
                typeName = "STRING";
                defaultValue = "'true'";
            };
            class delay: Edit {
                property = QGVAR(moduleMessage_delay);
                displayName = CSTRING(ModuleMessage_Delay);
                tooltip = CSTRING(ModuleMessage_Delay_Tooltip);
                validate = "number";
                typeName = "NUMBER";
                defaultValue = "0";
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = CSTRING(ModuleMessage_Description);
        };
    };

    class GVAR(moduleContact): GVAR(moduleBase) {
        scope = 2;
        displayName = CSTRING(ModuleContact_DisplayName);
        function = QFUNC(moduleContact);
        class Attributes: AttributesBase {
            class contactName: Edit {
                property = QGVAR(moduleContact_contactName);
                displayName = CSTRING(Module_ContactName);
                tooltip = CSTRING(ModuleContact_ContactName_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class number: Edit {
                property = QGVAR(moduleContact_number);
                displayName = CSTRING(Module_Number);
                tooltip = CSTRING(Module_Number_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class contactRecipients: Combo {
                property = QGVAR(moduleContact_contactRecipients);
                displayName = CSTRING(Module_ContactRecipients);
                typeName = "NUMBER";
                defaultValue = QUOTE(RECIPIENTS_SYNCED);
                class Values {
                    class Nobody {
                        name = CSTRING(Module_Recipients_Nobody);
                        value = RECIPIENTS_NOBODY;
                    };
                    RECIPIENT_VALUES;
                };
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = CSTRING(ModuleContact_Description);
        };
    };

    class GVAR(moduleCall): GVAR(moduleBase) {
        scope = 2;
        displayName = CSTRING(ModuleCall_DisplayName);
        function = QFUNC(moduleCall);
        class Attributes: AttributesBase {
            class recipients: Combo {
                property = QGVAR(moduleCall_recipients);
                displayName = CSTRING(ModuleMessage_Recipients);
                typeName = "NUMBER";
                defaultValue = QUOTE(RECIPIENTS_SYNCED);
                class Values {
                    RECIPIENT_VALUES;
                    class Numbers {
                        name = CSTRING(Module_Recipients_Numbers);
                        value = RECIPIENTS_NUMBERS;
                    };
                };
            };
            class numbers: Edit {
                property = QGVAR(moduleCall_numbers);
                displayName = CSTRING(ModuleMessage_Numbers);
                tooltip = CSTRING(ModuleMessage_Numbers_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class caller: Edit {
                property = QGVAR(moduleCall_caller);
                displayName = CSTRING(ModuleCall_Caller);
                tooltip = CSTRING(ModuleCall_Caller_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class sound: Edit {
                property = QGVAR(moduleCall_sound);
                displayName = CSTRING(Module_Sound);
                tooltip = CSTRING(Module_Sound_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class text: Edit {
                property = QGVAR(moduleCall_text);
                displayName = CSTRING(ModuleMessage_Text);
                tooltip = CSTRING(Module_Text_Tooltip);
                control = "EditMulti5";
                typeName = "STRING";
                defaultValue = "''";
            };
            class attempts: Edit {
                property = QGVAR(moduleCall_attempts);
                displayName = CSTRING(ModuleCall_Attempts);
                tooltip = CSTRING(ModuleCall_Attempts_Tooltip);
                validate = "number";
                typeName = "NUMBER";
                defaultValue = 1;
            };
            class pause: Edit {
                property = QGVAR(moduleCall_pause);
                displayName = CSTRING(ModuleCall_Pause);
                tooltip = CSTRING(ModuleCall_Pause_Tooltip);
                validate = "number";
                typeName = "NUMBER";
                defaultValue = 30;
            };
            class code: Edit {
                property = QGVAR(moduleCall_code);
                displayName = CSTRING(ModuleCall_Code);
                tooltip = CSTRING(ModuleCall_Code_Tooltip);
                control = "EditCodeMulti5";
                validate = "expression";
                typeName = "STRING";
                defaultValue = "''";
            };
            class endCode: Edit {
                property = QGVAR(moduleCall_endCode);
                displayName = CSTRING(ModuleCall_EndCode);
                tooltip = CSTRING(ModuleCall_EndCode_Tooltip);
                control = "EditCodeMulti5";
                validate = "expression";
                typeName = "STRING";
                defaultValue = "''";
            };
            class condition: Edit {
                property = QGVAR(moduleCall_condition);
                displayName = CSTRING(Module_Condition);
                tooltip = CSTRING(ModuleCall_Condition_Tooltip);
                control = "EditCodeMulti3";
                validate = "condition";
                typeName = "STRING";
                defaultValue = "'true'";
            };
            class delay: Edit {
                property = QGVAR(moduleCall_delay);
                displayName = CSTRING(ModuleMessage_Delay);
                tooltip = CSTRING(ModuleCall_Delay_Tooltip);
                validate = "number";
                typeName = "NUMBER";
                defaultValue = 0;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = CSTRING(ModuleCall_Description);
        };
    };

    class GVAR(moduleObject): GVAR(moduleBase) {
        scope = 2;
        displayName = CSTRING(ModuleObject_DisplayName);
        function = QFUNC(moduleObject);
        class Attributes: AttributesBase {
            class number: Edit {
                property = QGVAR(moduleObject_number);
                displayName = CSTRING(Module_Number);
                tooltip = CSTRING(ModuleObject_Number_Tooltip);
                typeName = "STRING";
                defaultValue = "''";
            };
            class messages: Edit {
                property = QGVAR(moduleObject_messages);
                displayName = CSTRING(ModuleObject_Messages);
                tooltip = CSTRING(ModuleObject_Messages_Tooltip);
                control = "EditMulti5";
                typeName = "STRING";
                defaultValue = "''";
            };
            class calls: Edit {
                property = QGVAR(moduleObject_calls);
                displayName = CSTRING(ModuleObject_Calls);
                tooltip = CSTRING(ModuleObject_Calls_Tooltip);
                control = "EditMulti5";
                typeName = "STRING";
                defaultValue = "''";
            };
            class contacts: Edit {
                property = QGVAR(moduleObject_contacts);
                displayName = CSTRING(ModuleObject_Contacts);
                tooltip = CSTRING(ModuleObject_Contacts_Tooltip);
                control = "EditMulti5";
                typeName = "STRING";
                defaultValue = "''";
            };
            class code: Edit {
                property = QGVAR(moduleObject_code);
                displayName = CSTRING(ModuleNumber_Code);
                tooltip = CSTRING(ModuleObject_Code_Tooltip);
                control = "EditCodeMulti5";
                validate = "expression";
                typeName = "STRING";
                defaultValue = "''";
            };
            class deleteObject: Checkbox {
                property = QGVAR(moduleObject_deleteObject);
                displayName = CSTRING(ModuleObject_DeleteObject);
                tooltip = CSTRING(ModuleObject_DeleteObject_Tooltip);
                typeName = "BOOL";
                defaultValue = "true";
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = CSTRING(ModuleObject_Description);
        };
    };

    class GVAR(moduleReception): GVAR(moduleBase) {
        scope = 2;
        displayName = CSTRING(ModuleReception_DisplayName);
        function = QFUNC(moduleReception);
        canSetArea = 1;
        canSetAreaShape = 1;
        canSetAreaHeight = 1;
        class AttributeValues {
            size3[] = {200, 200, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class reception: Edit {
                property = QGVAR(moduleReception_reception);
                displayName = CSTRING(ModuleReception_Reception);
                tooltip = CSTRING(ModuleReception_Reception_Tooltip);
                validate = "number";
                typeName = "NUMBER";
                defaultValue = 0;
            };
            class blocksExplosives: Checkbox {
                property = QGVAR(moduleReception_blocksExplosives);
                displayName = CSTRING(ModuleReception_BlocksExplosives);
                tooltip = CSTRING(ModuleReception_BlocksExplosives_Tooltip);
                typeName = "BOOL";
                defaultValue = "false";
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = CSTRING(ModuleReception_Description);
        };
    };
};
