local ATT = {}


----------------------------------------------------------------------------------
----------------------------------------------------------------------------------

--- 1014 ---

----------------------------------------------------------------------------------
----------------------------------------------------------------------------------
----------------
-- Forend --
----------------
ATT = {}

ATT.PrintName = [[Nightprowler Forend]]
ATT.CompactName = [[F. PumpP]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[actual super 90
Magically increases damage
]]

ATT.ManualAction = true
ATT.SpreadMult = 0.8
ATT.DamageMaxMult = 1.3
ATT.DamageMinMult = 1.3

ATT.Firemodes = {
	{
		Mode = 1,
		PrintName = "Pump-Action",
	},
}

ATT.Model = "models/weapons/arc9/myt_uc/c_m1014.mdl" -- i just need a qca point but im not making a whole new model
ATT.ModelBodygroups = "1458610000"
ATT.ModelOffset = Vector(-2, 0, 7)
ATT.ModelAngleOffset = Angle(-90, 90, 90)
ATT.Scale = 1
ATT.ToggleOnF = true -- This attachment is toggleable with the flashlight key.
ATT.ToggleStats = {
	{
		Flashlight = true,
		FlashlightColor = Color(255, 255, 255),
		FlashlightMaterial = "effects/flashlight001",
		FlashlightDistance = 1024,
		FlashlightFOV =  60,
		FlashlightAttachment = 3,
		FlashlightBrightness = 5,
	},
	{
	}
}


