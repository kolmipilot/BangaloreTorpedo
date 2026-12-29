[
    QGVAR(ChargeRange),
    "SLIDER",
    [LLSTRING(SETTING_CHARGE_RANGE), LLSTRING(SETTING_CHARGE_RANGE_DISC)],
    LLSTRING(SETTING_CATEGORY_BANGALORE),
    [1, 20, 6],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(DestroyObjects),
    "CHECKBOX",
    [LLSTRING(SETTING_DESTROY_OBJECTS), LLSTRING(SETTING_DESTROY_OBJECTS_DISC)],
    LLSTRING(SETTING_CATEGORY_BANGALORE),
    true,
    true
] call CBA_fnc_addSetting;

[
    QGVAR(AdditionObjects),
    "EDITBOX",
    [LLSTRING(SETTING_ADDITION_OBJECTS), LLSTRING(SETTING_ADDITION_OBJECTS_DISC)],
    LLSTRING(SETTING_CATEGORY_BANGALORE),
    "'Wire', 'ACE_ConcertinaWire'",
    1,
    {
        private _array = [_this, "CfgVehicles"] call FUNC(getList);
        missionNamespace setVariable [QGVAR(availAdditionObjects), _array, true];
    },
    true
] call CBA_fnc_addSetting;

[
    QGVAR(MaxSections),
    "SLIDER",
    [LLSTRING(SETTING_MAX_SECTIONS), LLSTRING(SETTING_MAX_SECTIONS_DISC)],
    LLSTRING(SETTING_CATEGORY_BANGALORE),
    [1, 20, 10, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(VAngle),
    "SLIDER",
    [LLSTRING(SETTING_V_ANGLE), LLSTRING(SETTING_V_ANGLE_DISC)],
    LLSTRING(SETTING_CATEGORY_BANGALORE),
    [20, 120, 60, 0],
    true
] call CBA_fnc_addSetting;
