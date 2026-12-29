#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns where the front section lies after the whole charge is pushed forward by one section.
 *
 * Arguments:
 * 0: Front section <ARRAY>
 *
 * Return Value:
 * Position (world), vector dir and vector up, empty if the terrain is too steep <ARRAY>
 *
 * Example:
 * [bangalore_bangalore_sections select 0] call bangalore_bangalore_fnc_getPushPlacement
 *
 * Public: No
 */

params ["_section"];

private _dir = _section select SECTION_DIR;
private _joint = (_section select SECTION_POS) vectorAdd (_dir vectorMultiply -CONNECTOR_OFFSET);
private _placement = [_joint, (_dir select 0) atan2 (_dir select 1) + 180, CONNECTOR_OFFSET] call FUNC(getSectionPlacement);

// It was placed from its rear connector, sections point from the front to the rear
if (_placement isNotEqualTo []) then {
    _placement set [1, (_placement select 1) vectorMultiply -1];
};

_placement
