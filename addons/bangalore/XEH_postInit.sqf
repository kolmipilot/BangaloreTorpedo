#include "script_component.hpp"

// ACE replaced a placed charge with an armed one
[QACEGVAR(explosives,place), {
    params ["_explosive"];

    if (local _explosive && {typeOf _explosive == QGVAR(Bangalore_Ammo)} && {isNull attachedTo _explosive}) then {
        [QGVAR(armed), [_explosive, getPosWorld _explosive]] call CBA_fnc_serverEvent;
    };
}] call CBA_fnc_addEventHandler;

[QGVAR(orient), {
    params ["_charge", "_position", "_dir", "_up"];

    // Models of CfgAmmo are turned around by the engine
    if (typeOf _charge == QGVAR(Bangalore_Ammo)) then {
        _dir = _dir vectorMultiply -1;
    };

    _charge setVectorDirAndUp [_dir, _up];

    if (local _charge) then {
        _charge setPosWorld _position;
    };
}] call CBA_fnc_addEventHandler;

if (isServer) then {
    [QGVAR(link), LINKFUNC(linkSection)] call CBA_fnc_addEventHandler;
    [QGVAR(armed), LINKFUNC(handleArmed)] call CBA_fnc_addEventHandler;
    [QGVAR(exploded), {
        params ["_id", "_position", "_shotParents"];

        [_position] call FUNC(clearObstacles);
        [_id, _shotParents] call FUNC(detonateChain);
    }] call CBA_fnc_addEventHandler;
};

if (!hasInterface) exitWith {};

// Section could not be attached, return it to the unit
[QGVAR(linkFailed), {
    params ["_unit"];

    [_unit, QGVAR(Bangalore_Mag)] call ACEFUNC(common,addToInventory);
    [LLSTRING(connect_failed)] call ACEFUNC(common,displayTextStructured);
}] call CBA_fnc_addEventHandler;

["ace_interactMenuOpened", LINKFUNC(interactEH)] call CBA_fnc_addEventHandler;
