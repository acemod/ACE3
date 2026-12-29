// Characters of the keys in the order in which they appear when pressing the key repeatedly, as character codes
private _symbols = [["0", " 0"], ["1", ".,?!1'""-()@/:;"], ["*", "*+#%&=<>_"]];
private _fnc_layout = {
    createHashMapFromArray ((_symbols + _this) apply {[_x select 0, toArray (_x select 1)]})
};

private _latin = [
    ["2", "abc2äàâáåæçąćč"],
    ["3", "def3éèêëęěď"],
    ["4", "ghi4îïíìğı"],
    ["5", "jkl5ł"],
    ["6", "mno6öôóòñøńň"],
    ["7", "pqrs7ßśšşř"],
    ["8", "tuv8üûúùťů"],
    ["9", "wxyz9źżžý"]
] call _fnc_layout;

// Modes in the order in which # switches through them: [name, characters, upper case]
GVAR(textModes) = [
    ["abc", _latin, false],
    ["ABC", _latin, true],
    ["123", createHashMap, false]
];

if (language == "Russian") then {
    private _cyrillic = [
        ["2", "абвг2"],
        ["3", "деёжз3"],
        ["4", "ийкл4"],
        ["5", "мноп5"],
        ["6", "рсту6"],
        ["7", "фхцч7"],
        ["8", "шщъы8"],
        ["9", "ьэюя9"]
    ] call _fnc_layout;

    GVAR(textModes) = [["абв", _cyrillic, false], ["АБВ", _cyrillic, true]] + GVAR(textModes);
};
