#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Reports an explosion of a charge to the server, no matter what caused it.
 *
 * Arguments:
 * 0: Charge <OBJECT>
 * 1: Position ASL <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * _this call bangalore_bangalore_fnc_handleExplode
 *
 * Public: No
 */

params ["_explosive", "_position"];

// Event handler is added on every machine, only the owner reports
if (!local _explosive) exitWith {};

private _section = [_explosive] call FUNC(getSection);
private _id = _section param [0, NO_SECTION];

[QGVAR(exploded), [_id, _position, getShotParents _explosive]] call CBA_fnc_serverEvent;
