#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Detonates every section connected to the one that exploded. Server only.
 *
 * Arguments:
 * 0: Section ID <NUMBER>
 * 1: Shot parents <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [0, [objNull, player]] call bangalore_bangalore_fnc_detonateChain
 *
 * Public: No
 */

params ["_id", "_shotParents"];

private _chain = [_id] call FUNC(getChain);

if (_chain isEqualTo []) exitWith {};

// Remove first, explosions of the other sections are reported too
GVAR(sections) = GVAR(sections) - _chain;
publicVariable QGVAR(sections);

{
    _x params ["_sectionId", "_object", "_position", "_dir", "_up"];

    if (_sectionId != _id && {!isNull _object}) then {
        // Sections without own trigger have to be replaced with live ammo
        if (_object isKindOf QGVAR(Bangalore_Place)) then {
            deleteVehicle _object;
            _object = createVehicle [QGVAR(Bangalore_Ammo), [0, 0, 0], [], 0, "CAN_COLLIDE"];
            _object setVectorDirAndUp [_dir vectorMultiply -1, _up]; // Models of CfgAmmo are turned around by the engine
            _object setPosWorld _position;
        };

        _object setShotParents _shotParents;
        [QACEGVAR(common,triggerAmmo), _object, _object] call CBA_fnc_targetEvent;
    };
} forEach _chain;
