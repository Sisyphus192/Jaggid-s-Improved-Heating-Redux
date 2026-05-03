# Jaggid's Improved Heating - Redux

A maintenance fork of [**Jaggid's Improved Heating**](https://steamcommunity.com/sharedfiles/filedetails/?id=2971037707) for *Stranded: Alien Dawn*, published with the original author's permission.

The mod tunes 12 vanilla heating, cooking, and lighting buildings — fireplaces, stoves, campfires, wall torches, electric heater, electric fan, air conditioner, and the two cookstoves — to radiate larger heat zones and (for cookstoves) actually radiate heat at all. It also adds a "Heating" sub-menu, switches Fireplaces to wood instead of sticks, and adds a chopping recipe to convert one Wood into 25 Sticks in a single task.

## Why this fork exists

The original mod has not been updated since 2023-11-16. Two small descriptions read poorly in-game:

1. The Electric Fan tooltip says *"Decreases the temperature in 0 m radius"* — a placeholder that never got the actual radius filled in.
2. The two cookstoves don't mention their heat-radiation feature in their tooltips, even though the mod page advertises it. Players (per the Workshop comments) have hit this confusion: "my cookstove isnt making heat" turned out to mean they couldn't see in-game that it was working.

Jaggid has authorized publishing a maintained fork rather than letting these stay broken.

All gameplay tuning, building stats, and design are Jaggid Edje's. This fork only fixes description bugs — see [`CHANGELOG.md`](CHANGELOG.md) for the per-version list.

## Installation

1. Subscribe via Steam Workshop, **or** clone this repo into:
   ```
   %APPDATA%\Stranded - Alien Dawn\Mods\Jaggid's Improved Heating - Redux\
   ```
   (Windows path; on Linux/Proton, `~/.steam/steam/steamapps/compatdata/1324130/pfx/drive_c/users/steamuser/AppData/Roaming/Stranded - Alien Dawn/Mods/`.)
2. Enable **Jaggid's Improved Heating - Redux** in the in-game Mod Manager.

The mod has no required dependencies.

## Compatibility notes

- **Class-replacement collision risk.** This mod fully redefines 12 vanilla building classes via `UndefineClass` + `DefineClass` (inherited from Jaggid's original). Any other mod that touches the same classes via `AppendClass` or its own redefinition will collide; whichever loads last wins. If your colony's fireplaces, stoves, campfires, torches, electric heater, electric fan, air conditioner, or either cookstove behave oddly, suspect a load-order conflict with another building mod.
- **Achievements.** Subscribers playing this mod still earn Steam achievements normally.

## Credits

- **Jaggid Edje** — original mod, all gameplay/content design.
- **Sisyphus192** — bug fixes and maintenance for this fork.

## License

Code and assets remain under the original author's terms. This fork is published with explicit permission from Jaggid Edje. Do not redistribute outside of these terms without contacting the original author.
