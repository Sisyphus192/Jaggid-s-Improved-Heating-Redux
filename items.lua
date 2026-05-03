return {
PlaceObj('ModItemBuildMenuCategory', {
	BuildMenuCategory = "Temperature",
	BuildMenuIcon = "UI/Icons/Build Menu/Categories/fireplaces",
	BuildMenuPos = 65,
	SortKey = 65,
	display_name = T(544444953743, --[[ModItemBuildMenuCategory sub_Fireplaces display_name]] "Heating"),
	id = "sub_Fireplaces",
	menu_description = T(639750790118, --[[ModItemBuildMenuCategory sub_Fireplaces menu_description]] "Increases the temperature while burning fuel or electricity.	"),
}),

----------------------------------------------------------------------
-- Mod-added buildings (not vanilla overrides; ship as full defs)
----------------------------------------------------------------------

PlaceObj('ModItemBuildingCompositeDef', {
	BuildMenuCategory = "sub_WallTorches",
	BuildMenuIcon = "UI/Icons/Build Menu/wall_torch_metal",
	BuildMenuPos = 2,
	HeatSourceComponent = true,
	IlluminateObjects = function (self)
		if self.active then self:IlluminateObjectsInRadius() end
	end,
	InvulnerableComponent = true,
	LightDirection = point(4096, 0, 0),
	LightFov = 10800,
	LightRadius = 6000,
	LightingComponent = true,
	MovingAnimHigh = true,
	MovingOffsetZ = -1600,
	PowerTemperature = 90000,
	RadiationRange = 4000,
	RadiationTemperature = 5000,
	ResConsumerDeviceComponent = true,
	access_range = 1800,
	attached_to_wall = true,
	attack_attraction = 1,
	can_turn_off = true,
	construction_cost = PlaceObj('ConstructionCost', {
		Metal = 3000,
		Sticks = 2000,
	}),
	construction_points = 2000,
	custom_constr_rules = {
		PlaceObj('ConstructionObjectSnapToWall', {
			'allow_switch_snap_side', true,
		}),
		PlaceObj('AlignToWallConstructionRule', nil),
	},
	deconstruction_output = PlaceObj('ConstructionCost', {
		ScrapMetal = 3000,
	}),
	description = T(634461086578, --[[ModItemBuildingCompositeDef Torch_Metal description]] "Provides light while burning. Requires a wall."),
	display_name = T(574391718238, --[[ModItemBuildingCompositeDef Torch_Metal display_name]] "Metal wall torch"),
	display_name_pl = T(407723391274, --[[ModItemBuildingCompositeDef Torch_Metal display_name_pl]] "Metal wall torches"),
	display_name_short = T(647166042008, --[[ModItemBuildingCompositeDef Torch_Metal display_name_short]] "Wall torch"),
	enable_overlay_on_placement = {
		RoomsOverlay = true,
	},
	entity = "WallLamp_Metal",
	group = "Temperature",
	id = "Torch_Metal",
	load_anim_hands = "standing_PickUp_Hands",
	lock_block_box = box(0, -300, 1225, 300, 300, 1925),
	lock_pass_box = box(0, -300, 1225, 600, 300, 2100),
	menu_display_name = T(594538199932, --[[ModItemBuildingCompositeDef Torch_Metal menu_display_name]] "Metal"),
	object_class = "Building",
	prefer_in_buildmenu = true,
	res_consumed = "Sticks",
	res_operate_time = 3840000,
	res_request_threshold = 33,
	res_start_fueled = true,
	res_stored = 3000,
	turn_off_anim = "standing_IgniteTorch",
	turn_off_description = T(401468565543, --[[ModItemBuildingCompositeDef Torch_Metal turn_off_description]] "Task the survivors to extinguish the torch, saving the remaining fuel."),
	turn_off_icon = "UI/Icons/Infopanels/common_extinguish",
	turn_off_text = T(692484428912, --[[ModItemBuildingCompositeDef Torch_Metal turn_off_text |gender-variants]] "Extinguish"),
	turn_on_anim = "standing_IgniteTorch",
	turn_on_description = T(144324411080, --[[ModItemBuildingCompositeDef Torch_Metal turn_on_description]] "Task the survivors to lit up the torch."),
	turn_on_icon = "UI/Icons/Infopanels/common_ignite",
	turn_on_text = T(529950383831, --[[ModItemBuildingCompositeDef Torch_Metal turn_on_text |gender-variants]] "Light"),
	turning_off_text = T(388134040548, --[[ModItemBuildingCompositeDef Torch_Metal turning_off_text]] "Waiting to be extinguished"),
	turning_on_text = T(150946636176, --[[ModItemBuildingCompositeDef Torch_Metal turning_on_text]] "Waiting to be ignited"),
	unload_anim_hands = "standing_DropDown_Hands",
	update_interval = 5000,
	upgrade_label = "Torch",
	working_during_construction = true,
}),
PlaceObj('ModItemBuildingCompositeDef', {
	BuildMenuCategory = "sub_WallTorches",
	BuildMenuIcon = "UI/Icons/Build Menu/wall_torch_wood",
	BuildMenuPos = 1,
	HeatSourceComponent = true,
	IlluminateObjects = function (self)
		if self.active then self:IlluminateObjectsInRadius() end
	end,
	InvulnerableComponent = true,
	LightDirection = point(4096, 0, 0),
	LightFov = 10800,
	LightRadius = 6000,
	LightingComponent = true,
	MovingAnimHigh = true,
	MovingOffsetZ = -1600,
	PowerTemperature = 90000,
	RadiationRange = 4000,
	RadiationTemperature = 5000,
	ResConsumerDeviceComponent = true,
	access_range = 1800,
	attached_to_wall = true,
	attack_attraction = 1,
	can_turn_off = true,
	construction_cost = PlaceObj('ConstructionCost', {
		Sticks = 3000,
		Wood = 3000,
	}),
	construction_points = 1500,
	custom_constr_rules = {
		PlaceObj('ConstructionObjectSnapToWall', {
			'allow_switch_snap_side', true,
		}),
		PlaceObj('AlignToWallConstructionRule', nil),
	},
	description = T(621313413544, --[[ModItemBuildingCompositeDef Torch_Wood description]] "Provides light while burning. Requires a wall."),
	display_name = T(485470270590, --[[ModItemBuildingCompositeDef Torch_Wood display_name]] "Wooden wall torch"),
	display_name_pl = T(907465385073, --[[ModItemBuildingCompositeDef Torch_Wood display_name_pl]] "Wooden wall torches"),
	display_name_short = T(762741577945, --[[ModItemBuildingCompositeDef Torch_Wood display_name_short]] "Wall torch"),
	enable_overlay_on_placement = {
		RoomsOverlay = true,
	},
	entity = "WallLamp_Wood",
	group = "Temperature",
	id = "Torch_Wood",
	load_anim_hands = "standing_PickUp_Hands",
	lock_block_box = box(0, -300, 1225, 300, 300, 1925),
	lock_pass_box = box(0, -300, 1225, 600, 300, 2100),
	menu_display_name = T(919674678913, --[[ModItemBuildingCompositeDef Torch_Wood menu_display_name]] "Wooden"),
	object_class = "Building",
	prefer_in_buildmenu = true,
	res_consumed = "Sticks",
	res_operate_time = 3840000,
	res_request_threshold = 33,
	res_start_fueled = true,
	res_stored = 3000,
	turn_off_anim = "standing_IgniteTorch",
	turn_off_description = T(958801788274, --[[ModItemBuildingCompositeDef Torch_Wood turn_off_description]] "Task the survivors to extinguish the torch, saving the remaining fuel."),
	turn_off_icon = "UI/Icons/Infopanels/common_extinguish",
	turn_off_text = T(675734195942, --[[ModItemBuildingCompositeDef Torch_Wood turn_off_text |gender-variants]] "Extinguish"),
	turn_on_anim = "standing_IgniteTorch",
	turn_on_description = T(492489377816, --[[ModItemBuildingCompositeDef Torch_Wood turn_on_description]] "Task the survivors to lit up the torch."),
	turn_on_icon = "UI/Icons/Infopanels/common_ignite",
	turn_on_text = T(308251335480, --[[ModItemBuildingCompositeDef Torch_Wood turn_on_text |gender-variants]] "Light"),
	turning_off_text = T(649377519128, --[[ModItemBuildingCompositeDef Torch_Wood turning_off_text]] "Waiting to be extinguished"),
	turning_on_text = T(428979622788, --[[ModItemBuildingCompositeDef Torch_Wood turning_on_text]] "Waiting to be ignited"),
	unload_anim_hands = "standing_DropDown_Hands",
	update_interval = 5000,
	upgrade_label = "Torch",
	working_during_construction = true,
}),
PlaceObj('ModItemBuildingCompositeDef', {
	BuildMenuCategory = "Temperature",
	BuildMenuIcon = "UI/Icons/Build Menu/electric_fan",
	BuildMenuPos = 80,
	CustomMaterial = "Metal-Tin",
	HasSmartConnection = true,
	HeatSourceComponent = true,
	IsPowerConsumer = true,
	MalfunctionOverTimeComponent = true,
	MaxTimeToMalfunction = 86400000,
	MinTimeToMalfunction = 43200000,
	PowerComponent = true,
	PowerConsumption = 4000,
	PowerOutput = 50,
	PowerTemperature = 50000,
	Prerequisites = {
		PlaceObj('CheckTech', {
			Tech = "BasicElectricity",
		}),
	},
	RadiationRange = 6000,
	RadiationTemperature = -12000,
	SourceType = "cooler",
	attack_attraction = 10,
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
	description = T(846829817086, --[[ModItemBuildingCompositeDef ElectricFan description]] "Decreases the temperature in a 6 m radius. Increases overall room temperature in the process."),
	display_name = T(791260800554, --[[ModItemBuildingCompositeDef ElectricFan display_name]] "Fan"),
	display_name_pl = T(743308165855, --[[ModItemBuildingCompositeDef ElectricFan display_name_pl]] "Fans"),
	enable_overlay_on_placement = {
		RoomsOverlay = true,
	},
	entity = "Electric_Fan",
	group = "Temperature",
	id = "ElectricFan",
	labels = {
		"BerserkTargets",
	},
	lock_block_box = box(-300, -300, 0, 300, 300, 1400),
	object_class = "Building",
	realtime_working_anim = true,
	update_interval = 5000,
}),

----------------------------------------------------------------------
-- Vanilla overrides via ModItemChangeProp (composition-safe)
--
-- Each ChangeProp targets BuildingCompositeDef and touches only the
-- properties this mod actually wants to change, leaving everything
-- else (entity, animations, display strings, components, etc.) at
-- whatever the vanilla / other-mod stack has set.
--
-- Property categories we ship:
--   * Heat radiation (RadiationRange, RadiationTemperature,
--     PowerOutput, PowerTemperature) -- the "Improved Heating" core.
--   * Fuel type (res_consumed) -- Fireplaces switched Sticks -> Wood.
--   * Construction cost / refuel timing -- Campfire rebalancing.
--   * BuildMenuCategory -- moves ElectricHeater + Stove_Metal into
--     the mod's new "Heating" sub-menu.
--   * description -- IH-C cookstove tooltip clarification.
--
-- HeatSourceComponent injection for the cookstoves is handled by
-- AddBuildingComponent in Code/Components.lua (composes via
-- AppendClass, doesn't fight other mods).
----------------------------------------------------------------------

-- Fireplace ----------------------------------------------------------
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace",
	'TargetProp', "RadiationRange",
	'TargetValue', 8000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_RadiationTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace",
	'TargetProp', "RadiationTemperature",
	'TargetValue', 15000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_PowerOutput",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace",
	'TargetProp', "PowerOutput",
	'TargetValue', 4000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_PowerTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace",
	'TargetProp', "PowerTemperature",
	'TargetValue', 90000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_res_consumed",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace",
	'TargetProp', "res_consumed",
	'TargetValue', "Wood",
}),