ATT.SortOrder = 10
ATT.Category = "ucalpha_1014_pump"
ATT.ActivateElements = {"fe_pump1", "is_pumpaction", "has_forend"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_pump_poly")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Woodsman Forend]]
ATT.CompactName = [[F. PumpW]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[woo
Pump Action
Magically increases damage
]]

ATT.Firemodes = {
	{
		Mode = 1,
		PrintName = "Pump-Action",
	},
}

ATT.ManualAction = true
ATT.SpreadMult = 0.8
ATT.DamageMaxMult = 1.3
ATT.DamageMinMult = 1.3

ATT.SortOrder = 11
ATT.Category = "ucalpha_1014_pump"
ATT.ActivateElements = {"fe_pump2", "is_pumpaction", "has_forend"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_pump_wood")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Dual Forend]]
ATT.CompactName = [[F. SPAS]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[how
Pump Action
]]

ATT.SortOrder = 11
ATT.Category = "ucalpha_1014_pump"
ATT.ActivateElements = {"fe_pump5", "is_pumpaction", "has_forend"}

ATT.ManualAction = false -- roll with it
ATT.Firemodes = {
	{
		Mode = 1,
		PrintName = "Pump-Action",
		ManualAction = true,
		SpreadMult = 0.9,	-- slightly worse stats than pure pump action
		DamageMaxMult = 1.15,
		DamageMinMult = 1.15,
	},
	{
		Mode = 1,
		--UnInstalledElements = {"has_forend"},  pretty sure it doesnt work like this
		ManualActionHook = function(wep) -- force manual action with special ammo, i know it looketh like shit
			if wep:HasElement("force_pumpaction") then
				return true
			end
		end,
	},
}

ATT.NoFiremodeWhenEmpty = true

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_pump_spas")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Railed Forend]]
ATT.CompactName = [[F. Railed]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[get railed stupid
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_1014_pump"
ATT.ActivateElements = {"fe_3"} 

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_pump_rail")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Wooden Forend]]
ATT.CompactName = [[F. Wood]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_1014_pump"
ATT.ActivateElements = {"fe_4"} 

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_fe_wood")

----------------------------------------------------------------------------------
----------------
-- Stock --
----------------
ATT = {}

ATT.PrintName = [[Polymer Stock]]
ATT.CompactName = [[S. Polymer]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Polyamourous
]]

ATT.SortOrder = 10
ATT.Category = "ucalpha_1014_stock"
ATT.ActivateElements = {"s_1"}

ATT.RHIK = true
ATT.RHIK_Priority = 2

ATT.Scale = 1
ATT.ModelOffset = Vector(-7.3, -2.4, 4.6)
ATT.ModelAngleOffset = Angle(0, 0, 0)
ATT.Model = "models/weapons/arc9/myt_uc/c_m1014_ik_grip.mdl"

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_stock_poly")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Woodsman Stock]]
ATT.CompactName = [[S. Wood]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[tree
]]

ATT.SortOrder = 11
ATT.Category = "ucalpha_1014_stock"
ATT.ActivateElements = {"s_2"}

ATT.RHIK = true
ATT.RHIK_Priority = 2

ATT.Scale = 1
ATT.ModelOffset = Vector(-7.3, -2.4, 4.6)
ATT.ModelAngleOffset = Angle(0, 0, 0)
ATT.Model = "models/weapons/arc9/myt_uc/c_m1014_ik_grip.mdl"

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_stock_wood")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Stock Exchange]]
ATT.CompactName = [[S. Folded]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[hes so cool
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_1014_stock"
ATT.ActivateElements = {"s_3"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_stock_spas")
----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Heavy Stock]]
ATT.CompactName = [[S. Heavy]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[
]]

ATT.SortOrder = 0
ATT.Category = "ucalpha_1014_stock"
ATT.ActivateElements = {"s_4"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_stock_heavy")
----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Heavy Wooden Stock]]
ATT.CompactName = [[S. HeavyW]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[
]]

ATT.SortOrder = 0
ATT.Category = "ucalpha_1014_stock"
ATT.ActivateElements = {"s_5"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_stock_heavywood")
----------------------------------------------------------------------------------
----------------
-- Ammo --
----------------
ATT = {}

ATT.PrintName = [[5-Round Tube]]
ATT.CompactName = [[M. 5R]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[
]]

ATT.SortOrder = 5
ATT.ClipSize = 5
ATT.Category = "ucalpha_1014_tube"
ATT.ActivateElements = {"m_1"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_mag_5")

----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[7-Round Tube]]
ATT.CompactName = [[M. 7R]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[
]]

ATT.SortOrder = 7
ATT.ClipSize = 7
ATT.Category = "ucalpha_1014_tube"
ATT.ActivateElements = {"m_2"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_mag_6")

----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[8-Round Tube]]
ATT.CompactName = [[M. 8R]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[
]]

ATT.SortOrder = 8
ATT.ClipSize = 8
ATT.Category = "ucalpha_1014_tube"
ATT.ActivateElements = {"m_3"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_mag_8")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[6-Round Tube]]
ATT.CompactName = [[M. 6R]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[
]]

ATT.SortOrder = 6
ATT.ClipSize = 6
ATT.Category = "ucalpha_1014_tube"
ATT.ActivateElements = {"m_4"}

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_mag_7")

----------------------------------------------------------------------------------
----------------
-- Barrel --
----------------
ATT = {}

ATT.PrintName = [[21" Entrenched Barrel]]
ATT.CompactName = [[B. Heat]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Heatshield and Bayonet combo like back in the war. Adds quite a lot of length in exchange for faster and greater melee damage.

Gains the ability to <color=255,200,100>bash whilst sprinting</color>.
Bashing <color=255,100,100>loses knockback</color>.
Sprint Bash deals <color=255,200,100>quadruple</color> damage.
]]

ATT.SortOrder = 2
ATT.Category = "ucalpha_1014_barrel"
ATT.ActivateElements = {"b_1", "has_bayonet"}

ATT.BashDamageType = DMG_SLASH
ATT.BashDamage = 30
ATT.BashLungeRange = 0
ATT.BashRange = 124
ATT.PreBashTime = 0.05
ATT.PostBashTime = 0.4
ATT.HoldTypeSprint = "physgun"

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "bash" and !wep:GetUBGL()	then	return "bash_bayo"		end
end

ATT.BashDamageHook = function(wep, dmg)
	if wep:GetIsSprinting() and !wep:GetUBGL() then
		return dmg * 4
	end
end
ATT.SpeedHookMelee = function(wep)
	if wep:GetIsSprinting() and !wep:GetUBGL() then
		return 1
	end
end

ATT.SprintPos = Vector(1, -3, 0.5)
ATT.SprintAng = Angle(3, -2, -35)
ATT.NearWallPos = Vector(0, -5, -4)
ATT.NearWallAng = Angle(0, 2, -15)
ATT.BobSprintMult = 0.5

ATT.BarrelLengthAdd = 12

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_barrel_bayo")

----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[26" Competition Barrel]]
ATT.CompactName = [[B. Comp]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Hardened long barrel designed for target shooting. Has a reduced rate of fire in favour of better range.
]]

ATT.SortOrder = 3
ATT.Category = "ucalpha_1014_barrel"
ATT.ActivateElements = {"b_2"}

ATT.SpreadMult = 0.85
ATT.RecoilMult = 0.9
ATT.RangeMinMult = 2
ATT.RangeMaxMult = 1.2

ATT.SwayMult = 1.2
ATT.AimDownSightsTimeMult = 1.1
ATT.RPMMult = 180/220

ATT.BarrelLengthAdd = 4

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_barrel_comp")

----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[14" Entry Barrel]]
ATT.CompactName = [[B. Skeleton]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Short barrel intended for breaching and close quarters use. Drastically increases pellet spread, but is much easier to manoeuvre.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_1014_barrel"
ATT.ActivateElements = {"b_3"}
ATT.ExcludeElements = {"m_2", "m_3"}

ATT.SpreadMult = 1.5
ATT.RecoilMult = 1.25
ATT.RangeMinMult = 0.8
ATT.RangeMaxMult = 0.8

ATT.SwayMult = 0.75
ATT.AimDownSightsTimeMult = 0.75
ATT.SpeedMult = 1.025
ATT.SpeedMultShooting = 1.15

ATT.BarrelLengthAdd = -4

ARC9.LoadAttachment(ATT, "myt_ucalpha_1014_barrel_short")

----------------------------------------------------------------------------------


-----------
-- Optic --
-----------


----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = "Eotech3"
ATT.CompactName = "EO3"
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[hwaet]]
ATT.SortOrder = 1

ATT.Model = "models/weapons/arc9/myt_uc/atts/optic_eotech.mdl"

ATT.Category = {"optic_ucalpha"}

-- Allows a custom sight position to be defined
ATT.Sights = {
	{
		Pos = Vector(0, 9, -1.5),
		Ang = Angle(0, 0, 0),
		Magnification = 1.1,
		ViewModelFOV = 60
	}
}

ATT.HoloSight = true
ATT.HoloSightReticle = Material("myt_uc/ud_holo.png", "mips smooth")
ATT.HoloSightSize = 500
ATT.HoloSightColorable = true

ATT.SwayAdd = 0.02
ATT.FreeAimRadiusMultSights = 0.25
ATT.SprintToFireTimeAdd = 0.035

ARC9.LoadAttachment(ATT, "myt_ucalpha_optic_eo")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = "ACOG"
ATT.CompactName = "cock"
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[hwaet]]
ATT.SortOrder = 1

ATT.Model = "models/weapons/arc9/myt_uc/atts/scope_acog.mdl"
ATT.ModelOffset = Vector(0, 0, -0.05)
ATT.Category = {"optic_ucalpha"}

-- Allows a custom sight position to be defined
ATT.Sights = {
	{
		Pos = Vector(0, 7.5, -1.65),
		Ang = Angle(0, 0, 0),
		Magnification = 1.5,
		ViewModelFOV = 40
	},
}

ATT.RTScope = true
ATT.RTScopeSubmatIndex = 0
ATT.RTScopeMagnification = 2.5
ATT.ScopeScreenRatio = 350/1080
ATT.RTScopeReticle = Material("myt_uc/uc_acog_reticle.png")
ATT.RTScopeNew_ReticleBlackBox = true
ATT.RTScopeReticleScale = 1
ATT.RTScopeColorable = true
ATT.RTScopeShadowIntensity = 7

ATT.Scale = 1

ATT.SwayAdd = 0.05
ATT.FreeAimRadiusMultSights = 0.1
ATT.AimDownSightsTimeAdd = 0.12
ATT.SprintToFireTimeAdd = 0.05

ARC9.LoadAttachment(ATT, "myt_ucalpha_optic_acog")






----------------------------------------------------------------------------------
-- UBW RPG --
----------------------------------------------------------------------------------
ATT = {}

local rpg_path = "arc9_ucalpha/rocket/"
local snd_common = "arc9_ucalpha/common/"

local rpg_tail = rpg_path .. "fire-dist-01.ogg", rpg_path .. "fire-dist-02.ogg", rpg_path .. "fire-dist-03.ogg", rpg_path .. "fire-dist-04.ogg", rpg_path .. "fire-dist-05.ogg", rpg_path .. "fire-dist-06.ogg"
local rpg_mech = rpg_path .. "mech-01.ogg", rpg_path .. "mech-02.ogg", rpg_path .. "mech-03.ogg", rpg_path .. "mech-04.ogg", rpg_path .. "mech-05.ogg", rpg_path .. "mech-06.ogg"


ATT.PrintName = [[Sawnoff RPG]]
ATT.CompactName = "RPG"
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Sawnoff and ziptied to a piece of clamp. Still a grenade innit. Causes devastating effect to yourself when firing.
]]
ATT.Pros = {}
ATT.Cons = {}
ATT.SortOrder = 0

ATT.Model = "models/weapons/arc9/myt_uc/atts/ubgl_rpg.mdl"
ATT.LHIK_Priority = 10
ATT.LHIK = true
ATT.ActivateElements = {"is_ubgl"}

ATT.IKAnimationProxy = {
	["fire_ubgl"] = {
		Source = "fire",
		EventTable = {
			{s = rpg_blast, t = 0},
			{s = rpg_mech, t = 0},
		},
	},
	["reload_ubgl"] = {
		Source = "reload",
		MinProgress = 0.9,
		FireASAP = true,
		EventTable = {
			{s =  snd_common .. "magpouch.ogg" ,	t = 10 / 30},
			{s =  rpg_path .. "tap.ogg" ,			t = 63 / 30},
			{s =  rpg_path .. "slide1.ogg" ,		t = 83 / 30},
			{s =  rpg_path .. "slide2.ogg" ,		t = 100 / 30},
			{s =  rpg_path .. "insert.ogg" ,		t = 103 / 30},
		},
	},
	["enter_ubgl"] = {
		Source = "to_armed"
	},
	["enter_ubgl_glempty"] = {
		Source = "to_armed_empty"
	},
	["exit_ubgl"] = {
		Source = "to_idle"
	},
	["exit_ubgl_glempty"] = {
		Source = "to_idle_empty"
	},
	["idle_ubgl"] = {
		Source = "idle_armed"
	},
	["idle_glempty"] = {
		Source = "idle_armed_empty"
	},
	["idle_ubgl_glempty"] = {
		Source = "idle_armed_empty"
	},
}

ATT.IKGunMotionQCA = 2
ATT.Hook_TranslateAnimation = function(wep, curanim)	
	if wep:Clip2() == 0 then
		if	curanim == "exit_ubgl" 		then	return "exit_ubgl_glempty"		end
		if	curanim == "enter_ubgl" 	then	return "enter_ubgl_glempty"		end
		if	curanim == "idle_ubgl" 		then	return "idle_ubgl_glempty"		end
	end
end

ATT.IKGunMotionOffset = Vector(0, 0, 0)
ATT.IKGunMotionOffsetAngle = Angle(0, -90, -90)

ATT.IKGunMotionMult = 0.5
ATT.IKGunMotionAngleMult = 0.5

ATT.Category = {"ubgl_ucalpha"}

ATT.AimDownSightsTimeMult = 1.1
ATT.SprintToFireTimeMult = 1.1

ATT.SprintToFireTimeAdd = 0.05
ATT.AimDownSightsTimeAdd = 0.02
ATT.SwayMult = 1.1

ATT.FreeAimRadiusUBGL = 3

ATT.UBGL = true
ATT.UBGLAmmo = "RPG_Round"
ATT.UBGLClipSize = 1
ATT.UBGLFiremode = 1
ATT.UBGLFiremodeName = "RPG"
ATT.UBGLChamberSize = 0
ATT.ShootVolumeUBGL = 110
ATT.RPMUBGL = 600

ATT.SpreadUBGL = 0.01

ATT.ShootEntUBGL = "arc9_ucalpha_rpg"
ATT.ShootEntForceUBGL = 10000
ATT.ShootSoundUBGL = {
	rpg_path .. "fire-01.ogg",
	rpg_path .. "fire-02.ogg",
	rpg_path .. "fire-03.ogg",
	rpg_path .. "fire-04.ogg",
	rpg_path .. "fire-05.ogg",
	rpg_path .. "fire-06.ogg",
}
ATT.HasSightsUBGL = true

ATT.MuzzleParticleUBGL = "muzzleflash_m79"

ATT.ModelOffset = Vector(-2.5, 0, 1)
ATT.ModelAngleOffset = Angle(0, 0, 0)

ATT.Sights = {
	{
		Pos = Vector(1.3, 12, -3),
		Ang = Angle(0, -3, 0),
		Magnification = 1.05,
		ViewModelFOV = 60,
		--CrosshairInSights = true,
		UBGLOnly = true,
	},
}

ATT.Hook_PrimaryAttack = function(wep)   
	if wep:GetUBGL() then
		local dmg = DamageInfo()
		dmg:SetDamage(math.Rand(20, 50))
		dmg:SetAttacker(wep:GetOwner())
		dmg:SetDamageType(DMG_BURN) 
		wep:GetOwner():TakeDamageInfo(dmg)
		wep:GetOwner():Ignite(math.Rand(1, 3))
		wep:GetOwner():ScreenFade( SCREENFADE.IN, Color( 255, 0, 0, 125), 2, 0 )
	end
end
ATT.ShootWhileSprintUBGL = false -- im not even sure if these are needed
ATT.BashWhileSprintUBGL = false -- better safe than sorry
ATT.ShootWhileSprintHook = function(self) -- disable sprint bash for stuff that supports it
	if self:GetUBGL() then
		return false
	end
end
ATT.BashWhileSprintHook = function(self)	
	if self:GetUBGL() then
		return false
	end
end

ATT.UBGLExclusiveSightsUBGL = true

ATT.BashDamageUBGL = 20
ATT.BashLungeRangeUBGL = 64
ATT.BashRangeUBGL = 64
ATT.PreBashTimeUBGL = 0.2
ATT.PostBashTimeUBGL = 0.4

ARC9.LoadAttachment(ATT, "myt_ucalpha_ubgl_rpg")

----------------------------------------------------------------------------------

-----------
-- Ammo --
-----------

ATT = {}

ATT.PrintName = [["DRGN" Dragon's Breath]]
ATT.CompactName = [[A. DRGN]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Novelty magnesium-based round that projects a spectacular jet of sparks and fire. Burning at over 1,800 °C, the blast isn't immediately lethal, but can easily set objects and people ablaze.

Only compatible with manual action or forced manual cycle converted shotguns due to a weak pressure curve.]]

ATT.ManualAction = true

ATT.SortOrder = 10
ATT.Category = "ucalpha_ammo_sg"
ATT.ActivateElements = {"is_pumpaction", "force_pumpaction"}

ATT.DamageType = DMG_BURN + DMG_BUCKSHOT
ATT.RecoilMult = 0.75
ATT.NumOverride = 30
ATT.HullSizeOverride = 5
ATT.PhysBulletGravityMult = 0.5

ATT.SpreadMult = 1.25
ATT.DamageMaxMult = 0.75
ATT.DamageMinMult = 0.5
ATT.PhysBulletMuzzleVelocityMult = 0.2
ATT.AlwaysPhysBulletOverride = true
ATT.RicochetChanceOverride = 0
ATT.PenetrationOverride = 0


ATT.ImpactDecal = "FadingScorch"

local direct_burn = {
	npc_zombie = true,
	npc_zombie_torso = true,
	npc_zombine = true,
	npc_fastzombie = true,
	npc_fastzombie_torso = true,
	npc_headcrab = true,
	npc_headcrab_fast = true,
	npc_headcrab_black = true,
	npc_headcrab_poison = true,
	npc_poisonzombie = true,
	npc_antlionguard = true,
	npc_antlionguardian = true,
	npc_barnacle = true,
}

local ignite_threshold = {
	-- instantly killed by fire
	npc_combine_s = 0.6,
	npc_metropolice = 0.6,

	-- loses a lot of hp on ignite
	npc_poisonzombie = 0.5,
}

ATT.Hook_BulletImpact = function(wep, data)
	-- legacy code from pawlyarms
	--[[local ent = data.tr.Entity
	if !IsValid(ent) then return end
	local d = DamageInfo()
	local inflictor = d:GetInflictor()
	if IsValid(ent.URBALPHA_BurnTag) and (ent.URBALPHA_BurnTime or 0) >= CurTime() and IsValid(inflictor) and inflictor:GetClass() == "entityflame" then
		d:SetAttacker(ent.UPLP_BurnTag)
		d:ScaleDamage(3)
	end

	local dur = 0
	local max_dur = 30
	if ent:IsPlayer() then
		dur = 4 / 30
		max_dur = 5
	elseif ent:IsNPC() or ent:IsNextBot() then
		-- burning will cause CC or even instant kill some NPCs so only burn if they're weak (or zombies)
		if ent:IsNextBot() or ent:Health() / ent:GetMaxHealth() <= (ignite_threshold[data.tr.Entity:GetClass()] or 1) then
			dur = 8 / 30
		end
	elseif ent:GetPhysicsObject():IsValid() then
		dur = Lerp(1 - ((ent:GetPhysicsObject():GetVolume() or 0) / 750000), 2, 10) / 30
	end
	if dur <= 0 then

		return
	end
	dur = Lerp(wep:GetDamageDeltaAtRange(data.range), dur, dur / 2)

	if IsValid(ent) then
		if vFireInstalled then
			CreateVFire(ent, data.tr.HitPos, data.tr.HitNormal, dur / 5)
		else
			ent.URBALPHA_BurnTag = wep:GetOwner()
			if (ent.URBALPHA_BurnTime or 0) < CurTime() then
				ent.URBALPHA_BurnTime = CurTime()
			end
			ent.URBALPHA_BurnTime = math.min(CurTime() + max_dur, ent.URBALPHA_BurnTime + dur)
			ent:Extinguish()
			ent:Ignite(ent.URBALPHA_BurnTime - CurTime())
			-- HL2 zombies ignore DMG_BURN damage, making pellets do no damage
			data.dmg:SetDamageType(direct_burn[data.tr.Entity:GetClass()] and DMG_BUCKSHOT or (DMG_BURN + DMG_BUCKSHOT))
		end
	end]]

	local ent = data.tr.Entity
	local owner = wep:GetOwner()
	local d = DamageInfo()
	local d2 = DamageInfo()

	d:SetAttacker( owner )
	-- HL2 zombies ignore DMG_BURN damage, making pellets do no damage
	--d:SetDamageType( DMG_BURN )
	d:SetDamageType(direct_burn[ent:GetClass()] and DMG_BUCKSHOT or (DMG_BURN + DMG_BUCKSHOT))

	--[[d2:SetDamage(ent:GetMaxHealth())
	d2:SetAttacker( owner )
	if ent:Health() / ent:GetMaxHealth() < 0.3 then
		ent:TakeDamageInfo( d2 )
	end]] 
	if IsValid(owner) and owner:IsPlayer() and !wep:GetUBGL() then
		if vFireInstalled then
			CreateVFire(ent, data.tr.HitPos, data.tr.HitNormal, 1)
		else
			if IsValid(ent) and (ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot()) then
				ent:Ignite(math.Rand(5, 20))
				ent:TakeDamageInfo( d )
				timer.Simple(math.Rand(2, 8), function()
					if not IsValid(ent) then return end
					ent:Extinguish()
				end)
			end
		end
	end
end

ATT.Hook_PhysBulletImpact = function(wep, data)
	local emitter = ParticleEmitter(data.tr.HitPos)
	if !IsValid(emitter) then return end

	local a = wep:GetDamageDeltaAtRange(data.bullet.Travelled)

	local dir = data.bullet.Vel:GetNormalized()
	local reflect = dir:Dot(data.tr.HitNormal) * 2 * data.tr.HitNormal - dir
	local vec = (reflect + VectorRand() * 0.1):GetNormalized()

	for i = 1, math.ceil(math.Rand(16, 32) * Lerp(a, 1, 0.25) ) do
		local ember = emitter:Add("effects/spark", data.tr.HitPos + VectorRand() * 4)
		ember:SetVelocity(VectorRand() * 300 - vec * math.Rand(100, 300) + Vector(0, 0, math.Rand(75, 150)))
		ember:SetGravity(Vector(0, 0, -600))
		ember:SetDieTime(math.Rand(0.6, 1.2))
		ember:SetStartAlpha(255)
		ember:SetEndAlpha(0)
		ember:SetStartSize(math.Rand(3, 6))
		ember:SetEndSize(0)
		ember:SetRoll(math.Rand(-180, 180))
		ember:SetRollDelta(math.Rand(-0.2, 0.2))
		ember:SetColor(255, Lerp(a, 220, 100), Lerp(a, 175, 0))
		ember:SetAirResistance(80)
		ember:SetLighting(false)
		ember:SetCollide(true)
		ember:SetBounce(0.5)
	end

	emitter:Finish()
end

ATT.HookC_DrawBullet = function(wep, bullet)
	if bullet.Travelled <= 72 then return false end
	local a = wep:GetDamageDeltaAtRange(bullet.Travelled)
	if a == 0 then return false end

	-- Do not try to keep emitting while time is frozen (singleplayer pause)
	if (bullet.LastTick or 0) == CurTime() then return false end
	bullet.LastTick = CurTime()

	local emitter = ParticleEmitter(bullet.Pos)
	if !IsValid(emitter) then return end

	local vec = bullet.Vel * engine.TickInterval()
	local count = math.ceil(vec:Length() / 12)

	local count2 = math.ceil(math.sqrt(count) / 3 * a)
	for j = 1, count2 do
		local p = bullet.Pos - vec * (j / count2) + VectorRand() * math.Clamp((CurTime() - bullet.StartTime) / 0.5, 0, 8)

		local spark = emitter:Add("effects/spark", p)
		spark:SetVelocity(VectorRand() * 100 + vec * 0.75)
		spark:SetGravity(Vector(math.Rand(-10, 10), math.Rand(-10, 10), -75))
		spark:SetDieTime(math.Rand(0.15, 0.2))
		spark:SetStartAlpha(255)
		spark:SetEndAlpha(0)
		spark:SetStartSize(math.Rand(3, 6))
		spark:SetEndSize(0)
		spark:SetRoll(math.Rand(-180, 180))
		spark:SetRollDelta(math.Rand(-0.2, 0.2))
		spark:SetColor(255, Lerp(a, 220, 100), Lerp(a, 175, 0))
		spark:SetAirResistance(50)
		spark:SetLighting(false)
		spark:SetCollide(true)
		spark:SetBounce(0.8)
	end

	emitter:Finish()
	bullet.RenderTick = (bullet.RenderTick or 0) + 1

	return false
end

ATT.MuzzleParticle = "muzzleflash_dragonbreath"
ARC9.LoadAttachment(ATT, "myt_ucalpha_ammo_sg_dragonbreath")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Overloaded Buckshot]]
ATT.CompactName = [[A. Overload]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Buckshot with more gunpowder and pellets than usual.

Only compatible with manual action or forced manual cycle converted shotguns due to a weak pressure curve.]]

ATT.ManualAction = true

ATT.SortOrder = 1
ATT.Category = "ucalpha_ammo_sg"
ATT.ActivateElements = {"is_pumpaction", "force_pumpaction"}

ATT.DamageType = DMG_BUCKSHOT
ATT.RecoilMult = 2
ATT.NumMult = 2

ATT.SpreadMult = 1.4
ATT.DamageMaxMult = 1.2
ATT.DamageMinMult = 1.2

ARC9.LoadAttachment(ATT, "myt_ucalpha_ammo_sg_overshot")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Explosive Slug]]
ATT.CompactName = [[A. Frag]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Single volatile pellet with explosive property.

Only compatible with manual action or forced manual cycle converted shotguns due to a weak pressure curve.]]

