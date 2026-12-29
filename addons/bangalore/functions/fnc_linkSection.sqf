#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Attaches a new section to a connector of a placed charge. Server only.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Charge <OBJECT>
 * 2: Connector, "connect_front" or "connect_rear" <STRING>
 * 3: Side of the new V arm: 1 left, -1 right, 0 straight extension <NUMBER>
 * 4: Position of the charge, world <ARRAY>
 * 5: Position of its front connector, world <ARRAY>
 * 6: Position of its rear connector, world <ARRAY>
 * 7: Push the charge forward instead of extending it to the rear <BOOL> (default: false)
 *
 * Return Value:
 * New section <OBJECT>
 *
 * Example:
 * [player, charge1, "connect_rear", 0, getPosWorld charge1, [0, 1.5, 0], [0, -1.5, 0]] call bangalore_bangalore_fnc_linkSection
 *
 * Public: No
 */

params ["_unit", "_charge", "_point", "_side", "_position", "_front", "_rear", ["_push", false]];

private _fnc_refuse = {
    [QGVAR(linkFailed), [_unit], _unit] call CBA_fnc_targetEvent;
    objNull
};

// Charge may have been removed in the meantime
if (isNull _charge) exitWith _fnc_refuse;

call FUNC(pruneSections);

private _section = [_charge] call FUNC(getSection);
private _isNew = _section isEqualTo [];

if (_isNew) then {
    // ACE places charges level, lay the first one on the slope or the first joint would be bent open
    private _frontSurface = [_front] call FUNC(getSurfacePosition);
    private _rearSurface = [_rear] call FUNC(getSurfacePosition);

    if (abs asin ((_frontSurface vectorFromTo _rearSurface) select 2) <= MAX_PITCH) then {
        _front = _frontSurface;
        _rear = _rearSurface;
        _position = (_front vectorAdd _rear) vectorMultiply 0.5;

        // Do not sink into a bump below the charge
        private _lift = selectMax ([0, 0.25, 0.5, 0.75] apply {
            private _point = vectorLinearConversion [0, 1, _x, _front, _rear];
            (([_point] call FUNC(getSurfacePosition)) select 2) - (_point select 2)
        });
        _position = _position vectorAdd [0, 0, _lift];
    };

    private _dir = _front vectorFromTo _rear;
    private _up = vectorNormalized ((_dir vectorCrossProduct [0, 0, 1]) vectorCrossProduct _dir);
    _section = [GVAR(nextId), _charge, _position, _dir, _up, NO_SECTION, NO_SECTION];
};

private _isRear = _point == POINT_REAR;
private _slot = [SECTION_FRONT, SECTION_REAR] select _isRear;

private _chain = [[_section select 0] call FUNC(getChain), [_section]] select _isNew;

// Someone else was faster, or the chain is at its limit
if (
    (_section select _slot) != NO_SECTION
    || {count _chain >= GVAR(MaxSections)}
    || {_push && {!_isRear || {[_chain] call FUNC(isV)}}}
) exitWith _fnc_refuse;

private _dir = _section select SECTION_DIR;
private _offset = [V_OFFSET, CONNECTOR_OFFSET] select _isRear;
private _joint = (_section select SECTION_POS) vectorAdd (_dir vectorMultiply (_offset * ([-1, 1] select _isRear)));
// Looking from the operator's side (rear) to the front, a positive angle moves the rear of the new arm to the left
private _heading = (_dir select 0) atan2 (_dir select 1) + _side * GVAR(VAngle);
// Sections from the connector to the front end, they are moved when the charge is pushed forward
private _line = [];
private _placement = if (_push) then {
    private _current = _section;

    while {_current isNotEqualTo []} do {
        _line pushBack _current;
        private _next = _current select SECTION_FRONT;
        private _index = _chain findIf {(_x select 0) == _next};
        _current = if (_index == -1) then {[]} else {_chain select _index};
    };

    [_line select -1] call FUNC(getPushPlacement)
} else {
    [_joint, _heading, _offset] call FUNC(getSectionPlacement)
};

if (_placement isEqualTo []) exitWith _fnc_refuse;
_placement params ["_newPos", "_newDir", "_newUp"];

if (_isNew) then {
    GVAR(nextId) = GVAR(nextId) + 1;
    GVAR(sections) pushBack _section;
};

// New section takes the place of the last one, every other section takes the place of the one in front of it
if (_push) then {
    private _slots = _line apply {[_x select SECTION_POS, _x select SECTION_DIR, _x select SECTION_UP]};
    _slots pushBack _placement;

    {
        (_slots select (_forEachIndex + 1)) params ["_pos", "_vectorDir", "_vectorUp"];
        _x set [SECTION_POS, _pos];
        _x set [SECTION_DIR, _vectorDir];
        _x set [SECTION_UP, _vectorUp];
        [QGVAR(orient), [_x select SECTION_OBJECT, _pos, _vectorDir, _vectorUp]] call CBA_fnc_globalEvent;
    } forEach _line;

    (_slots select 0) params ["_pos", "_vectorDir", "_vectorUp"];
    _newPos = _pos;
    _newDir = _vectorDir;
    _newUp = _vectorUp;
};

private _object = createVehicle [QGVAR(Bangalore_Place), ASLToATL _newPos, [], 0, "CAN_COLLIDE"];

// Connected sections touch each other, physics would push them apart
{
    if (_x isKindOf QGVAR(Bangalore_Place)) then {_x enableSimulationGlobal false};
} forEach [_object, _charge];

_object setVectorDirAndUp [_newDir, _newUp];
_object setPosWorld _newPos;

// Physics may have moved the first charge since the unit started, put it where the new section expects it
if (_isNew && {!_push}) then {
    [QGVAR(orient), [_charge, _section select SECTION_POS, _dir, _section select SECTION_UP]] call CBA_fnc_globalEvent;
};

// Needed by ACE to select a trigger or pick the charge up
_object setVariable [QACEGVAR(explosives,class), QGVAR(Bangalore_Mag), true];
_object setVariable [QACEGVAR(explosives,direction), getDir _object + 180, true];

private _id = GVAR(nextId);
GVAR(nextId) = _id + 1;
_section set [_slot, _id];

// New section is always connected with its front, so it can be extended further from the rear
GVAR(sections) pushBack [_id, _object, _newPos, _newDir, _newUp, _section select 0, NO_SECTION];
publicVariable QGVAR(sections);

_object
