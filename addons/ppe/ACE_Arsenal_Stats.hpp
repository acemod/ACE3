class EGVAR(arsenal,stats) {
    class statBase;
    class GVAR(protection): statBase {
        scope = 2;
        priority = 1.7;
        displayName = CSTRING(statProtection);
        showText = 1;
        condition = QUOTE((_this select 1) call FUNC(statTextStatement) != '');
        textStatement = QUOTE((_this select 1) call FUNC(statTextStatement));
        tabs[] = {{3, 4, 6, 7, 8}, {}};
    };
};
