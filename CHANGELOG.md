# Changelog

## v1.0.2 - 2026-12-19

Follow-up compatibility fix for redscript 0.5.32 (missed class-handle ref on the radial wheel wrapper).

- Added explicit `ref<CyclableRadialSlot>` to the `RadialWheelController.GetValidItemsForMiscSlot` wrapper parameter. `CyclableRadialSlot` is a class; redscript 0.5.32 rejected the bare type (`INVALID_TYPE`) and did not bind `cyclableSlot` (`UNRESOLVED_REF`), causing the wrapper signature to fail.
- No gameplay, save-format, or Mod Settings changes. Verified with redscript 0.5.32 (0 errors) and strict redscript-cli / scc 1.0.5 (0 warnings, 0 errors).
- Compatible with both redscript 0.5.32 (NexusMods build) and redscript 1.0.5 (GitHub build).

## v1.0.1 - 2026-12-19

Compatibility fix for redscript 0.5.32, the build currently published on NexusMods.

- Removed the explicit `: Int32` storage annotation from `CleanWheelItemCategory`; redscript 0.5.32 rejects enum storage annotations (`SYNTAX_ERR`), while the default storage is equivalent.
- Added explicit `ref<...>` annotations to all class-handle parameters and locals. redscript 0.5.32 rejects bare class names in type annotations (`INVALID_TYPE`) and does not bind those parameters/locals, causing cascading `UNRESOLVED_REF` errors; redscript 1.0.x treats bare class names as strong references.
- Removed the redundant `private` visibility qualifier on the `RadialWheelController.GetValidItemsForMiscSlot` wrapper so it cleanly inherits the target method visibility in both 0.5.32 and 1.0.x.
- No gameplay, save-format, or Mod Settings changes. Verified with redscript 0.5.32 and strict redscript-cli / scc 1.0.5 (0 warnings, 0 errors).
- Source-verified compatible with HUD Painter 1.4.1 (no overlapping hooks or classes).

## v1.0.0 - 2026-12-16

Initial release.

- Hide selected grenade families and gadget/healing cyberware from the native weapon wheel and quick slots with 15 live Mod Settings toggles.
- Virtualized RB / DPAD_UP hotkey fallback keeps equipped slots valid without editing stored hotkey bindings or inventory.
- No custom HUD, no replaced game methods, save-safe and uninstall-safe.