ATT.ManualAction = true

ATT.SortOrder = 8
ATT.Category = "ucalpha_ammo_sg"
ATT.ActivateElements = {"is_pumpaction", "force_pumpaction"}

ATT.SpreadMult = 0.6

ATT.ExplosionRadiusOverride = 250
ATT.ExplosionDamageOverride = 50
ATT.ImpactDecal = "FadingScorch"

ATT.Override_DamageType = DMG_BLAST + DMG_AIRBOAT
ATT.DamageType = DMG_BLAST + DMG_AIRBOAT

ATT.DamageMaxMult = 0.6
ATT.DamageMinMult = 0.8
ATT.NumOverride = 1
ATT.RecoilMult = 2
ATT.PhysBulletGravityMult = 1.3
ATT.PhysBulletMuzzleVelocityMult = 0.33333333
ATT.AlwaysPhysBulletOverride = true
ATT.RPMMult = 0.9

ATT.HookC_DrawBullet = function(wep, bullet)
	if bullet.Travelled <= 128 then return false end
	local a = Lerp(bullet.Travelled / 3000, 0, 1) or 0
	if a == 0 then return false end

	-- Do not try to keep emitting while time is frozen (singleplayer pause)
	if (bullet.LastTick or 0) == CurTime() then return false end
	bullet.LastTick = CurTime()

	local emitter = ParticleEmitter(bullet.Pos)
	if !IsValid(emitter) then return end

	local vec = bullet.Vel * engine.TickInterval()
	local count = math.ceil(vec:Length() / 8)

	local count2 = math.ceil(math.sqrt(count) / 3 * a)
	for j = 1, count2 do
		local p = bullet.Pos - vec * (j / count2) + VectorRand() * math.Clamp((CurTime() - bullet.StartTime) / 0.5, 0, 8)

		local spark = emitter:Add("effects/combinemuzzle1", p)
		spark:SetVelocity(VectorRand() * 4 + vec * 0.75)
		spark:SetGravity(Vector(math.Rand(-10, 10), math.Rand(-10, 10), -75))
		spark:SetDieTime(math.Rand(0.06, 0.12))
		spark:SetStartAlpha(200)
		spark:SetEndAlpha(0)
		spark:SetStartSize(math.Rand(2, 3))
		spark:SetEndSize(math.Rand(6, 9))
		spark:SetRoll(math.Rand(-180, 180))
		spark:SetRollDelta(math.Rand(-0.2, 0.2))
		spark:SetColor(255, 220, 220)
		spark:SetAirResistance(50)
		spark:SetLighting(false)
		spark:SetCollide(true)
		spark:SetBounce(0.8)
	end

	emitter:Finish()
	bullet.RenderTick = (bullet.RenderTick or 0) + 1

	return false
