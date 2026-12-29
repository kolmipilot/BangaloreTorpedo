#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds connector actions to nearby armed charges while the interaction menu is open.
 *
 * Arguments:
 * 0: Interact menu type (0 - World, 1 - Self) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [0] call bangalore_bangalore_fnc_interactEH
 *
 * Public: No
 */

params ["_interactionType"];

if (
    _interactionType != 0
    || {!isNull objectParent ACE_player}
    || {!([ACE_player, QGVAR(Bangalore_Mag)] call ACEFUNC(common,hasMagazine))}
) exitWith {};

[{
    params ["_args", "_pfhID"];
    _args params ["_helpers", "_handled"];

    if (!ACEGVAR(interact_menu,keyDown)) exitWith {
        _pfhID call CBA_fnc_removePerFrameHandler;
        deleteVehicle _helpers;
    };

    {
        if (typeOf _x == QGVAR(Bangalore_Ammo) && {isNull attachedTo _x} && {!(_x in _handled)}) then {
            private _charge = _x;
            _handled pushBack _charge;

            {
                _x params ["_class", "_point"];

                private _helper = _class createVehicleLocal [0, 0, 0];
                _helper attachTo [_charge, _charge selectionPosition _point];
                _helper setVariable [QGVAR(charge), _charge];
                _helpers pushBack _helper;
            } forEach [[QGVAR(Helper_Rear), POINT_REAR], [QGVAR(Helper_Front), POINT_FRONT]];
        };
    } forEach (nearestMines [ACE_player, [], 10, false, false]);
}, 0.25, [[], []]] call CBA_fnc_addPerFrameHandler;