-- Fireplace_Bricks ---------------------------------------------------
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_Bricks_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace_Bricks",
	'TargetProp', "RadiationRange",
	'TargetValue', 8000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_Bricks_RadiationTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace_Bricks",
	'TargetProp', "RadiationTemperature",
	'TargetValue', 15000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_Bricks_PowerOutput",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace_Bricks",
	'TargetProp', "PowerOutput",
	'TargetValue', 4000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_Bricks_PowerTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace_Bricks",
	'TargetProp', "PowerTemperature",
	'TargetValue', 90000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Fireplace_Bricks_res_consumed",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Fireplace_Bricks",
	'TargetProp', "res_consumed",
	'TargetValue', "Wood",
}),

-- Campfire -----------------------------------------------------------
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire",
	'TargetProp', "RadiationRange",
	'TargetValue', 5000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_RadiationTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire",
	'TargetProp', "RadiationTemperature",
	'TargetValue', 15000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_PowerTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire",
	'TargetProp', "PowerTemperature",
	'TargetValue', 90000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_LightRadius",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire",
	'TargetProp', "LightRadius",
	'TargetValue', 6000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_construction_cost",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire",
	'TargetProp', "construction_cost",
	'TargetValue', PlaceObj('ConstructionCost', {
		Sticks = 3000,
		Stone = 5000,
	}),
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_res_stored",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire",
	'TargetProp', "res_stored",
	'TargetValue', 3000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_res_operate_time",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire",
	'TargetProp', "res_operate_time",
	'TargetValue', 1920000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_res_request_threshold",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire",
	'TargetProp', "res_request_threshold",
	'TargetValue', 33,
}),

