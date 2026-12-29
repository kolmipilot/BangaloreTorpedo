#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns all sections physically connected to the given one, including itself. A missing section breaks the connection.
 *
 * Arguments:
 * 0: Section ID <NUMBER>
 *
 * Return Value:
 * Registry entries <ARRAY>
 *
 * Example:
 * [0] call bangalore_bangalore_fnc_getChain
 *
 * Public: No
 */

params ["_id"];

private _chain = [];
private _visited = [];
private _queue = [_id];

while {_queue isNotEqualTo []} do {
    private _current = _queue deleteAt 0;

    if (_current != NO_SECTION && {!(_current in _visited)}) then {
        _visited pushBack _current;

        private _index = GVAR(sections) findIf {(_x select 0) == _current};

        if (_index != -1) then {
            private _section = GVAR(sections) select _index;

            // The starting section may have just exploded, so its object is allowed to be null
            if (_current == _id || {!isNull (_section select SECTION_OBJECT)}) then {
                _chain pushBack _section;
                _queue append [_section select SECTION_FRONT, _section select SECTION_REAR];
            };
        };
    };
};

_chain
