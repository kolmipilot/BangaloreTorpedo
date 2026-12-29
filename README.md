# Bangalore Torpedo – Arma 3 Mod

A lightweight Arma 3 mod that adds a functional Bangalore Torpedo for breaching field obstacles such as barbed wire, concertina, light barricades, and similar obstructions. The mod provides a dedicated explosive device and simple gameplay interactions to clear lanes through defenses during assaults.

Sketchfab model used as a reference/resource:
- https://sketchfab.com/3d-models/bangalore-0c32e65969c74a24b08532a74cdd8814

## Features
- Bangalore Torpedo explosive made with ace explosives framework.
- Scripted ability to destroy walls, placed from eden or map objects.
- Sections can be connected into one long charge, or into a V formation that clears a wider lane. One trigger detonates all of them.
- Ability to add additionals objects to be destroyed. Can be configured in addon settings.

## Usage
- Bangalore Torpedo is placed in ace arsenal in explosives tab.
- Place the first charge with ACE. Its **rear connector** is the end closest to you, unless you rotated it with the scroll wheel.
- **Longer charge:** carry another Bangalore Torpedo and use the ACE interaction on the rear connector. Repeat on the last section to go further.
  - `Attach section (push forward)` inserts the section at your end and slides the whole charge forward by its length. You stay where you are.
  - `Attach section (extend to the rear)` leaves the charge in place and adds the section behind it. This is the only option for the arms of a V.
- **V formation:** use the ACE interaction on the front connector of the first charge, `Attach V arm (left)` or `(right)`. Each arm can be extended from its rear connector.
- Attach a trigger to any one of the connected sections. All of them detonate together.
- The maximum number of sections and the V angle can be changed in the addon settings.

Notes:
- The blast also sets off mines. In tests every mine up to 9 m from the charge exploded, mines at 15 m did not. Keep your distance.
- Effectiveness is optimized for common fortifications like barbed wire, light barricades, and concrete walls.

## Dependencies
- CBA_A3
- ACE3

## Multiplayer
- Works in SP and MP.

## Known Limitations
- Terrain and object collision can affect perfect lane clearing. For best results, align the torpedo parallel to the obstacle base.
- Some custom fortification objects from third-party mods may use non-standard class and could require additional configuration.
- Charge may collide with some objects non properly basen on its size.

## Attribution
- Model reference: Bangalore – Sketchfab
  https://sketchfab.com/3d-models/bangalore-0c32e65969c74a24b08532a74cdd8814
- See LICENSE for the mod’s licensing details.

## Contributing
- Pull requests for balance tweaks, new obstacle compatibility, or localization are welcome.
- Please follow the Ace coding guideline.

## Bug Reports
- Provide repro steps, RPT logs, and a short mission (if possible) demonstrating the issue.
- Specify game version, mod list, and whether the issue occurs on dedicated servers.
