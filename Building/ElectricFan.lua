UndefineClass('ElectricFan')
DefineClass.ElectricFan = {
	__parents = { "Building", "HeatSourceComponent", "MalfunctionOverTimeComponent", "PowerComponent" },
	__generated_by_class = "ModItemBuildingCompositeDef",


	object_class = "Building",
	Prerequisites = {
		PlaceObj('CheckTech', {
			Tech = "BasicElectricity",
		}),
	},
	BuildMenuCategory = "Temperature",
	display_name = T(791260800554, --[[ModItemBuildingCompositeDef ElectricFan display_name]] "Fan"),
	description = T(846829817086, --[[ModItemBuildingCompositeDef ElectricFan description]] "Decreases the temperature in a 6 m radius. Increases overall room temperature in the process."),
	BuildMenuIcon = "UI/Icons/Build Menu/electric_fan",
	BuildMenuPos = 80,
	display_name_pl = T(743308165855, --[[ModItemBuildingCompositeDef ElectricFan display_name_pl]] "Fans"),
	entity = "Electric_Fan",
	labels = {
		"BerserkTargets",
	},
	update_interval = 5000,
	can_turn_off = true,
	construction_cost = PlaceObj('ConstructionCost', {
		Metal = 5000,
	}),
	construction_points = 15000,
	custom_constr_rules = {
		PlaceObj('AlignToWallConstructionRule', nil),
	},
	deconstruction_output = PlaceObj('ConstructionCost', {
		ScrapMetal = 5000,
	}),
	lock_block_box = box(-300, -300, 0, 300, 300, 1400),
	CustomMaterial = "Metal-Tin",
	realtime_working_anim = true,
	attack_attraction = 10,
	enable_overlay_on_placement = {
		RoomsOverlay = true,
	},
	HeatSourceComponent = true,
	MalfunctionOverTimeComponent = true,
	PowerComponent = true,
	SourceType = "cooler",
	PowerOutput = 50,
	PowerTemperature = 50000,
	RadiationTemperature = -12000,
	RadiationRange = 6000,
	MinTimeToMalfunction = 43200000,
	MaxTimeToMalfunction = 86400000,
	IsPowerConsumer = true,
	PowerConsumption = 4000,
	HasSmartConnection = true,
}

