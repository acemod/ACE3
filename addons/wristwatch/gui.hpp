class RscPicture;
class RscText;
class RscButton;

// Positions are pixels on the 1024 x 1024 picture of the watch
#define POS_X(px) QUOTE(WATCH_X + (px) / 1024 * WATCH_W)
#define POS_Y(px) QUOTE(WATCH_Y + (px) / 1024 * WATCH_H)
#define POS_W(px) QUOTE((px) / 1024 * WATCH_W)
#define POS_H(px) QUOTE((px) / 1024 * WATCH_H)

#define LCD_COLOR {0.08, 0.09, 0.08, 0.92}

class GVAR(button): RscButton {
    text = "";
    shadow = 0;
    colorText[] = {0, 0, 0, 0};
    colorDisabled[] = {0, 0, 0, 0};
    colorBackground[] = {0, 0, 0, 0};
    colorBackgroundDisabled[] = {0, 0, 0, 0};
    colorBackgroundActive[] = {0, 0, 0, 0};
    colorFocused[] = {0, 0, 0, 0};
    colorShadow[] = {0, 0, 0, 0};
    colorBorder[] = {0, 0, 0, 0};
    soundEnter[] = {"", 0, 1};
    soundPush[] = {"", 0, 1};
    soundClick[] = {"", 0, 1};
    soundEscape[] = {"", 0, 1};
};

class GVAR(dialog) {
    idd = -1;
    movingEnable = 0;
    onLoad = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(dialog),_this select 0)]; (_this select 0) call FUNC(updateDisplay));
    onUnload = QUOTE(GVAR(setField) = -1);
    onMouseZChanged = QUOTE((_this select 1) call FUNC(adjust));

    #define WATCH_H (0.6 * safeZoneH)
    #define WATCH_W (WATCH_H * 3 / 4)
    #define WATCH_X (safeZoneX + (safeZoneW - WATCH_W) / 2)
    #define WATCH_Y (safeZoneY + (safeZoneH - WATCH_H) / 2)

    class controlsBackground {
        #include "gui_controls.inc.hpp"
    };

    class controls {
        class Light: GVAR(button) {
            idc = -1;
            tooltip = CSTRING(ButtonLight);
            onButtonClick = QUOTE(BUTTON_LIGHT call FUNC(buttonPressed));
            x = POS_X(150);
            y = POS_Y(340);
            w = POS_W(150);
            h = POS_H(120);
        };
        class Mode: Light {
            tooltip = CSTRING(ButtonMode);
            onButtonClick = QUOTE(BUTTON_MODE call FUNC(buttonPressed));
            y = POS_Y(570);
        };
        class Start: Mode {
            tooltip = CSTRING(ButtonStart);
            onButtonClick = QUOTE(BUTTON_START call FUNC(buttonPressed));
            x = POS_X(724);
        };
        class Mute: Start {
            tooltip = CSTRING(ButtonMute);
            onButtonClick = QUOTE(BUTTON_MUTE call FUNC(buttonPressed));
            y = POS_Y(340);
        };
    };

    #undef WATCH_H
    #undef WATCH_W
    #undef WATCH_X
    #undef WATCH_Y
};

class RscTitles {
    class GVAR(overlay) {
        idd = -1;
        movingEnable = 0;
        duration = 1e10;
        fadeIn = 0;
        fadeOut = 0;
        onLoad = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(overlay),_this select 0)]; (_this select 0) call FUNC(updateDisplay));

        #define WATCH_H (0.36 * safeZoneH)
        #define WATCH_W (WATCH_H * 3 / 4)
        #define WATCH_X (safeZoneX + 0.97 * safeZoneW - WATCH_W)
        #define WATCH_Y (safeZoneY + 0.62 * safeZoneH)

        class controls {
            #include "gui_controls.inc.hpp"
        };

        #undef WATCH_H
        #undef WATCH_W
        #undef WATCH_X
        #undef WATCH_Y
    };
};
