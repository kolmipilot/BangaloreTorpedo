#define COMPONENT bangalore
#define COMPONENT_BEAUTIFIED Bangalore
#include "..\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#ifdef DEBUG_ENABLED_BANGALORE
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_BANGALORE
    #define DEBUG_SETTINGS DEBUG_SETTINGS_BANGALORE
#endif

#include "..\main\script_macros.hpp"


#define WIRE_CLASS "Land_MetalWire_F"

// GVAR(sections) - one entry per linked charge: [id, object, position (world), vector dir, vector up, id at front, id at rear]
// It is owned by the server and broadcast on change. Vector dir points from the front to the rear connector.
#define SECTION_OBJECT 1
#define SECTION_POS 2
#define SECTION_DIR 3
#define SECTION_UP 4
#define SECTION_FRONT 5
#define SECTION_REAR 6
#define NO_SECTION -1

#define POINT_FRONT "connect_front"
#define POINT_REAR "connect_rear"

// Distances in the model, from its origin. The front spigot slides into the rear sleeve of the previous section
#define CONNECTOR_OFFSET 1.451
// Arms of a V cross inside their front spigots
#define V_OFFSET 1.519
#define SECTION_CLEARANCE 0.04
#define MAX_PITCH 45
#define LINK_TIME 4
