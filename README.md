# Clean Wheel

Clean Wheel hides selected grenades and gadget/healing cyberware from Cyberpunk 2077's native weapon wheel and quick slots. You choose what to hide in Mod Settings; hidden items stop appearing in the wheel and quick-slot cycle. Hidden items stay in your inventory and stash, installed cyberware stays installed, and no custom HUD or overlays are added.

Tested on Cyberpunk 2077 2.51. Compatible with redscript 0.5.32 (the build currently published on NexusMods) and redscript 1.0.5 (GitHub).

NexusMods page: https://www.nexusmods.com/cyberpunk2077/mods/41515

## What it does

- Filters the active weapon wheel and the legacy quick-slot wheel so hidden items disappear cleanly from the RB and DPAD_UP pools.
- Hides every tier and rarity of a family with a single toggle, because classification reads the item's TweakDB record fields (`itemType`, family tags, `friendlyName`, `cyberwareType`) that tier records inherit.
- Keeps the vanilla look and feel. There are no popups, badges, overlays or custom windows, only standard Mod Settings toggles.
- Applies changes live. Accepting a toggle in Mod Settings refreshes the HUD and wheel without reloading.

## Mod Settings toggles

Find them under **Clean Wheel** in Mod Settings. The master switch is on by default, and every hide toggle starts off so the vanilla wheel is unchanged until you configure it.

**General**

- Enable Clean Wheel (master switch)

**Grenades**

- Hide Frag Grenades
- Hide Flashbang Grenades
- Hide EMP Grenades
- Hide Biohazard Grenades
- Hide Incendiary Grenades
- Hide Smoke Grenades
- Hide Recon Grenades
- Hide Laser (GASH) Grenades
- Hide Ozob's Nose
- Hide Other / Modded Grenades

**Gadget Cyberware**

- Hide Optical Camo
- Hide Projectile Launch System
- Hide Blood Pump
- Hide Other / Modded Gadget Cyberware

## What happens to the equipped slot

If the item currently bound to RB or DPAD_UP is hidden, Clean Wheel resolves that slot to the first visible valid item in the same slot pool. If no visible item remains, the slot shows the native empty state. The stored hotkey binding is never edited, so turning the toggle back off restores your original item.

This covers the HUD icon, the weapon wheel, and actual gadget/healing activation, so hiding a bound item cannot freeze the wheel or leave it pointing at something hidden.

## Requirements

- [RED4ext](https://github.com/WopsS/RED4ext/releases)
- [redscript](https://github.com/jac3km4/redscript/releases) 0.5.32 or newer (both the NexusMods 0.5.32 build and GitHub 1.0.5 are supported)
- [ArchiveXL](https://github.com/psiberx/cp2077-archive-xl/releases)
- [Mod Settings](https://github.com/jackhumbert/mod_settings/releases)

Use versions compatible with game patch 2.51. TweakXL and Codeware are not required.

## Install

1. Install RED4ext, redscript, ArchiveXL, and Mod Settings.
2. Extract `CleanWheel-v1.0.2.zip` into your Cyberpunk 2077 game folder (the folder that contains `bin`, `r6`, and `engine`). The archive contains only `r6\scripts\CleanWheel\CleanWheelSettings.reds` and `r6\scripts\CleanWheel\CleanWheelHooks.reds`.

The toggles appear under **Mod Settings -> Clean Wheel**.

## Save safety

- No inventory changes: items are never removed, moved, sold, or unequipped.
- No saved state: Clean Wheel's fields are runtime-only, and its toggles live in Mod Settings' config, not in your save.
- No replaced game methods: the mod only wraps returned wheel/hotkey data and never rewrites hotkey bindings.
- Safe to remove at any time. Removing the mod returns the vanilla wheel immediately.

## Compatibility

- **HUD Painter 1.4.1**: compatible; source-verified with no overlapping hooks. HUD Painter only modifies HUD/menu colour controllers and does not touch the wheel, quick-slot, hotkey or equipment methods Clean Wheel hooks.
- **Cyberware-EX**: compatible by design. Clean Wheel does not touch any method Cyberware-EX replaces or wraps.
- **Weapon Wheel Extended / GTA-Style Weapon Wheel**: both are closed source, so their exact hooks are not verified. Vanilla RB/DPAD slots and the hotkey HUD remain filtered. If Weapon Wheel Extended adds custom pages outside the vanilla slot pool, check those pages in game with your toggles.
- **Instant Weapon Wheel**: compatible. It only changes input timing XML.
- **Cyberarm Cycle**: outdated for 2.5+ and not recommended alongside Clean Wheel.
- **Custom / modded grenades and gadget cyberware**: items based on vanilla family presets inherit their family tags and follow that family toggle. Unmatched or custom records can be hidden with the Other / Modded catch-all toggles.

## Source

Source and issue tracker: https://github.com/nekiklokan/CP2077-Clean-Wheel

---
This mod is completely free and open-source. If you enjoy it and feel like buying me a coffee, you can optionally tip on [Ko-fi](https://ko-fi.com/neck0l) — zero pressure.