end

ATT.Hook_PhysBulletImpact = function(wep, data)
	local emitter = ParticleEmitter(data.tr.HitPos)
	if !IsValid(emitter) then return end

	local dir = data.tr.Normal
	local reflect = dir:Dot(data.tr.HitNormal) * 2 * data.tr.HitNormal - dir
	local vec = (reflect + VectorRand() * 0.1):GetNormalized()

	for i = 1, math.random(36, 48) do
		local ember = emitter:Add("effects/spark", data.tr.HitPos + VectorRand() * 4)
		ember:SetVelocity(VectorRand() * 900 - vec * math.Rand(200, 500) + Vector(0, 0, math.Rand(75, 150)))
		ember:SetGravity(Vector(0, 0, -1200))
		ember:SetDieTime(math.Rand(0.15, 0.5))
		ember:SetStartAlpha(255)
		ember:SetEndAlpha(0)
		ember:SetStartSize(math.Rand(3, 6))
		ember:SetEndSize(0)
		ember:SetRoll(math.Rand(-180, 180))
		ember:SetRollDelta(math.Rand(-0.2, 0.2))
		ember:SetColor(255, 255, 220)
		ember:SetAirResistance(350)
		ember:SetLighting(false)
		ember:SetCollide(true)
		ember:SetBounce(0.5)
	end

	for i = 1, 3 do
		local spark = emitter:Add("effects/fire_cloud" .. math.random(1, 2), data.tr.HitPos + VectorRand() * 4)
		spark:SetVelocity(VectorRand() * 32 - vec * math.Rand(100, 200))
		spark:SetGravity(Vector(math.Rand(-10, 10), math.Rand(-10, 10), -75))
		spark:SetDieTime(math.Rand(0.04, 0.12))
		spark:SetStartAlpha(20)
		spark:SetEndAlpha(0)
		spark:SetStartSize(math.Rand(30, 50))
		spark:SetEndSize(math.Rand(120, 150))
		spark:SetRoll(math.Rand(-180, 180))
		spark:SetRollDelta(math.Rand(-0.5, 0.5))
		spark:SetColor(255, 255, 255)
		spark:SetAirResistance(50)
		spark:SetLighting(false)
		spark:SetCollide(false)
		spark:SetBounce(0.8)
	end

	emitter:Finish()
