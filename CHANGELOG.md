# Changelog

## [1.07-085] - 2026-05-02

First Redux release. The initial commit is Jaggid's untouched v1.07-084 source; every change since is a single bug fix.

### Fixed

- **IH-1** — `ElectricFan` tooltip placeholder fixed. The original read `"Decreases the temperature in 0 m radius. Increases overall room temperature in the process."` — the radius was never filled in. Updated to `"6 m radius"` to match the building's `RadiationRange = 6000`.
- **IH-C** — `CookStove_Electric` and `CookStove_ScrapMetal` tooltips now mention the heat-radiation feature the mod adds. The functionality has always worked (per the mod page: *"Cookstoves now actually radiate heat when they are in use"*), but the in-game descriptions only mentioned cooking, leaving players with no confirmation it was working. One Workshop user (MommyDearest, Dec 2024) explicitly hit this confusion.

## [1.07-084]

Last release by Jaggid Edje. Baseline for this fork; see the original [Steam Workshop page](https://steamcommunity.com/sharedfiles/filedetails/?id=2971037707) for its history.
