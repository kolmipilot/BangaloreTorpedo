#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Removes sections that no longer exist (picked up, defused) from the registry. Server only.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * [] call bangalore_bangalore_fnc_pruneSections
 *
 * Public: No
 */

private _removed = [];

GVAR(sections) = GVAR(sections) select {
    private _exists = !isNull (_x select SECTION_OBJECT);
    if (!_exists) then {_removed pushBack (_x select 0)};
    _exists
};

{
    if ((_x select SECTION_FRONT) in _removed) then {_x set [SECTION_FRONT, NO_SECTION]};
    if ((_x select SECTION_REAR) in _removed) then {_x set [SECTION_REAR, NO_SECTION]};
} forEach GVAR(sections);