end

ARC9.LoadAttachment(ATT, "myt_ucalpha_ammo_sg_frag")




----------------------------------------------------------------------------------


----------------------------------------------------------------------------------
----------------------------------------------------------------------------------

--- Glock ---

----------------------------------------------------------------------------------
----------------------------------------------------------------------------------
----------------
-- Slide --
----------------
ATT = {}

ATT.PrintName = [[Cyclone Slide]]
ATT.CompactName = [[S. Auto]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Automatic slide configuration capable of a very high rate of fire.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_glock_slide"
ATT.ActivateElements = {"s_auto"}
ATT.RPMMult = 1250/400

ATT.RPMHook = function(wep, stat)
	local heat = wep:GetHeatAmount() / wep:GetProcessedValue("HeatCapacity", true)
	return Lerp(heat, stat, stat * 0.7)
end

ATT.Firemodes = {
	{
		Mode = -1,
	},
}


ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_slide_auto")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Vented Slide]]
ATT.CompactName = [[S. Vented]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Side vented custom slide. Improves firerate and straightens recoil.
]]

ATT.SortOrder = 2
ATT.Category = "ucalpha_glock_slide"
ATT.ActivateElements = {"s_vent"}
ATT.RPMMult = 600/400
ATT.HeatPerShotMult = 0.8

