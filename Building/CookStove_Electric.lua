UndefineClass('CookStove_Electric')
DefineClass.CookStove_Electric = {
	__parents = { "Building", "HeatSourceComponent", "MalfunctionOverTimeComponent", "PowerComponent", "ProductionDeviceComponent" },
	__generated_by_class = "ModItemBuildingCompositeDef",


	object_class = "Building",
	LockState = "hidden",
	unload_anim_hands = "standing_DropDown_Hands",
	load_anim_hands = "standing_PickUp_Hands",
	BuildMenuCategory = "Devices",
	display_name = T(247685957596, --[[ModItemBuildingCompositeDef CookStove_Electric display_name]] "El. Cook stove"),
	description = T(390748434940, --[[ModItemBuildingCompositeDef CookStove_Electric description]] "Used for cooking of <color TextEmphasis>Quick, Tasty and Chef's meals</color><image 'UI/Icons/Resources/res_food' 1100>. Increases the temperature while working."),
	BuildMenuIcon = "UI/Icons/Build Menu/electric_stove",
	BuildMenuPos = 3,
	display_name_pl = T(787078584274, --[[ModItemBuildingCompositeDef CookStove_Electric display_name_pl]] "El. Cook stoves"),
	entity = "ElectricStove",
	labels = {
		"BerserkTargets",
	},
	update_interval = 1000,
	can_turn_off = true,
	construction_cost = PlaceObj('ConstructionCost', {
		Metal = 20000,
	}),
	construction_points = 30000,
	custom_constr_rules = {
		PlaceObj('AlignToWallConstructionRule', nil),
	},
	deconstruction_output = PlaceObj('ConstructionCost', {
		ScrapMetal = 20000,
	}),
	lock_block_box = box(-600, -1800, 0, 600, 600, 1050),
	fx_actor_base_class = "Stove",
	CustomMaterial = "Metal-Construction",
	attack_attraction = 20,
	enable_overlay_on_placement = {
		RoomsOverlay = true,
	},
	HeatSourceComponent = true,
	MalfunctionOverTimeComponent = true,
	PowerComponent = true,
	ProductionDeviceComponent = true,
	PowerOutput = 1500,
	PowerTemperature = 70000,
	RadiationTemperature = 6000,
	RadiationRange = 5000,
	MinTimeToMalfunction = 24000000,
	IsPowerConsumer = true,
	PowerConsumption = 10000,
	HasSmartConnection = true,
	interfaces = {
		"PotInterface",
		"PanInterface",
		"OvenInterface",
	},
	off_when_idle = true,
	override_material_during_production = false,
	ProductionDeviceSkipsStateChange = true,
}

