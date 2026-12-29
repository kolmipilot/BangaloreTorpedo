# Changelog

## 1.1.0

### Added
- Bangalore sections can be connected into one long charge. Use the ACE interaction on the **rear connector** of a placed charge.
  - `Push forward`: the new section goes in at your end and the whole charge slides forward by one section, so you can feed it under an obstacle from cover. Not available for a V formation.
  - `Extend to the rear`: the charge stays where it is and the new section is added behind it.
- **V formation**: a second arm can be attached to the **front connector** (left or right) to clear a wider lane. Both arms can be extended from the rear.
- One trigger on any section detonates all connected sections. The other sections do not need their own trigger.
- Sections can also be attached to a charge that is already armed.
- Settings: `Maximum Connected Sections` (default 10) and `V Formation Angle` (default 60°).
- Polish translation of the new texts.

### Changed
- Obstacles are now destroyed when the charge explodes, not when the trigger is pressed, and also when something other than an ACE trigger sets the charge off. This is handled by the server.
- `Destroy Additional Objects` is enabled by default and covers barbed wire and ACE concertina wire.
- Model: the front end is now a spigot that slides into the rear sleeve of the previous section, so there is no visible gap between connected sections. The arms of a V join in a closed elbow.
- Model: origin centered between the connectors, geometry aligned with the visual model, connector memory points added, hidden faces removed.
- Connected sections follow the ground and rest on bumps instead of sinking into them.

### Fixed
- Ambient occlusion and roughness textures were squeezed to 75% of their width by a faulty conversion.
- The material had no shader, so the normal and metallic maps were not used. It is now a proper Super shader material.
- Markings on the pipe were stretched and had visible rectangular edges.