-- Campfire_ScrapMetal ------------------------------------------------
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_ScrapMetal_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire_ScrapMetal",
	'TargetProp', "RadiationRange",
	'TargetValue', 5000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_ScrapMetal_RadiationTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire_ScrapMetal",
	'TargetProp', "RadiationTemperature",
	'TargetValue', 15000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_ScrapMetal_PowerTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire_ScrapMetal",
	'TargetProp', "PowerTemperature",
	'TargetValue', 90000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_ScrapMetal_LightRadius",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire_ScrapMetal",
	'TargetProp', "LightRadius",
	'TargetValue', 6000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_ScrapMetal_construction_cost",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire_ScrapMetal",
	'TargetProp', "construction_cost",
	'TargetValue', PlaceObj('ConstructionCost', {
		ScrapMetal = 6000,
		Sticks = 3000,
	}),
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_ScrapMetal_res_stored",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire_ScrapMetal",
	'TargetProp', "res_stored",
	'TargetValue', 3000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_ScrapMetal_res_operate_time",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire_ScrapMetal",
	'TargetProp', "res_operate_time",
	'TargetValue', 1920000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Campfire_ScrapMetal_res_request_threshold",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Campfire_ScrapMetal",
	'TargetProp', "res_request_threshold",
	'TargetValue', 33,
}),

