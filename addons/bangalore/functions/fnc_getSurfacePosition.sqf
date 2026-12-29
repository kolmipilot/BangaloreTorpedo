#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns the position of a connector lying on the surface below or slightly above the given position.
 *
 * Arguments:
 * 0: Position ASL <ARRAY>
 *
 * Return Value:
 * Position ASL <ARRAY>
 *
 * Example:
 * [getPosASL player] call bangalore_bangalore_fnc_getSurfacePosition
 *
 * Public: No
 */

params ["_position"];

// Lie on terrain, roads and floors, but not on top of obstacles or other charges
private _surfaces = lineIntersectsSurfaces [_position vectorAdd [0, 0, 2], _position vectorAdd [0, 0, -4], objNull, objNull, true, 10, "GEOM", "NONE"];
private _index = _surfaces findIf {
    private _object = _x select 2;
    isNull _object || {_object isKindOf "House" && {!(_object isKindOf "Wall_F")}}
};
private _height = if (_index == -1) then {
    getTerrainHeightASL _position
} else {
    _surfaces select _index select 0 select 2
};

[_position select 0, _position select 1, _height + SECTION_CLEARANCE]
