class RscText;
class RscPicture;
class RscButton;
class RscControlsGroupNoScrollbars;

// The background is 512x1024 pixels, all positions below are pixels in that picture
#define PHONE_H (0.85 * safeZoneH)
#define PHONE_W (0.375 * PHONE_H)
#define PHONE_X (safeZoneX + safeZoneW - 1.15 * PHONE_W)
#define PHONE_Y (safeZoneY + 0.1 * safeZoneH)

#define PIXEL_X(PX) QUOTE(PHONE_X + PX / 512 * PHONE_W)
#define PIXEL_Y(PX) QUOTE(PHONE_Y + PX / 1024 * PHONE_H)
#define PIXEL_W(PX) QUOTE(PX / 512 * PHONE_W)
#define PIXEL_H(PX) QUOTE(PX / 1024 * PHONE_H)

#define PHONE_KEY(INDEX,PX,PY,PW,PH) \
    class DOUBLES(Glow,INDEX): GVAR(glow) { \
        idc = 2##INDEX; \
        x = PIXEL_X(PX); \
        y = PIXEL_Y(PY); \
        w = PIXEL_W(PW); \
        h = PIXEL_H(PH); \
    }; \
    class DOUBLES(Key,INDEX): GVAR(key) { \
        idc = 1##INDEX; \
        x = PIXEL_X(PX); \
        y = PIXEL_Y(PY); \
        w = PIXEL_W(PW); \
        h = PIXEL_H(PH); \
    }

class GVAR(line): RscText {
    font = "EtelkaMonospacePro";
    colorText[] = {0.08, 0.11, 0.07, 0.95};
    shadow = 0;
    style = 2; // ST_CENTER
    x = PIXEL_X(154);
    w = PIXEL_W(208);
    h = PIXEL_H(34);
    sizeEx = PIXEL_H(26);
};

// Four lines with 18 characters of a fixed width
class GVAR(textLine): GVAR(line) {
    style = 0; // ST_LEFT
    x = PIXEL_X(150);
    w = PIXEL_W(222);
    h = PIXEL_H(24);
    sizeEx = PIXEL_H(20);
};

// Three rows of a list or menu between the bars on both sides, the selected one is inverted
class GVAR(row): GVAR(line) {
    style = 0; // ST_LEFT
    h = PIXEL_H(25);
    sizeEx = PIXEL_H(21);
};

// Also used for the reception
class GVAR(volumeBar): RscText {
    colorBackground[] = {0.22, 0.22, 0.22, 1};
};

// Reaches from the reception to the volume
class GVAR(divider): RscText {
    colorBackground[] = {0.08, 0.11, 0.07, 0.8};
    x = PIXEL_X(156);
    w = PIXEL_W(204);
    h = PIXEL_H(2);
};

// Symbol in front of a call or message
class GVAR(icon): RscPicture {
    text = QPATHTOF(ui\unread_ca.paa);
    x = PIXEL_X(158);
    w = PIXEL_W(16);
    h = PIXEL_H(16);
};

// Wall or cell of the field, placed by FUNC(drawField)
class GVAR(fieldPart): RscText {
    colorBackground[] = {0.08, 0.11, 0.07, 0.95};
};

class GVAR(glow): RscPicture {
    text = QPATHTOF(ui\key_ca.paa);
    colorText[] = {0.55, 1, 0.35, 0.75};
};

class GVAR(key): RscButton {
    text = "";
    colorText[] = {0, 0, 0, 0};
    colorDisabled[] = {0, 0, 0, 0};
    colorBackground[] = {0, 0, 0, 0};
    colorBackground2[] = {0, 0, 0, 0};
    colorBackgroundDisabled[] = {0, 0, 0, 0};
    colorBackgroundActive[] = {0, 0, 0, 0};
    colorFocused[] = {0, 0, 0, 0};
    colorFocused2[] = {0, 0, 0, 0};
    colorShadow[] = {0, 0, 0, 0};
    colorBorder[] = {0, 0, 0, 0};
    soundEnter[] = {"", 0, 1};
    soundPush[] = {"", 0, 1};
    soundClick[] = {"", 0, 1};
    soundEscape[] = {"", 0, 1};
    shadow = 0;
};

