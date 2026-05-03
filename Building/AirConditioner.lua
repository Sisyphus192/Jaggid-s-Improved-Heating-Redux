UndefineClass('AirConditioner')
DefineClass.AirConditioner = {
	__parents = { "AirConditionerBase", "HeatSourceComponent", "MalfunctionOverTimeComponent", "PowerComponent" },
	__generated_by_class = "ModItemBuildingCompositeDef",


	object_class = "AirConditionerBase",
	LockState = "hidden",
	unload_anim_hands = "standing_DropDown_Hands_High",
	load_anim_hands = "standing_PickUp_Hands_High",
	BuildMenuCategory = "Temperature",
	display_name = T(330634153028, --[[ModItemBuildingCompositeDef AirConditioner display_name]] "Air conditioner"),
	description = T(791159646841, --[[ModItemBuildingCompositeDef AirConditioner description]] "Maintains room temperature to a desired level."),
	BuildMenuIcon = "UI/Icons/Build Menu/air_conditioner",
	BuildMenuPos = 90,
	display_name_pl = T(903632874674, --[[ModItemBuildingCompositeDef AirConditioner display_name_pl]] "Air conditioners"),
	entity = "AirConditioner",
	labels = {
		"CPUCoreDevice",
		"SolarFlareShieldedTargets",
	},
	update_interval = 5000,
	can_turn_off = true,
	construction_cost = PlaceObj('ConstructionCost', {
		CPUCore = 1000,
		Metal = 10000,
	}),
	construction_points = 45000,
	repair_cost = PlaceObj('ConstructionCost', {
		Metal = 10000,
	}),
	custom_constr_rules = {
		PlaceObj('ConstructionObjectSnapToWall', {
			'allow_switch_snap_side', true,
			'room_snap_side_spot', "Heatsource",
		}),
	},
	deconstruction_output = PlaceObj('ConstructionCost', {
		CPUCore = 1000,
		ScrapMetal = 10000,
	}),
	attached_to_wall = true,
	lock_block_box = box(-400, -600, 1750, 400, 600, 2450),
	IgnoredObstacles = {
		"RoomWallPiece",
	},
	MovingAnimHigh = true,
	MovingOffsetZ = -1000,
	access_range = 1800,
	realtime_working_anim = true,
	attack_attraction = 1,
	affected_by_disasters = set( "SolarFlare" ),
	enable_overlay_on_placement = {
		RoomsOverlay = true,
	},
	HeatSourceComponent = true,
	MalfunctionOverTimeComponent = true,
	PowerComponent = true,
	SourceType = "heatpump",
	TargetTemperature = 24000,
	HasHeatIndicators = true,
	HeatIndicatorSpot = "Heatexhaust",
	HeatIndicatorOffset = point(-500, 0, -1000),
	HeatIndicatorScale = 200,
	HeatIndicatorAngle = 10800,
	PowerOutput = 7500,
	RadiationRange = 18000,
	MinTimeToMalfunction = 46080000,
	MaxTimeToMalfunction = 92160000,
	IsPowerConsumer = true,
	PowerConsumption = 16000,
	HasSmartConnection = true,
}

