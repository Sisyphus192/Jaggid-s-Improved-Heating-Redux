# Jaggid's Improved Heating - Redux

A maintenance fork of [**Jaggid's Improved Heating**](https://steamcommunity.com/sharedfiles/filedetails/?id=2971037707) for *Stranded: Alien Dawn*, published with the original author's permission.

The mod tunes 12 vanilla heating, cooking, and lighting buildings — fireplaces, stoves, campfires, wall torches, electric heater, electric fan, air conditioner, and the two cookstoves — to radiate larger heat zones and (for cookstoves) actually radiate heat at all. It also adds a "Heating" sub-menu, switches Fireplaces to wood instead of sticks, and adds a chopping recipe to convert one Wood into 25 Sticks in a single task.

## Why this fork exists

The original mod has not been updated since 2023-11-16. Two small descriptions read poorly in-game:

1. The Electric Fan tooltip says *"Decreases the temperature in 0 m radius"* — a placeholder that never got the actual radius filled in.
2. The two cookstoves don't mention their heat-radiation feature in their tooltips, even though the mod page advertises it. Players (per the Workshop comments) have hit this confusion: "my cookstove isnt making heat" turned out to mean they couldn't see in-game that it was working.

Jaggid has authorized publishing a maintained fork rather than letting these stay broken.

All gameplay tuning, building stats, and design are Jaggid Edje's. This fork fixes the two description bugs above and (since `1.08-086`) ships the same gameplay changes via a composition-safe architecture so it stops fighting other mods that touch the same buildings — see [`CHANGELOG.md`](CHANGELOG.md) for the per-version list.

## Installation

1. Subscribe via Steam Workshop, **or** clone this repo into:
   ```
   %APPDATA%\Stranded - Alien Dawn\Mods\Jaggid's Improved Heating - Redux\
   ```
   (Windows path; on Linux/Proton, `~/.steam/steam/steamapps/compatdata/1324130/pfx/drive_c/users/steamuser/AppData/Roaming/Stranded - Alien Dawn/Mods/`.)
2. Enable **Jaggid's Improved Heating - Redux** in the in-game Mod Manager.

### Required dependency

- **[SAD_CommonLib](https://steamcommunity.com/sharedfiles/filedetails/?id=3115193939)** (Steam Workshop). Provides the `ModItemChangeProp` and `AddBuildingComponent` helpers this mod uses to compose with vanilla and other mods. The Mod Manager will warn if it's missing.

## Compatibility notes

- **Composition-safe** (since `1.08-086`). The mod ships its gameplay tweaks as `ModItemChangeProp` entries that touch only the properties it actually wants to change (heat radiation, fuel type, campfire cost / refuel timing, sub-menu placement), and uses SAD_CommonLib's `AddBuildingComponent` to attach the cookstove heat component. Other mods touching the same buildings via `AppendClass` or their own `ModItemChangeProp` entries should compose cleanly — load order no longer flips the outcome the way the original `UndefineClass` + `DefineClass` pattern did.
- **Achievements.** Subscribers playing this mod still earn Steam achievements normally.

## Credits

- **Jaggid Edje** — original mod, all gameplay/content design.
- **Sisyphus192** — bug fixes and maintenance for this fork.
- **injto4ka and the SAD modding community** — [SAD_CommonLib](https://gitlab.com/injto4ka/sad_commonlib), which provides the `ModItemChangeProp` / `AddBuildingComponent` composition primitives this fork now relies on.

## License

Code and assets remain under the original author's terms. This fork is published with explicit permission from Jaggid Edje. Do not redistribute outside of these terms without contacting the original author.
