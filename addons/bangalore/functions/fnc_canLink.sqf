#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks if another section can be attached to a connector of a placed charge.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Charge or connector helper <OBJECT>
 * 2: Connector, "connect_front" or "connect_rear" <STRING>
 * 3: Push the charge forward, not possible for a V formation <BOOL> (default: false)
 *
 * Return Value:
 * Can be attached <BOOL>
 *
 * Example:
 * [player, cursorObject, "connect_rear"] call bangalore_bangalore_fnc_canLink
 *
 * Public: No
 */

params ["_unit", "_target", "_point", ["_push", false]];

private _charge = _target getVariable [QGVAR(charge), _target];

if (
    isNull _charge
    || {GVAR(MaxSections) < 2}
    || {!isNull attachedTo _charge}
    || {!([_unit, QGVAR(Bangalore_Mag)] call ACEFUNC(common,hasMagazine))}
) exitWith {false};

private _section = [_charge] call FUNC(getSection);

// Not linked to anything yet, both connectors are free
if (_section isEqualTo []) exitWith {true};

private _neighbour = _section select ([SECTION_FRONT, SECTION_REAR] select (_point == POINT_REAR));

// Neighbour could have been picked up or defused, the connector is free again in that case
private _isFree = _neighbour == NO_SECTION || {
    private _index = GVAR(sections) findIf {(_x select 0) == _neighbour};
    _index == -1 || {isNull (GVAR(sections) select _index select SECTION_OBJECT)}
};

private _chain = [_section select 0] call FUNC(getChain);

_isFree
&& {count _chain < GVAR(MaxSections)}
&& {!_push || {!([_chain] call FUNC(isV))}}
