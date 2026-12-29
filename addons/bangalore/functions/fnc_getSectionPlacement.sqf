#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Calculates where a section lies when its front connector is at the given position. The section follows the surface.
 *
 * Arguments:
 * 0: Front connector position ASL <ARRAY>
 * 1: Heading from the front to the rear connector <NUMBER>
 *
 * Return Value:
 * Center position ASL, vector dir and vector up, empty if the surface is too steep <ARRAY>
 *
 * Example:
 * [getPosASL player, 90] call bangalore_bangalore_fnc_getSectionPlacement
 *
 * Public: No
 */

params ["_front", "_heading"];

private _rear = _front vectorAdd [SECTION_LENGTH * sin _heading, SECTION_LENGTH * cos _heading, 0];

// Lie on terrain, roads and floors, but not on top of obstacles or other charges
private _surfaces = lineIntersectsSurfaces [_rear vectorAdd [0, 0, 2], _rear vectorAdd [0, 0, -4], objNull, objNull, true, 10, "GEOM", "NONE"];
private _index = _surfaces findIf {
    private _object = _x select 2;
    isNull _object || {_object isKindOf "House" && {!(_object isKindOf "Wall_F")}}
};
private _surfaceHeight = if (_index == -1) then {
    getTerrainHeightASL _rear
} else {
    _surfaces select _index select 0 select 2
};

_rear set [2, _surfaceHeight + SECTION_CLEARANCE];

private _dir = _front vectorFromTo _rear;

if (abs asin (_dir select 2) > MAX_PITCH) exitWith {[]};

private _side = _dir vectorCrossProduct [0, 0, 1];

[
    _front vectorAdd (_dir vectorMultiply (SECTION_LENGTH / 2)),
    _dir,
    vectorNormalized (_side vectorCrossProduct _dir)
]