-- CookStove_Electric -------------------------------------------------
-- HeatSourceComponent injected via Code/Components.lua.
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_Electric_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_Electric",
	'TargetProp', "RadiationRange",
	'TargetValue', 5000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_Electric_RadiationTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_Electric",
	'TargetProp', "RadiationTemperature",
	'TargetValue', 6000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_Electric_PowerOutput",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_Electric",
	'TargetProp', "PowerOutput",
	'TargetValue', 1500,
}),
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_Electric_PowerTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_Electric",
	'TargetProp', "PowerTemperature",
	'TargetValue', 70000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_Electric_description",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_Electric",
	'TargetProp', "description",
	'TargetValue', T(390748434940, --[[ModItemBuildingCompositeDef CookStove_Electric description]] "Used for cooking of <color TextEmphasis>Quick, Tasty and Chef's meals</color><image 'UI/Icons/Resources/res_food' 1100>. Increases the temperature while working."),
}),

-- CookStove_ScrapMetal -----------------------------------------------
-- HeatSourceComponent injected via Code/Components.lua.
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_ScrapMetal_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_ScrapMetal",
	'TargetProp', "RadiationRange",
	'TargetValue', 6000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_ScrapMetal_RadiationTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_ScrapMetal",
	'TargetProp', "RadiationTemperature",
	'TargetValue', 15000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_ScrapMetal_PowerOutput",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_ScrapMetal",
	'TargetProp', "PowerOutput",
	'TargetValue', 2000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_ScrapMetal_PowerTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_ScrapMetal",
	'TargetProp', "PowerTemperature",
	'TargetValue', 80000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "CookStove_ScrapMetal_description",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "CookStove_ScrapMetal",
	'TargetProp', "description",
	'TargetValue', T(841294761358, --[[ModItemBuildingCompositeDef CookStove_ScrapMetal description]] "Used for cooking of <color TextEmphasis>Quick, Tasty and Chef's meals</color><image 'UI/Icons/Resources/res_food' 1100>. Increases the temperature while burning."),
}),

