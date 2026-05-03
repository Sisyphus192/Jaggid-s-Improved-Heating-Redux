-- Inject HeatSourceComponent into the two cookstoves.
--
-- Vanilla cookstoves cook but don't radiate heat. This mod's premise
-- ("Cookstoves now actually radiate heat when they are in use") depends
-- on the component being present so the engine wires up the heat
-- pipeline; without it, RadiationRange / RadiationTemperature on the
-- BuildingCompositeDef are inert.
--
-- Uses SAD_CommonLib's AddBuildingComponent, which composes via
-- AppendClass + a marker on BuildingDefs[target]. This composes cleanly
-- with other mods touching the same classes, unlike the
-- UndefineClass + DefineClass pattern this mod previously used.
--
-- The rawget guard is defensive: the dependency is declared required in
-- metadata.lua, so CommonLib should always be present, but if a user
-- somehow loads this mod without it we'd rather degrade silently than
-- throw a Lua error during mod load.

if rawget(_G, "AddBuildingComponent") then
	AddBuildingComponent("CookStove_Electric",   "HeatSourceComponent", CurrentModDef)
	AddBuildingComponent("CookStove_ScrapMetal", "HeatSourceComponent", CurrentModDef)
end
