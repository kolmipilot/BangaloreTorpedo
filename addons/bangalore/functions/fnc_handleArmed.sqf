#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Takes over the link of a placed charge, after ACE replaced it with an armed one. Server only.
 *
 * Arguments:
 * 0: Armed charge <OBJECT>
 * 1: Position world <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject, getPosWorld cursorObject] call bangalore_bangalore_fnc_handleArmed
 *
 * Public: No
 */

params ["_explosive", "_position"];

private _nearest = [];
private _nearestDistance = 0.5;

{
    private _object = _x select SECTION_OBJECT;
    private _distance = (_x select SECTION_POS) distance _position;

    if (_distance < _nearestDistance && {isNull _object || {_object isKindOf QGVAR(Bangalore_Place)}}) then {
        _nearest = _x;
        _nearestDistance = _distance;
    };
} forEach GVAR(sections);

if (_nearest isEqualTo []) exitWith {};

_nearest set [SECTION_OBJECT, _explosive];
publicVariable QGVAR(sections);

// ACE always places charges level, restore how the section was lying
[QGVAR(orient), [_explosive, _nearest select SECTION_POS, _nearest select SECTION_DIR, _nearest select SECTION_UP]] call CBA_fnc_globalEvent;
