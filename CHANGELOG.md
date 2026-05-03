# Changelog

## [1.08-086] - 2026-05-02

Architectural refactor. No gameplay changes intended; bug fixes from `1.07-085` carry over.

### Changed

- **IH-2** — Refactored to ship gameplay tweaks as `ModItemChangeProp` entries plus a single `AddBuildingComponent` call (via [SAD_CommonLib](https://steamcommunity.com/sharedfiles/filedetails/?id=3115193939)) instead of fully redefining 9 vanilla building classes via `UndefineClass` + `DefineClass`.

  The old pattern was the Mod Editor's default codegen and works fine in isolation, but breaks under composition: when any other mod (in particular SAD_CommonLib's own `AddBuildingComponent` helper) injects a component into one of these vanilla classes via `AppendClass`, the Mod Editor's "Save" reads the *live merged* class state and writes the other mod's changes back into our source as if the user authored them. This was observed in the wild on the `1.07-085` upload — CommonLib's `AddBuildingComponent("CookStove_Electric", "HeatSourceComponent", …)` got captured, the editor wrote a 1500-line `changed_props = { … }` blob into `items.lua`, and gameplay values regressed (e.g. `RadiationRange` 5000→2000 on cookstoves). The Workshop submission was published before the contamination was caught.

  The new architecture composes cleanly with any other mod that touches the same buildings, and is what `general_modding_information.md` §2.5 recommends as the right tool for these edits.

  - `items.lua` — 9 `ModItemBuildingCompositeDef` overrides replaced by ~49 `ModItemChangeProp` entries covering only the heat-radiation, fuel-type, construction-cost, refuel-timing, build-menu-category, campfire light-radius, and AC-power-output changes the mod actually intends. Vanilla baseline characteristics (entity, animations, display strings, lock boxes, malfunction timing, etc.) fall through to the live stack instead of being frozen. The campfire light-radius (vanilla 4000 → 6000) and AC power output (vanilla 5000 → 7500) tweaks were caught by the in-editor placement test pass on 2026-05-02 and added back after the initial conversion missed them.
  - `Code/Components.lua` — new file. Calls `AddBuildingComponent("CookStove_Electric", "HeatSourceComponent", …)` and `AddBuildingComponent("CookStove_ScrapMetal", "HeatSourceComponent", …)` so the cookstoves actually carry the component (vanilla doesn't ship it on cookstoves; that's the surprise that makes "Cookstoves now actually radiate heat" work).
  - `Building/*.lua` — 9 obsolete files deleted (`AirConditioner`, `Campfire`, `Campfire_ScrapMetal`, `CookStove_Electric`, `CookStove_ScrapMetal`, `ElectricHeater`, `Fireplace`, `Fireplace_Bricks`, `Stove_Metal`). The 3 mod-added building files (`Torch_Metal`, `Torch_Wood`, `ElectricFan`) stay; those are brand-new buildings, not overrides.
  - `metadata.lua` — declares `sad_commonlib >= 1.15` as a required dependency. Drops the deleted Building entries from `code`. Adds `Code/Components.lua`. Bumps version to `1.08-086`.

  IH-1 (ElectricFan tooltip) and IH-C (cookstove tooltip) carry forward unchanged in behavior. IH-1 lives naturally in the kept `ElectricFan` building def; IH-C now ships as a `ModItemChangeProp` on the `description` property of each cookstove.

## [1.07-085] - 2026-05-02

First Redux release. The initial commit is Jaggid's untouched v1.07-084 source; every change since is a single bug fix.

### Fixed

- **IH-1** — `ElectricFan` tooltip placeholder fixed. The original read `"Decreases the temperature in 0 m radius. Increases overall room temperature in the process."` — the radius was never filled in. Updated to `"6 m radius"` to match the building's `RadiationRange = 6000`.
- **IH-C** — `CookStove_Electric` and `CookStove_ScrapMetal` tooltips now mention the heat-radiation feature the mod adds. The functionality has always worked (per the mod page: *"Cookstoves now actually radiate heat when they are in use"*), but the in-game descriptions only mentioned cooking, leaving players with no confirmation it was working. One Workshop user (MommyDearest, Dec 2024) explicitly hit this confusion.

## [1.07-084]

Last release by Jaggid Edje. Baseline for this fork; see the original [Steam Workshop page](https://steamcommunity.com/sharedfiles/filedetails/?id=2971037707) for its history.
