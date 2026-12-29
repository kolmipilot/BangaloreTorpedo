#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns the registry entry of a linked charge, see SECTION_* in script_component.hpp.
 *
 * Arguments:
 * 0: Charge, armed or not <OBJECT>
 *
 * Return Value:
 * Entry, empty if the charge is not linked to anything <ARRAY>
 *
 * Example:
 * [cursorObject] call bangalore_bangalore_fnc_getSection
 *
 * Public: No
 */

params ["_charge"];

if (isNull _charge) exitWith {[]};

private _index = GVAR(sections) findIf {(_x select SECTION_OBJECT) isEqualTo _charge};

if (_index == -1) exitWith {[]};

GVAR(sections) select _index
