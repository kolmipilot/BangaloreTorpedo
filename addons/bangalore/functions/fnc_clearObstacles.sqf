#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Destroys obstacles around an exploded section. Server only.
 *
 * Arguments:
 * 0: Position ASL <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [getPosASL player] call bangalore_bangalore_fnc_clearObstacles
 *
 * Public: No
 */

params ["_position"];

_position = ASLToAGL _position;

private _additionalObjects = [[], GETMVAR(GVAR(availAdditionObjects),[])] select GVAR(DestroyObjects);

{
    if (_x isKindOf "Wall_F" || {typeOf _x in _additionalObjects}) then {
        _x setDamage [1, true];
        deleteVehicle _x;
    };
} forEach (nearestObjects [_position, [], GVAR(ChargeRange)]);

{
    _x setDamage [1, true];
    deleteVehicle _x;
} forEach (nearestTerrainObjects [_position, ["FENCE", "WALL"], GVAR(ChargeRange)]);