ATT.RecoilUpMult = 1.1
ATT.RecoilSideMult = 0.75

ATT.SwayMult = 0.75
ATT.AimDownSightsTimeMult = 0.95

ATT.BarrelLengthAdd = -4

ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_slide_vent")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Compact Slide]]
ATT.CompactName = [[S. G26]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Popular for concealed carry. Reduced length means less holster to clear and improved handling, but more muzzle rise and terrible effective range.
]]

ATT.SortOrder = 3
ATT.Category = "ucalpha_glock_slide"
ATT.ActivateElements = {"s_26"}

ATT.SpreadMult = 1.5
ATT.RecoilMult = 1.25
ATT.RangeMinMult = 0.75
ATT.RangeMaxMult = 0.75

ATT.SwayMult = 0.75
ATT.AimDownSightsTimeMult = 0.85

ATT.BarrelLengthAdd = -4

ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_slide_compact")

----------------------------------------------------------------------------------
----------------
-- Mag --
----------------
----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[10-Round Mag]]
ATT.CompactName = [[M. 10]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Low-capacity magazine with a shorter magwell. The lighter load makes the weapon even more ergonomic.
]]

ATT.SortOrder = 10
ATT.Category = "ucalpha_glock_mag"
ATT.ActivateElements = {"m_10"}
ATT.ClipSize = 10
ATT.ReloadTimeMult = 0.9
ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "reload" 		then	return "reload_10"	end
	if	curanim == "reload_empty"	then	return "reload_empty_10"	end	
end

ATT.RecoilMult = 1.1
ATT.SwayMult = 0.9
ATT.AimDownSightsTimeMult = 0.9

ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_mag_10")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[33-Round Mag]]
ATT.CompactName = [[M. 33]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Extended stick magazine. Heavier and throws off weapon balance, but does allow for longer firing.
]]

ATT.SortOrder = 33
ATT.Category = "ucalpha_glock_mag"
ATT.ActivateElements = {"m_33"}
ATT.ClipSize = 33

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "reload" 		then	return "reload_33"	end
	if	curanim == "reload_empty"	then	return "reload_empty_33"	end	
end

ATT.SwayMult = 1.5

ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_mag_33")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[21-Round Mag]]
ATT.CompactName = [[M. 21]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Custom extended magazine, jam a few more rounds in with minimal drawbacks.
]]

ATT.SortOrder = 21
ATT.Category = "ucalpha_glock_mag"
ATT.ActivateElements = {"m_21"}
ATT.ClipSize = 21
ATT.ReloadTimeMult = 1.1
ATT.SwayMult = 1.2

ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_mag_21")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[100-Round Mag]]
ATT.CompactName = [[M. 100]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Twin-drum magazine ideal for suppressive fire. Bulky construction and high ammo capacity substantially increases weight and shifts the weapon's centre of balance.
]]

ATT.SortOrder = 100
ATT.Category = "ucalpha_glock_mag"
ATT.ActivateElements = {"m_100"}
ATT.ClipSize = 100

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "reload" 		then	return "reload_100"	end
	if	curanim == "reload_empty"	then	return "reload_empty_100"	end	
end

ATT.LHIK = true
ATT.LHIK_Priority = 0.01
 
ATT.Scale = 1
ATT.ModelOffset = Vector(-18.8, -2, 6.8)
ATT.ModelAngleOffset = Angle(0, 0, 0)

ATT.SpeedMult = 0.95
ATT.SwayMult = 3
ATT.AimDownSightsTimeMult = 1.2

ATT.Model = "models/weapons/arc9/myt_uc/atts/c_mini_100_lhik.mdl"

ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_mag_100")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Tactical Sight]]
ATT.CompactName = [[I. Tac]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[wickerman
]]

ATT.SortOrder = 0.1
ATT.Category = "ucalpha_glock_irons"
ATT.ActivateElements = {"i_tac"}


ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_irons_tac")

----------------------------------------------------------------------------------
----------------
-- Barrel --
----------------
----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[Vented Barrel]]
ATT.CompactName = [[B. Vented]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Compensator cuts allow heat to regulate. Worsens horizontal recoil

Vented barrel <color=255,100,100>cannot be audiably suppressed</color>.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_glock_barrel"
ATT.ActivateElements = {"b_vent"}

ATT.ShootSoundSilenced = "arc9_ucalpha/glock/fire.ogg"
ATT.Silencer = false
ATT.RecoilSideMult = 1.5

ATT.HeatDelayTimeMult = 0.75
ATT.HeatDissipationMult = 2
ATT.HeatPerShotMult = 33/48
ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_barrel_vent")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Long Barrel]]
ATT.CompactName = [[B. Long]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Extraordinarily long extended barrel improves range but is significantly worse at dissipating heat.
]]

ATT.SortOrder = 2
ATT.Category = "ucalpha_glock_barrel"
ATT.ActivateElements = {"b_long"}

ATT.HeatDelayTimeMult = 1.15
ATT.HeatDissipationMult = 0.75
ATT.HeatPerShotMult = 33/25

ATT.RecoilSideMult = 0.8
ATT.SpreadMult = 0.25
ATT.RangeMinMult = 3
ATT.RangeMaxMult = 3

ATT.SwayMult = 2
ATT.AimDownSightsTimeMult = 1.75
ATT.BarrelLengthAdd = 32
ATT.Element = {
    AttPosMods = {
        [3] = { -- slot index
            Pos = Vector(0, -0.1, 5.8),
        }
    }
}

ARC9.LoadAttachment(ATT, "myt_ucalpha_glock_barrel_long")

----------------------------------------------------------------------------------


----------------------------------------------------------------------------------
----------------------------------------------------------------------------------

--- UZI ---

----------------------------------------------------------------------------------
----------------------------------------------------------------------------------
----------------
-- Mag --
----------------
----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[21-Round Mag]]
ATT.CompactName = [[M. 21]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Low-capacity flush magazine increases ergonomic.
]]

ATT.SortOrder = 21
ATT.Category = "ucalpha_uzi_mag"
ATT.ActivateElements = {"m_21"}
ATT.ClipSize = 21

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "reload" 		then	return "reload_16"	end
	if	curanim == "reload_empty"	then	return "reload_empty_16"	end	
end

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_mag_21")

----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[16-Round .41 Action Express Mag]]
ATT.CompactName = [[M. AE]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[High power calibre configuration.
]]

ATT.SortOrder = 16
ATT.Category = "ucalpha_uzi_mag"
ATT.ActivateElements = {"m_ae"}
ATT.ClipSize = 16