-- Stove_Metal --------------------------------------------------------
PlaceObj('ModItemChangeProp', {
	'name', "Stove_Metal_BuildMenuCategory",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Stove_Metal",
	'TargetProp', "BuildMenuCategory",
	'TargetValue', "sub_Fireplaces",
}),
PlaceObj('ModItemChangeProp', {
	'name', "Stove_Metal_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Stove_Metal",
	'TargetProp', "RadiationRange",
	'TargetValue', 6000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Stove_Metal_RadiationTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Stove_Metal",
	'TargetProp', "RadiationTemperature",
	'TargetValue', 10000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Stove_Metal_PowerOutput",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Stove_Metal",
	'TargetProp', "PowerOutput",
	'TargetValue', 2000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "Stove_Metal_PowerTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "Stove_Metal",
	'TargetProp', "PowerTemperature",
	'TargetValue', 90000,
}),

-- ElectricHeater -----------------------------------------------------
PlaceObj('ModItemChangeProp', {
	'name', "ElectricHeater_BuildMenuCategory",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "ElectricHeater",
	'TargetProp', "BuildMenuCategory",
	'TargetValue', "sub_Fireplaces",
}),
PlaceObj('ModItemChangeProp', {
	'name', "ElectricHeater_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "ElectricHeater",
	'TargetProp', "RadiationRange",
	'TargetValue', 6000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "ElectricHeater_RadiationTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "ElectricHeater",
	'TargetProp', "RadiationTemperature",
	'TargetValue', 15000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "ElectricHeater_PowerOutput",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "ElectricHeater",
	'TargetProp', "PowerOutput",
	'TargetValue', 2000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "ElectricHeater_PowerTemperature",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "ElectricHeater",
	'TargetProp', "PowerTemperature",
	'TargetValue', 90000,
}),

-- AirConditioner -----------------------------------------------------
PlaceObj('ModItemChangeProp', {
	'name', "AirConditioner_RadiationRange",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "AirConditioner",
	'TargetProp', "RadiationRange",
	'TargetValue', 18000,
}),
PlaceObj('ModItemChangeProp', {
	'name', "AirConditioner_PowerOutput",
	'TargetClass', "BuildingCompositeDef",
	'TargetId', "AirConditioner",
	'TargetProp', "PowerOutput",
	'TargetValue', 7500,
}),

----------------------------------------------------------------------
-- Other mod-added entries
----------------------------------------------------------------------

PlaceObj('ModItemChangeProp', {
	'name', "Wood_FuelDescription",
	'TargetClass', "Resource",
	'TargetId', "Wood",
	'TargetProp', "FuelDescription",
	'TargetValue', T(421207529057, "This device uses <color TextEmphasis>Wood</color><image 'UI/Icons/Resources/res_wood_trunk' 1100> as fuel. Wood can be gathered by cutting trees and fallen logs."),
}),
PlaceObj('ModItemRecipe', {
	Activity = "Chopping",
	ActivityDuration = 20000,
	ActivityXPGrade = "Crafting_Low",
	BuildCategory = "CutWood",
	Description = T(999817301526, --[[ModItemRecipe Sticks25 Description]] "Cut wood into sticks."),
	DisplayName = T(791562369363, --[[ModItemRecipe Sticks25 DisplayName]] "Sticks (25)"),
	Icon = "UI/Icons/Items/sticks",
	InputResources = {
		PlaceObj('ResAmount', {
			'resource', "Wood",
			'amount', 5000,
		}),
	},
	MakeUntilMultiplier = 10,
	ManualWork = true,
	OutputResources = {
		PlaceObj('ResAmount', {
			'resource', "Sticks",
			'amount', 25000,
		}),
	},
	RequiredDeviceInterfaces = {
		"WoodChoppingInterface",
	},
	Unfinished = true,
	comment = "Sticks(25)",
	id = "Sticks25",
}),
}