class GVAR(display) {
    idd = IDD_PHONE;
    movingEnable = 0;
    onLoad = QUOTE(call FUNC(onLoad));
    onUnload = QUOTE(call FUNC(onUnload));

    class ControlsBackground {
        class Background: RscPicture {
            idc = -1;
            text = QPATHTOF(ui\background_ca.paa);
            x = QUOTE(PHONE_X);
            y = QUOTE(PHONE_Y);
            w = QUOTE(PHONE_W);
            h = QUOTE(PHONE_H);
        };
        class Reception: RscPicture {
            idc = IDC_RECEPTION;
            text = QPATHTOF(ui\reception_ca.paa);
            x = PIXEL_X(138);
            y = PIXEL_Y(390);
            w = PIXEL_W(16);
            h = PIXEL_H(16);
        };
        class Reception1: GVAR(volumeBar) {
            idc = 51;
            x = PIXEL_X(140);
            y = PIXEL_Y(375);
            w = PIXEL_W(5);
            h = PIXEL_H(12);
        };
        class Reception2: GVAR(volumeBar) {
            idc = 52;
            x = PIXEL_X(140);
            y = PIXEL_Y(357);
            w = PIXEL_W(7);
            h = PIXEL_H(15);
        };
        class Reception3: GVAR(volumeBar) {
            idc = 53;
            x = PIXEL_X(140);
            y = PIXEL_Y(339);
            w = PIXEL_W(8);
            h = PIXEL_H(16);
        };
        class Reception4: GVAR(volumeBar) {
            idc = 54;
            x = PIXEL_X(140);
            y = PIXEL_Y(320);
            w = PIXEL_W(10);
            h = PIXEL_H(16);
        };
        class Reception5: GVAR(volumeBar) {
            idc = 55;
            x = PIXEL_X(140);
            y = PIXEL_Y(298);
            w = PIXEL_W(12);
            h = PIXEL_H(19);
        };
        // Mirrored to the reception
        class Volume: RscPicture {
            idc = IDC_VOLUME;
            text = QPATHTOF(ui\volume_ca.paa);
            x = PIXEL_X(362);
            y = PIXEL_Y(390);
            w = PIXEL_W(16);
            h = PIXEL_H(16);
        };
        class Volume1: GVAR(volumeBar) {
            idc = 41;
            x = PIXEL_X(371);
            y = PIXEL_Y(375);
            w = PIXEL_W(5);
            h = PIXEL_H(12);
        };
        class Volume2: GVAR(volumeBar) {
            idc = 42;
            x = PIXEL_X(369);
            y = PIXEL_Y(357);
            w = PIXEL_W(7);
            h = PIXEL_H(15);
        };
        class Volume3: GVAR(volumeBar) {
            idc = 43;
            x = PIXEL_X(368);
            y = PIXEL_Y(339);
            w = PIXEL_W(8);
            h = PIXEL_H(16);
        };
        class Volume4: GVAR(volumeBar) {
            idc = 44;
            x = PIXEL_X(366);
            y = PIXEL_Y(320);
            w = PIXEL_W(10);
            h = PIXEL_H(16);
        };
        class Volume5: GVAR(volumeBar) {
            idc = 45;
            x = PIXEL_X(364);
            y = PIXEL_Y(298);
            w = PIXEL_W(12);
            h = PIXEL_H(19);
        };
        class Status: GVAR(line) {
            idc = IDC_STATUS;
            y = PIXEL_Y(273);
            h = PIXEL_H(18);
            sizeEx = PIXEL_H(17);
        };
        class Header: GVAR(line) {
            idc = IDC_HEADER;
            y = PIXEL_Y(287);
            sizeEx = PIXEL_H(18);
        };
        // Below the time and below the title
        class Divider1: GVAR(divider) {
            idc = 17;
            y = PIXEL_Y(291);
        };
        class Divider2: GVAR(divider) {
            idc = 18;
            y = PIXEL_Y(312);
        };
        class Line: GVAR(line) {
            idc = IDC_LINE;
            y = PIXEL_Y(338);
            h = PIXEL_H(40);
            sizeEx = PIXEL_H(30);
        };
        class Text0: GVAR(textLine) {
            idc = 20;
            y = PIXEL_Y(312);
        };
        class Text1: GVAR(textLine) {
            idc = 21;
            y = PIXEL_Y(335);
        };
        class Text2: GVAR(textLine) {
            idc = 22;
            y = PIXEL_Y(358);
        };
        class Text3: GVAR(textLine) {
            idc = 23;
            y = PIXEL_Y(381);
        };
        class Row0: GVAR(row) {
            idc = 30;
            y = PIXEL_Y(315);
        };
        class Row1: GVAR(row) {
            idc = 31;
            y = PIXEL_Y(340);
        };
        class Row2: GVAR(row) {
            idc = 32;
            y = PIXEL_Y(365);
        };
        class RowIcon0: GVAR(icon) {
            idc = 35;
            y = PIXEL_Y(319);
        };
        class RowIcon1: GVAR(icon) {
            idc = 36;
            y = PIXEL_Y(344);
        };
        class RowIcon2: GVAR(icon) {
            idc = 37;
            y = PIXEL_Y(369);
        };
        // Placed by FUNC(updateDisplay)
        class LineIcon: GVAR(icon) {
            idc = IDC_LINE_ICON;
            colorText[] = {0.08, 0.11, 0.07, 0.95};
        };
        class Detail: GVAR(line) {
            idc = IDC_DETAIL;
            y = PIXEL_Y(390);
            h = PIXEL_H(20);
            sizeEx = PIXEL_H(17);
        };
        // 20 x 9 cells with 10 pixels each and the walls around them, filled by FUNC(drawField)
        class Field: RscControlsGroupNoScrollbars {
            idc = IDC_FIELD;
            show = 0;
            x = PIXEL_X(156);
            y = PIXEL_Y(314);
            w = PIXEL_W(204);
            h = PIXEL_H(94);
        };
        // Above the two keys below the display
        class SoftkeyLeft: GVAR(line) {
            idc = IDC_SOFTKEY_LEFT;
            style = 0; // ST_LEFT
            x = PIXEL_X(136);
            y = PIXEL_Y(411);
            w = PIXEL_W(125);
            sizeEx = PIXEL_H(20);
        };
        class SoftkeyRight: SoftkeyLeft {
            idc = IDC_SOFTKEY_RIGHT;
            style = 1; // ST_RIGHT
            x = PIXEL_X(258);
        };
    };

    // Same order as GVAR(keys), IDCs are IDC_KEYS and IDC_KEYS_GLOW + index
    class Controls {
        PHONE_KEY(00,213,826,84,51);
        PHONE_KEY(01,119,619,80,52);
        PHONE_KEY(02,213,626,84,50);
        PHONE_KEY(03,313,619,78,51);
        PHONE_KEY(04,119,686,80,51);
        PHONE_KEY(05,213,692,84,50);
        PHONE_KEY(06,313,686,78,50);
        PHONE_KEY(07,119,753,80,52);
        PHONE_KEY(08,213,759,84,50);
        PHONE_KEY(09,313,753,78,50);
        PHONE_KEY(10,119,820,80,52);
        PHONE_KEY(11,313,820,78,52);
        PHONE_KEY(12,118,494,88,47);
        PHONE_KEY(13,310,494,88,47);
        PHONE_KEY(14,212,494,92,52);
        PHONE_KEY(15,222,553,71,54);
        PHONE_KEY(16,137,543,82,55);
        PHONE_KEY(17,297,543,82,55);
    };
};
