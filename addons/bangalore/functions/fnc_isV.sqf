#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks if two sections of a chain are connected with their fronts. Such a charge cannot be pushed forward.
 *
 * Arguments:
 * 0: Sections of one chain <ARRAY>
 *
 * Return Value:
 * Is a V formation <BOOL>
 *
 * Example:
 * [[0] call bangalore_bangalore_fnc_getChain] call bangalore_bangalore_fnc_isV
 *
 * Public: No
 */

params ["_chain"];

_chain findIf {
    private _id = _x select 0;
    private _front = _x select SECTION_FRONT;
    _front != NO_SECTION && {_chain findIf {(_x select 0) == _front && {(_x select SECTION_FRONT) == _id}} != -1}
} != -1
