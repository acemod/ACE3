// The watch and its LCD. Included by the dialog and by the overlay, which define WATCH_X, WATCH_Y, WATCH_W and WATCH_H.

// Textures that show up later are loaded together with the watch, or the LCD flickers when each of them is shown for the first time.
// They are behind the watch and as good as transparent.
class PreloadDigit0: RscPicture {
    idc = -1;
    text = QPATHTOF(ui\digit_0_ca.paa);
    colorText[] = {1, 1, 1, 0.01};
    x = POS_X(486);
    y = POS_Y(486);
    w = POS_W(60);
    h = POS_H(120);
};
class PreloadDigit1: PreloadDigit0 {
    text = QPATHTOF(ui\digit_1_ca.paa);
};
class PreloadDigit2: PreloadDigit0 {
    text = QPATHTOF(ui\digit_2_ca.paa);
};
class PreloadDigit3: PreloadDigit0 {
    text = QPATHTOF(ui\digit_3_ca.paa);
};
class PreloadDigit4: PreloadDigit0 {
    text = QPATHTOF(ui\digit_4_ca.paa);
};
class PreloadDigit5: PreloadDigit0 {
    text = QPATHTOF(ui\digit_5_ca.paa);
};
class PreloadDigit6: PreloadDigit0 {
    text = QPATHTOF(ui\digit_6_ca.paa);
};
class PreloadDigit7: PreloadDigit0 {
    text = QPATHTOF(ui\digit_7_ca.paa);
};
class PreloadDigit8: PreloadDigit0 {
    text = QPATHTOF(ui\digit_8_ca.paa);
};
class PreloadDigit9: PreloadDigit0 {
    text = QPATHTOF(ui\digit_9_ca.paa);
};
class PreloadDash: PreloadDigit0 {
    text = QPATHTOF(ui\dash_ca.paa);
};
class PreloadLabelAlr: PreloadDigit0 {
    text = QPATHTOF(ui\label_alr_ca.paa);
};
class PreloadLabelTmr: PreloadDigit0 {
    text = QPATHTOF(ui\label_tmr_ca.paa);
};
class PreloadLabelStp: PreloadDigit0 {
    text = QPATHTOF(ui\label_stp_ca.paa);
};

class Background: RscPicture {
    idc = IDC_BACKGROUND;
    text = QPATHTOF(ui\wristwatch_ca.paa);
    x = POS_X(0);
    y = POS_Y(0);
    w = POS_W(1024);
    h = POS_H(1024);
};

class Light: RscText {
    idc = IDC_LIGHT;
    colorBackground[] = {0.35, 0.92, 0.6, 0.4};
    x = POS_X(308);
    y = POS_Y(402);
    w = POS_W(408);
    h = POS_H(216);
};

class Hour1: RscPicture {
    idc = IDC_HOUR_1;
    text = QPATHTOF(ui\digit_8_ca.paa);
    colorText[] = LCD_COLOR;
    x = POS_X(322);
    y = POS_Y(486);
    w = POS_W(60);
    h = POS_H(120);
};
class Hour2: Hour1 {
    idc = IDC_HOUR_2;
    x = POS_X(392);
};
class Colon: Hour1 {
    idc = IDC_COLON;
    text = QPATHTOF(ui\colon_ca.paa);
    x = POS_X(453);
    w = POS_W(30);
};
class Minute1: Hour1 {
    idc = IDC_MINUTE_1;
    x = POS_X(486);
};
class Minute2: Hour1 {
    idc = IDC_MINUTE_2;
    x = POS_X(556);
};

class Second1: Hour1 {
    idc = IDC_SECOND_1;
    x = POS_X(628);
    y = POS_Y(538);
    w = POS_W(34);
    h = POS_H(68);
};
class Second2: Second1 {
    idc = IDC_SECOND_2;
    x = POS_X(668);
};

// Top row, three fields with printed lines between them: signs, day of the week and of the month, temperature. The date page shows the year in the last one.
class Label: Hour1 {
    idc = IDC_LABEL;
    text = QPATHTOF(ui\label_su_ca.paa);
    x = POS_X(432);
    y = POS_Y(413);
    w = POS_W(154);
    h = POS_H(44);
};
class Day1: Label {
    idc = IDC_DAY_1;
    text = QPATHTOF(ui\matrix_8_ca.paa);
    x = POS_X(515);
    w = POS_W(32);
};
class Day2: Day1 {
    idc = IDC_DAY_2;
    x = POS_X(554);
};

class Temperature1: Hour1 {
    idc = IDC_TEMPERATURE_1;
    x = POS_X(618);
    y = POS_Y(412);
    w = POS_W(24);
    h = POS_H(48);
};
// Only ever a 1, on the right side of its box, for 100 degrees Fahrenheit and more
class TemperatureHundred: Temperature1 {
    idc = IDC_TEMPERATURE_HUNDRED;
    text = QPATHTOF(ui\digit_1_ca.paa);
    x = POS_X(590);
};
class TemperatureMinus: Temperature1 {
    idc = IDC_TEMPERATURE_MINUS;
    text = QPATHTOF(ui\dash_ca.paa);
    x = POS_X(602);
    w = POS_W(12);
};
class Temperature2: Temperature1 {
    idc = IDC_TEMPERATURE_2;
    x = POS_X(646);
};
class TemperatureUnit: Temperature1 {
    idc = IDC_TEMPERATURE_UNIT;
    text = QPATHTOF(ui\unit_c_ca.paa);
    x = POS_X(673);
    w = POS_W(36);
};

class Year1: Temperature1 {
    idc = IDC_YEAR_1;
    x = POS_X(601);
};
class Year2: Temperature1 {
    idc = IDC_YEAR_2;
    x = POS_X(629);
};
class Year3: Temperature1 {
    idc = IDC_YEAR_3;
    x = POS_X(657);
};
class Year4: Temperature1 {
    idc = IDC_YEAR_4;
    x = POS_X(685);
};

// Signs in fixed places: alarm, running timer, running stopwatch, muted buttons. Below them the hour format.
class Bell: Hour1 {
    idc = IDC_BELL;
    text = QPATHTOF(ui\sign_bell_ca.paa);
    x = POS_X(314);
    y = POS_Y(411);
    w = POS_W(22);
    h = POS_H(22);
};
class Timer: Bell {
    idc = IDC_TIMER;
    text = QPATHTOF(ui\sign_hourglass_ca.paa);
    x = POS_X(341);
};
class Stopwatch: Bell {
    idc = IDC_STOPWATCH;
    text = QPATHTOF(ui\sign_stopwatch_ca.paa);
    x = POS_X(368);
};
class Mute: Bell {
    idc = IDC_MUTE;
    text = QPATHTOF(ui\sign_mute_ca.paa);
    x = POS_X(395);
};
class FormatPM: Bell {
    idc = IDC_FORMAT_PM;
    text = QPATHTOF(ui\label_pm_ca.paa);
    y = POS_Y(439);
    w = POS_W(32);
    h = POS_H(20);
};
class Format24h: FormatPM {
    idc = IDC_FORMAT_24H;
    text = QPATHTOF(ui\label_24h_ca.paa);
    w = POS_W(48);
};