ATT.DamageMaxMult = 1.5
ATT.DamageMinMult = 2
ATT.RPMMult = 0.75
ATT.SpreadMult = 1.1
ATT.RecoilMult = 1.25
ATT.HeatDelayTimeMult = 0.75
ATT.HeatDissipationMult = 0.75
ATT.HeatPerShotMult = 2
ATT.PenetrationMult = 5
ATT.FirstShootSound = "arc9_ucalpha/uzi/fire_ae.ogg"
ATT.ShootSound = "arc9_ucalpha/uzi/fire_ae.ogg"

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "reload" 		then	return "reload_ae"	end
	if	curanim == "reload_empty"	then	return "reload_empty_16"	end	
end

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_mag_ae")

----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[42-Round Mag]]
ATT.CompactName = [[M. 42]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Long extended magazine.
]]

ATT.SortOrder = 42
ATT.Category = "ucalpha_uzi_mag"
ATT.ActivateElements = {"m_42"}
ATT.ClipSize = 42

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "reload" 		then	return "reload_41"	end
	if	curanim == "reload_empty"	then	return "reload_empty_41"	end	
end

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_mag_42")

----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[100-Round Mag]]
ATT.CompactName = [[M. 100]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Twin-drum magazine allowing for a long period between reloads, but harms the weapon's ergonomics significantly.
]]

ATT.SortOrder = 100
ATT.Category = "ucalpha_uzi_mag"
ATT.ActivateElements = {"m_100"}
ATT.ClipSize = 100

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "reload" 		then	return "reload_100"	end
	if	curanim == "reload_empty"	then	return "reload_empty_100"	end	
end

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_mag_100")

----------------------------------------------------------------------------------
----------------
-- Frame --
----------------
----------------------------------------------------------------------------------
ATT = {}

ATT.PrintName = [[16" Patrol Barrel]]
ATT.CompactName = [[F. Patrol]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Elongated barrel and wooden handguard kit. Substantially improves range and recoil, at the cost of firerate.
]]

ATT.SortOrder = 3
ATT.Category = "ucalpha_uzi_frame"
ATT.ActivateElements = {"f_patrol"}
ATT.RPMMult = 500/600

ATT.SpreadMult = 0.5
ATT.RecoilMult = 0.75
ATT.RangeMinMult = 1.25
ATT.RangeMaxMult = 1.5

ATT.SwayMult = 2
ATT.AimDownSightsTimeMult = 1.25

ATT.HeatDelayTimeMult = 0.9
ATT.HeatDissipationMult = 0.9
ATT.HeatPerShotMult = 35/28

ATT.DamageMaxMult = 1.2
ATT.DamageMinMult = 1.1

ATT.RangeMinMult = 2
ATT.RangeMaxMult = 3

ATT.BarrelLengthAdd = 8

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_frame_patrol")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[8" Mini Barrel]]
ATT.CompactName = [[F. Mini]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Compact frame with a higher firerate.
]]

ATT.SortOrder = 2
ATT.Category = "ucalpha_uzi_frame"
ATT.ActivateElements = {"f_mini", "rpm_overheatlerp"}
ATT.RPMMult = 800/600

ATT.LHIK = true
ATT.LHIK_Priority = 0.01

ATT.BarrelLengthAdd = -4

ATT.Scale = 1
ATT.ModelOffset = Vector(-23, -2.6, 3.6)
ATT.ModelAngleOffset = Angle(0, 0, 0)
ATT.Model = "models/weapons/arc9/myt_uc/atts/c_micro_lhik.mdl"

ATT.HeatDelayTimeMult = 1.2
ATT.HeatDissipationMult = 1.1

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_frame_mini")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[4.6" Micro Barrel]]
ATT.CompactName = [[F. Micro]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Extremely compact frame with a significant increase to firerate. It is considered pistol-length.

Gains the ability to <color=255,200,100>bash whilst sprinting</color>.
Bashing <color=255,100,100>loses knockback</color>.
Bashing gains a <color=255,200,100>chance to disarm</color>.
Sprint Bash deals <color=255,200,100>double</color> damage.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_uzi_frame"
ATT.ActivateElements = {"f_micro", "pistol_length", "rpm_overheatlerp"}
ATT.RPMMult = 1200/600

ATT.SpreadMult = 1.5
ATT.RecoilUpMult = 3
ATT.RecoilSideMult = 1.25
ATT.RangeMinMult = 0.5
ATT.RangeMaxMult = 0.5

ATT.SwayMult = 0.9
ATT.AimDownSightsTimeMult = 0.85

ATT.BarrelLengthAdd = -8

ATT.LHIK = true
ATT.LHIK_Priority = 0.01
--ATT.DeployTimeMult = 1.4 -- does this fucking work
ATT.Scale = 1
ATT.ModelOffset = Vector(-23, -2.6, 3.6)
ATT.ModelAngleOffset = Angle(0, 0, 0)
ATT.PreBashTime = 0.25
ATT.PostBashTime = 0.5
ATT.Model = "models/weapons/arc9/myt_uc/atts/c_mini_lhik.mdl"
ATT.DrawFunc = function(swep, model) 
	if swep:GetElements()["m_100"] then -- ball sack has a different grip, im pretty sure this was in arccw too but update broke it or they havent gone insane like me
		model:SetModel("models/weapons/arc9/myt_uc/atts/c_mini_100_lhik.mdl")
	else
		model:SetModel("models/weapons/arc9/myt_uc/atts/c_mini_lhik.mdl")
	end
end

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "bash" 		then	return "bash_pistol"		end
end
ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_frame_micro")

----------------------------------------------------------------------------------
----------------
-- Stock --
----------------
----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Wood Stock]]
ATT.CompactName = [[S. Wood]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[A solid, non-foldable stock made of wood. Old-fashioned and very sturdy, though less compact.
]]

ATT.SortOrder = 3
ATT.Category = "ucalpha_uzi_stock"
ATT.ActivateElements = {"s_wood"}

ATT.RecoilUpMult = 0.75
ATT.RecoilSideMult = 0.5

ATT.SwayMult = 0.5
ATT.AimDownSightsTimeMult = 1.25

ATT.BashDamageMult = 1.35

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_stock_wood")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Polymer Stock]]
ATT.CompactName = [[S. Polymer]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[A solid, non-foldable stock made of polymer. Provides decent recoil reduction and doesn't weigh as much as a full wooden stock.
]]

ATT.SortOrder = 2
ATT.Category = "ucalpha_uzi_stock"
ATT.ActivateElements = {"s_poly"}

ATT.RecoilUpMult = 0.85
ATT.RecoilSideMult = 0.75

ATT.SwayMult = 0.75
ATT.AimDownSightsTimeMult = 1.15

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_stock_poly")

