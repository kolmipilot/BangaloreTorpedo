#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#include "initSettings.inc.sqf"

// Keep the value received from the server when joining in progress
if (isNil QGVAR(sections)) then {GVAR(sections) = []};
GVAR(nextId) = 0;

ADDON = true;
