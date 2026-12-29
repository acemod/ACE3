#include "\a3\ui_f\hpp\defineDIKCodes.inc"

// Keys of the phone in the order of their IDCs: [key, keyboard keys]
// Keyboard input and tooltips both use this table
GVAR(keys) = [
    ["0", [DIK_NUMPAD0, DIK_0]],
    ["1", [DIK_NUMPAD1, DIK_1]],
    ["2", [DIK_NUMPAD2, DIK_2]],
    ["3", [DIK_NUMPAD3, DIK_3]],
    ["4", [DIK_NUMPAD4, DIK_4]],
    ["5", [DIK_NUMPAD5, DIK_5]],
    ["6", [DIK_NUMPAD6, DIK_6]],
    ["7", [DIK_NUMPAD7, DIK_7]],
    ["8", [DIK_NUMPAD8, DIK_8]],
    ["9", [DIK_NUMPAD9, DIK_9]],
    ["*", [DIK_MULTIPLY]],
    ["#", [DIK_DIVIDE]],
    ["select", [DIK_RETURN]],
    ["clear", [DIK_BACK, DIK_DECIMAL]],
    ["up", [DIK_UP]],
    ["down", [DIK_DOWN]],
    ["call", [DIK_NUMPADENTER]],
    ["end", [DIK_SUBTRACT]]
];

GVAR(keyboard) = createHashMap;
{
    _x params ["_key", "_diks"];

    {
        GVAR(keyboard) set [_x, _key];
    } forEach _diks;
} forEach GVAR(keys);

// Used instead while there is something to scroll through, so that the numpad is enough for everything
GVAR(keyboardScroll) = createHashMapFromArray [[DIK_NUMPAD8, "up"], [DIK_NUMPAD2, "down"], [DIK_NUMPADENTER, "select"]];

// Used for writing if the numpad works by position: The top row of the numpad is the top row of the phone
GVAR(keyboardPosition) = createHashMapFromArray [
    [DIK_NUMPAD7, "1"], [DIK_NUMPAD8, "2"], [DIK_NUMPAD9, "3"],
    [DIK_NUMPAD1, "7"], [DIK_NUMPAD2, "8"], [DIK_NUMPAD3, "9"]
];

// Still work as keys of the phone while text is typed directly
GVAR(keyboardDirect) = [DIK_RETURN, DIK_NUMPADENTER, DIK_BACK, DIK_UP, DIK_DOWN];

// Used in games: The numpad and the arrow keys work by direction, the keys of the phone from 2 (up) to 8 (down)
GVAR(keyboardDirection) = +GVAR(keyboard);
GVAR(keyboardDirection) merge [createHashMapFromArray [
    [DIK_NUMPAD8, "2"], [DIK_NUMPAD2, "8"],
    [DIK_LEFT, "4"], [DIK_RIGHT, "6"],
    [DIK_NUMPADENTER, "select"]
], true];