----------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Folded Stock]]
ATT.CompactName = [[S. Folded]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Tuck in the folding stock, making the weapon easier to manoeuvre but less controllable.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_uzi_stock"
ATT.ActivateElements = {"s_folded"}
ATT.Free = true

ATT.RecoilUpMult = 1.15
ATT.RecoilSideMult = 1.25

ATT.SwayMult = 1.5
ATT.AimDownSightsTimeMult = 0.85

ARC9.LoadAttachment(ATT, "myt_ucalpha_uzi_stock_folded")

----------------------------------------------------------------------------------


----------------------------------------------------------------------------------
----------------------------------------------------------------------------------

--- M79 ---

----------------------------------------------------------------------------------
----------------------------------------------------------------------------------

----------------
-- Barrel --
----------------
--------------------------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Alofs Configuration]]
ATT.CompactName = [[B. Alofs]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Oversized alofs tube with a magic ejector what automatically extract those big spent spells that definitely would not work. Held together by zipties and a dream.

Stores 3 more bullets in a second repurposed chamber tube.
]]

ATT.SortOrder = 10
ATT.Category = "ucalpha_m79_barrel"
ATT.ActivateElements = {"b_alofs"}

ATT.ShotgunReload = true

ATT.ClipSize = 3
ATT.ChamberSize = 1 -- really does not matter lol

ATT.BulletBones = { -- how the fuck this work, one in the barrel, one in the rotating tube thing, and two(?) in the actual tube ?
    [3] = "m79_alofs_ammo",
    [2] = "m79_alofs_ammo",
    [1] = "m79_alofs_ammo",
    [0] = "m79_alofs_ammo",
}

ATT.LHIK = true -- the fucking thumb sticking out 
ATT.LHIK_Priority = 0.01
--ATT.DeployTimeMult = 1.4 -- does this fucking work
ATT.Scale = 1
ATT.ModelOffset = Vector(-25, -3.4, 3.3)
ATT.ModelAngleOffset = Angle(0, 0, 0)
ATT.PreBashTime = 0.25
ATT.PostBashTime = 0.5
ATT.Model = "models/weapons/arc9/myt_uc/atts/c_m79_short_lhik.mdl"

ARC9.LoadAttachment(ATT, "myt_ucalpha_m79_barrel_alofs")
--------------------------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Sawnoff Barrel]]
ATT.CompactName = [[B. Short]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Penzannce Limited. This short barrel improves agility at the cost of precision and projectile range.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_m79_barrel"
ATT.ActivateElements = {"b_short", "nofg"}

ATT.LHIK = true
ATT.LHIK_Priority = 0.01
--ATT.DeployTimeMult = 1.4 -- does this fucking work
ATT.Scale = 1
ATT.ModelOffset = Vector(-28, -3.4, 3.2)
ATT.ModelAngleOffset = Angle(0, 0, 0)
ATT.PreBashTime = 0.25
ATT.PostBashTime = 0.5
ATT.Model = "models/weapons/arc9/myt_uc/atts/c_m79_short_lhik.mdl"

ARC9.LoadAttachment(ATT, "myt_ucalpha_m79_barrel_short")
--------------------------------------------------------------------------------------------------
----------------
-- Stock --
----------------
--------------------------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Polymer Stock]]
ATT.CompactName = [[S. Poly]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Penzannce Polytechnics. Replaced ALL of the wood with polymer material, drastically reduces the weight but adds quite a hefty kick back.
]]

ATT.SortOrder = 2
ATT.Category = "ucalpha_m79_stock"
ATT.ActivateElements = {"s_1"}

ATT.RecoilMult = 1.25
ATT.AimDownSightsTimeMult = 0.9

ARC9.LoadAttachment(ATT, "myt_ucalpha_m79_stock_poly")
--------------------------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Sawnoff Stock]]
ATT.CompactName = [[B. Short]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Sawing off the wooden stock and leaving only a grip massively increases the agility of the weapon, but also makes it difficult to fire accurately or controllably.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_m79_stock"
ATT.ActivateElements = {"s_2"}

ATT.SpreadMult = 1.1
ATT.RecoilMult = 1.5
ATT.AimDownSightsTimeMult = 0.75
ATT.SwayMult = 3

ARC9.LoadAttachment(ATT, "myt_ucalpha_m79_stock_short")
--------------------------------------------------------------------------------------------------
----------------
-- Munition --
----------------
--------------------------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Caseless Munition]]
ATT.CompactName = [[A. VOG]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Russian caseless VOG-25 grenades converted for use in regular tubes.
Without the need to remove an empty case, these can be reloaded faster; but the caseless design also means less propellant and less explosive power.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_ammo_gl"
ATT.ActivateElements = {"a_vog"}
ATT.ShootEnt = "arc9_ucalpha_vog"
ATT.ShellModel = nil
ATT.ShellScale = 0 --i dont think you can just set shell model to nil
ATT.ShellSmoke = false

ATT.Hook_TranslateAnimation = function(wep, curanim)
	if	curanim == "reload_empty" 	then	return "reload_caseless"	end
end

ARC9.LoadAttachment(ATT, "myt_ucalpha_m79_ammo_vog")
--------------------------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Incendiary Munition]]
ATT.CompactName = [[A. Inc]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[wawawawa.
]]

ATT.SortOrder = 2
ATT.Category = "ucalpha_ammo_gl"
ATT.ShootEnt = "arc9_ucalpha_40mm_incendiary"

ARC9.LoadAttachment(ATT, "myt_ucalpha_m79_ammo_incendiary")
--------------------------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[Airburst Munition]]
ATT.CompactName = [[A. Airburst]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[wuawauwauwwa.
]]

ATT.SortOrder = 2
ATT.Category = "ucalpha_ammo_gl"
ATT.ShootEnt = "arc9_ucalpha_40mm_airburst"

ARC9.LoadAttachment(ATT, "myt_ucalpha_m79_ammo_airburst")
--------------------------------------------------------------------------------------------------

ATT = {}

ATT.PrintName = [[0 Gauge Buckshot]]
ATT.CompactName = [[A. BUCK]]
ATT.Icon = Material("myt_uc/att_blank.png", "mips smooth")
ATT.Description = [[Oversized buckshot at effectively 0 gauge for close encounters.
]]

ATT.SortOrder = 1
ATT.Category = "ucalpha_ammo_gl"
ATT.ActivateElements = {"a_sg"}

ATT.ShootEnt = false
ATT.Num = 20
ATT.SpreadMult = 1.2
ATT.RecoilUpMult = 2
ATT.RecoilSideMult = 2.5
ATT.SpreadMultSights = 70/30

ATT.ShootSound = "arc9_ucalpha/m79/gl_fire_buck.ogg"
ATT.DistantShootSound = "arc9_ucalpha/m79/gl_fire_buck_dist.ogg"

ATT.ShellModel = "models/weapons/shotgun_shell.mdl"
ATT.ShellScale = 1.5

ARC9.LoadAttachment(ATT, "myt_ucalpha_m79_ammo_sg")
--------------------------------------------------------------------------------------------------