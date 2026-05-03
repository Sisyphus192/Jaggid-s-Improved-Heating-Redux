UndefineClass('ElectricHeater')
DefineClass.ElectricHeater = {
	__parents = { "Building", "HeatSourceComponent", "MalfunctionOverTimeComponent", "PowerComponent" },
	__generated_by_class = "ModItemBuildingCompositeDef",


	object_class = "Building",
	LockState = "hidden",
	BuildMenuCategory = "sub_Fireplaces",
	display_name = T(821696143510, --[[ModItemBuildingCompositeDef ElectricHeater display_name]] "Heater"),
	description = T(974498423550, --[[ModItemBuildingCompositeDef ElectricHeater description]] "Increases the temperature while working."),
	BuildMenuIcon = "UI/Icons/Build Menu/electric_heater",
	BuildMenuPos = 70,
	display_name_pl = T(773149790321, --[[ModItemBuildingCompositeDef ElectricHeater display_name_pl]] "Heaters"),
	entity = "Interior_ElectricHeater",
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
	lock_block_box = box(-600, -300, 0, 0, 300, 1050),
	lock_pass_box = box(-600, -600, 0, 600, 600, 1400),
	attack_attraction = 10,
	enable_overlay_on_placement = {
		RoomsOverlay = true,
	},
	HeatSourceComponent = true,
	MalfunctionOverTimeComponent = true,
	PowerComponent = true,
	PowerOutput = 2000,
	PowerTemperature = 90000,
	RadiationTemperature = 15000,
	RadiationRange = 6000,
	MinTimeToMalfunction = 38400000,
	MaxTimeToMalfunction = 76800000,
	IsPowerConsumer = true,
	PowerConsumption = 3000,
	HasSmartConnection = true,
	CableClass = "",
}

