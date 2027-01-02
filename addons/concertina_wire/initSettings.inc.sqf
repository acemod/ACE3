private _category = "ACE " + LLSTRING(displayName);

[
    QGVAR(tirePunctureProbability),
    "SLIDER",
    [LSTRING(tirePunctureProbability), LSTRING(tirePunctureProbability_desc)],
    _category,
    [0, 1, 0.01, 2, true],
    1,
    {
        if (_this > 0 && isNil QGVAR(wireLoop)) then {
            [] call FUNC(handleInit);
        };
    }
] call CBA_fnc_addSetting;

[
    QGVAR(wireTangledProbability),
    "SLIDER",
    [LSTRING(wireTangledProbability), LSTRING(wireTangledProbability_desc)],
    _category,
    [0, 1, 0.1, 2, true],
    1,
    {
        if (_this > 0 && isNil QGVAR(wireLoop)) then {
            [] call FUNC(handleInit);
        };
    }
] call CBA_fnc_addSetting;

[
    QGVAR(wireUntangleDuration),
    "TIME",
    [LSTRING(untangleDuration), LSTRING(untangleDuration_desc)],
    _category,
    [0, 180, 40],
    1
] call CBA_fnc_addSetting;
