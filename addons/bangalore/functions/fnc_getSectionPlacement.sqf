#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Calculates where a section lies when it is joined to another one at the given position. The section follows the surface.
 *
 * Arguments:
 * 0: Joint position ASL <ARRAY>
 * 1: Heading from the front to the rear connector <NUMBER>
 * 2: Distance from the joint to the center of the section <NUMBER>
 *
 * Return Value:
 * Center position ASL, vector dir and vector up, empty if the surface is too steep <ARRAY>
 *
 * Example:
 * [getPosASL player, 90, 1.451] call bangalore_bangalore_fnc_getSectionPlacement
 *
 * Public: No
 */

params ["_front", "_heading", "_offset"];

private _reach = _offset + CONNECTOR_OFFSET;

// Section is rigid: rest it on the highest bump between the joint and its rear end, so it does not sink into the ground
private _slope = selectMax ([0.25, 0.5, 0.75, 1] apply {
    private _distance = _reach * _x;
    private _surface = [_front vectorAdd [_distance * sin _heading, _distance * cos _heading, 0]] call FUNC(getSurfacePosition);
    ((_surface select 2) - (_front select 2)) / _distance
});
private _dir = vectorNormalized [sin _heading, cos _heading, _slope];

if (abs asin (_dir select 2) > MAX_PITCH) exitWith {[]};

private _side = _dir vectorCrossProduct [0, 0, 1];

[
    _front vectorAdd (_dir vectorMultiply _offset),
    _dir,
    vectorNormalized (_side vectorCrossProduct _dir)
]
