class Cfg3DEN {
    class Object {
        class AttributeCategories {
            class ace_attributes {
                class Attributes {
                    class GVAR(number) {
                        displayName = CSTRING(Number_3DEN_DisplayName);
                        tooltip = CSTRING(Number_3DEN_Description);
                        property = QGVAR(number);
                        control = "Edit";
                        expression = QUOTE(if (_value != '') then {_this setVariable [ARR_3(QQGVAR(number),_value,true)]});
                        defaultValue = "''";
                        condition = "objectBrain";
                        typeName = "STRING";
                    };
                };
            };
        };
    };
};
