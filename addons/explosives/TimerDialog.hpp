// Countdown on the left, time of detonation on the right
// FUNC(updateTimerUI) hides the right half and the time multiplier if they aren't needed, and moves the rest accordingly
class GVAR(timerUI) {
    idd = -1;
    movingEnable = 1;
    enableSimulation = 1;
    onLoad = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(timerDisplay),_this select 0)]);
    class controlsBackground {
        class Header: RscText {
            idc = IDC_TIMER_HEADER;
            text = CSTRING(ExplosiveTimer);
            x = QUOTE(7 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(5 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(26 * GUI_GRID_W);
            h = QUOTE(GUI_GRID_H);
            colorBackground[] = GUI_BCG_COLOR;
            moving = 1;
        };
        class CurrentTime: RscText {
            idc = IDC_TIMER_NOW;
            style = 1; // ST_RIGHT
            x = QUOTE(20 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(5 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(13 * GUI_GRID_W);
            h = QUOTE(GUI_GRID_H);
            moving = 1;
        };
        class Mode: CurrentTime {
            idc = IDC_TIMER_MODE;
            style = 2; // ST_CENTER
            x = QUOTE(7 * GUI_GRID_W + GUI_GRID_CENTER_X);
            w = QUOTE(26 * GUI_GRID_W);
        };
        class Background: RscText {
            idc = IDC_TIMER_BACKGROUND;
            x = QUOTE(7 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(6.1 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(26 * GUI_GRID_W);
            h = QUOTE(7.3 * GUI_GRID_H);
            colorBackground[] = {0, 0, 0, 0.8};
        };
    };
    class controls {
        class Label: RscText {
            idc = IDC_TIMER_LABEL;
            style = 2; // ST_CENTER
            text = CSTRING(TimerCountdown);
            x = QUOTE(7 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(6.4 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(13 * GUI_GRID_W);
            h = QUOTE(1 * GUI_GRID_H);
        };
        class DigitBackground_1: RscPicture {
            idc = -1;
            text = QPATHTOF(UI\seven_segment_8.paa);
            x = QUOTE(7.5 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(7.4 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(4 * GUI_GRID_W);
            h = QUOTE(4 * GUI_GRID_H);
            colorText[] = {0.3, 0.3, 0.3, 0.5};
        };
        class DigitBackground_2: DigitBackground_1 {
            x = QUOTE(9.9 * GUI_GRID_W + GUI_GRID_CENTER_X);
        };
        class DigitBackground_3: DigitBackground_1 {
            x = QUOTE(13.2 * GUI_GRID_W + GUI_GRID_CENTER_X);
        };
        class DigitBackground_4: DigitBackground_1 {
            x = QUOTE(15.6 * GUI_GRID_W + GUI_GRID_CENTER_X);
        };
        class DigitSeparator: DigitBackground_1 {
            idc = IDC_TIMER_SEPARATOR;
            text = QPATHTOF(UI\seven_segment_separator.paa);
            x = QUOTE(11.525 * GUI_GRID_W + GUI_GRID_CENTER_X);
            colorText[] = {1, 0.05, 0.05, 1};
        };
        class Digit_1: DigitBackground_1 {
            idc = IDC_TIMER_DIGIT_1;
            text = QPATHTOF(UI\seven_segment_0.paa);
            colorText[] = {1, 0.05, 0.05, 1};
        };
        class Digit_2: Digit_1 {
            idc = IDC_TIMER_DIGIT_2;
            x = QUOTE(9.9 * GUI_GRID_W + GUI_GRID_CENTER_X);
        };
        class Digit_3: Digit_1 {
            idc = IDC_TIMER_DIGIT_3;
            x = QUOTE(13.2 * GUI_GRID_W + GUI_GRID_CENTER_X);
        };
        class Digit_4: Digit_1 {
            idc = IDC_TIMER_DIGIT_4;
            x = QUOTE(15.6 * GUI_GRID_W + GUI_GRID_CENTER_X);
        };
        class Slider: ctrlXSliderH {
            idc = IDC_TIMER_SLIDER;
            x = QUOTE(7.5 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(11.9 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(12 * GUI_GRID_W);
            h = QUOTE(1 * GUI_GRID_H);
            color[] = {0.3, 0.3, 0.3, 0.7};
            colorActive[] = {0.3, 0.3, 0.3, 0.7};
            sliderRange[] = {TIMER_VALUE_MIN, TIMER_VALUE_MAX};
            sliderPosition = TIMER_VALUE_DEFAULT;
        };
        class ClockGroup: RscControlsGroupNoScrollbars {
            idc = IDC_TIMER_CLOCK_GROUP;
            x = QUOTE(20 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(6.1 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(13 * GUI_GRID_W);
            h = QUOTE(7.3 * GUI_GRID_H);
            class controls {
                class Label: RscText {
                    idc = -1;
                    style = 2; // ST_CENTER
                    text = CSTRING(TimerDetonationTime);
                    x = 0;
                    y = QUOTE(0.3 * GUI_GRID_H);
                    w = QUOTE(13 * GUI_GRID_W);
                    h = QUOTE(1 * GUI_GRID_H);
                };
                class DigitBackground_1: RscPicture {
                    idc = -1;
                    text = QPATHTOF(UI\seven_segment_8.paa);
                    x = QUOTE(0.5 * GUI_GRID_W);
                    y = QUOTE(1.3 * GUI_GRID_H);
                    w = QUOTE(4 * GUI_GRID_W);
                    h = QUOTE(4 * GUI_GRID_H);
                    colorText[] = {0.3, 0.3, 0.3, 0.5};
                };
                class DigitBackground_2: DigitBackground_1 {
                    x = QUOTE(2.9 * GUI_GRID_W);
                };
                class DigitBackground_3: DigitBackground_1 {
                    x = QUOTE(6.2 * GUI_GRID_W);
                };
                class DigitBackground_4: DigitBackground_1 {
                    x = QUOTE(8.6 * GUI_GRID_W);
                };
                class DigitSeparator: DigitBackground_1 {
                    idc = IDC_TIMER_CLOCK_SEPARATOR;
                    text = QPATHTOF(UI\seven_segment_separator.paa);
                    x = QUOTE(4.525 * GUI_GRID_W);
                    colorText[] = {1, 0.05, 0.05, 1};
                };
                class Digit_1: DigitBackground_1 {
                    idc = IDC_TIMER_CLOCK_DIGIT_1;
                    text = QPATHTOF(UI\seven_segment_0.paa);
                    colorText[] = {1, 0.05, 0.05, 1};
                };
                class Digit_2: Digit_1 {
                    idc = IDC_TIMER_CLOCK_DIGIT_2;
                    x = QUOTE(2.9 * GUI_GRID_W);
                };
                class Digit_3: Digit_1 {
                    idc = IDC_TIMER_CLOCK_DIGIT_3;
                    x = QUOTE(6.2 * GUI_GRID_W);
                };
                class Digit_4: Digit_1 {
                    idc = IDC_TIMER_CLOCK_DIGIT_4;
                    x = QUOTE(8.6 * GUI_GRID_W);
                };
                class Slider: ctrlXSliderH {
                    idc = IDC_TIMER_CLOCK_SLIDER;
                    x = QUOTE(0.5 * GUI_GRID_W);
                    y = QUOTE(5.8 * GUI_GRID_H);
                    w = QUOTE(12 * GUI_GRID_W);
                    h = QUOTE(1 * GUI_GRID_H);
                    color[] = {0.3, 0.3, 0.3, 0.7};
                    colorActive[] = {0.3, 0.3, 0.3, 0.7};
                    sliderRange[] = {TIMER_VALUE_MIN, TIMER_VALUE_MAX};
                    sliderPosition = TIMER_VALUE_DEFAULT;
                };
            };
        };
        class MultiplierGroup: RscControlsGroupNoScrollbars {
            idc = IDC_TIMER_MULTIPLIER_GROUP;
            x = QUOTE(7 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(13.4 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(26 * GUI_GRID_W);
            h = QUOTE(1.6 * GUI_GRID_H);
            class controls {
                class Background: RscText {
                    idc = -1;
                    x = 0;
                    y = 0;
                    w = QUOTE(26 * GUI_GRID_W);
                    h = QUOTE(2.8 * GUI_GRID_H);
                    colorBackground[] = {0, 0, 0, 0.8};
                };
                class Message: RscText {
                    idc = IDC_TIMER_MULTIPLIER_TEXT;
                    sizeEx = QUOTE(0.9 * GUI_GRID_H);
                    x = QUOTE(0.5 * GUI_GRID_W);
                    y = QUOTE(0.3 * GUI_GRID_H);
                    w = QUOTE(12 * GUI_GRID_W);
                    h = QUOTE(GUI_GRID_H);
                    colorText[] = {0.94, 0.75, 0.25, 1};
                };
                class Adjust: RscCheckBox {
                    idc = IDC_TIMER_ADJUST;
                    tooltip = CSTRING(TimerAdjust_Description);
                    x = QUOTE(13.5 * GUI_GRID_W);
                    y = QUOTE(0.3 * GUI_GRID_H);
                    w = QUOTE(GUI_GRID_W);
                    h = QUOTE(GUI_GRID_H);
                };
                class AdjustText: RscText {
                    idc = IDC_TIMER_ADJUST_TEXT;
                    text = CSTRING(TimerAdjust);
                    tooltip = CSTRING(TimerAdjust_Description);
                    sizeEx = QUOTE(0.9 * GUI_GRID_H);
                    x = QUOTE(14.5 * GUI_GRID_W);
                    y = QUOTE(0.3 * GUI_GRID_H);
                    w = QUOTE(11.3 * GUI_GRID_W);
                    h = QUOTE(GUI_GRID_H);
                };
            };
        };
        class CancelButton: RscButton {
            idc = IDC_TIMER_CANCEL;
            text = ECSTRING(common,Cancel);
            onButtonClick = QUOTE(closeDialog 0);
            x = QUOTE(7 * GUI_GRID_W + GUI_GRID_CENTER_X);
            y = QUOTE(15.1 * GUI_GRID_H + GUI_GRID_CENTER_Y);
            w = QUOTE(12.95 * GUI_GRID_W);
            h = QUOTE(GUI_GRID_H);
            colorActive[] = {0, 0, 0, 1};
            colorBackground[] = {0, 0, 0, 0.8};
            colorFocused[] = {0, 0, 0, 0.8};
        };
        class ConfirmButton: CancelButton {
            idc = IDC_TIMER_CONFIRM;
            text = CSTRING(TimerStart);
            onButtonClick = "";
            x = QUOTE(20.05 * GUI_GRID_W + GUI_GRID_CENTER_X);
        };
    };
};

// Rendered onto ACE_Explosives_TimerScreen (UI on texture), which is twice as wide as high
class GVAR(timerScreenUI) {
    idd = -1;
    class controlsBackground {
        class Background: RscText {
            idc = -1;
            x = 0;
            y = 0;
            w = 1;
            h = 1;
            colorBackground[] = {0.02, 0.01, 0.01, 1};
        };
    };
    class controls {
        class DigitBackground_1: RscPicture {
            idc = -1;
            text = QPATHTOF(UI\seven_segment_8.paa);
            x = 0;
            y = 0.17;
            w = 0.33;
            h = 0.66;
            colorText[] = {0.3, 0.3, 0.3, 0.3};
        };
        class DigitBackground_2: DigitBackground_1 {
            x = 0.198;
        };
        class DigitBackground_3: DigitBackground_1 {
            x = 0.47;
        };
        class DigitBackground_4: DigitBackground_1 {
            x = 0.668;
        };
        class DigitSeparator: DigitBackground_1 {
            text = QPATHTOF(UI\seven_segment_separator.paa);
            x = 0.332;
            colorText[] = {1, 0.05, 0.05, 1};
        };
        class Digit_1: DigitBackground_1 {
            idc = IDC_TIMER_DIGIT_1;
            text = "";
            colorText[] = {1, 0.05, 0.05, 1};
        };
        class Digit_2: Digit_1 {
            idc = IDC_TIMER_DIGIT_2;
            x = 0.198;
        };
        class Digit_3: Digit_1 {
            idc = IDC_TIMER_DIGIT_3;
            x = 0.47;
        };
        class Digit_4: Digit_1 {
            idc = IDC_TIMER_DIGIT_4;
            x = 0.668;
        };
    };
};
