#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Shows the progress bar, takes a charge from the unit and asks the server to attach it.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Charge or connector helper <OBJECT>
 * 2: Connector, "connect_front" or "connect_rear" <STRING>
 * 3: Side of the new V arm: 1 left, -1 right, 0 straight extension <NUMBER>
 * 4: Push the charge forward instead of extending it to the rear <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, cursorObject, "connect_rear", 0] call bangalore_bangalore_fnc_linkAction
 *
 * Public: No
 */

params ["_unit", "_target", "_point", "_side", ["_push", false]];

// Helpers are deleted when the interaction menu closes, so work on the charge itself
private _charge = _target getVariable [QGVAR(charge), _target];

[_unit, "PutDown"] call ACEFUNC(common,doGesture);

[
    LINK_TIME,
    [_unit, _charge, _point, _side, _push],
    {
        (_this select 0) params ["_unit", "_charge", "_point", "_side", "_push"];

        if !([_unit, _charge, _point, _push] call FUNC(canLink)) exitWith {};

        [_unit, QGVAR(Bangalore_Mag)] call ACEFUNC(common,adjustMagazineAmmo);

        // Server may not know the current position of a freshly placed charge yet, so send it along
        [QGVAR(link), [
            _unit, _charge, _point, _side,
            getPosWorld _charge,
            _charge modelToWorldWorld (_charge selectionPosition POINT_FRONT),
            _charge modelToWorldWorld (_charge selectionPosition POINT_REAR),
            _push
        ]] call CBA_fnc_serverEvent;
    },
    {},
    LLSTRING(connecting),
    {
        (_this select 0) params ["_unit", "_charge", "_point", "", "_push"];
        [_unit, _charge, _point, _push] call FUNC(canLink)
    },
    ["isNotSwimming"]
] call ACEFUNC(common,progressBar);
