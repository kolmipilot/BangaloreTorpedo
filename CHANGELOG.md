# Changelog

## 1.1.0

### Added
- Bangalore sections can be connected into one long charge. Use the ACE interaction on the **rear connector** of a placed charge.
- **V formation**: a second arm can be attached to the **front connector** (left or right) to clear a wider lane. Both arms can be extended from the rear.
- One trigger on any section detonates all connected sections. The other sections do not need their own trigger.
- Sections can also be attached to a charge that is already armed.
- Settings: `Maximum Connected Sections` (default 10) and `V Formation Angle` (default 60°).
- Polish translation of the new texts.

### Changed
- Obstacles are now destroyed when the charge explodes, not when the trigger is pressed, and also when something other than an ACE trigger sets the charge off. This is handled by the server.
- `Destroy Additional Objects` is enabled by default and covers barbed wire and ACE concertina wire.
- Model: origin moved to the center of the charge, geometry aligned with the visual model, connector memory points added.
