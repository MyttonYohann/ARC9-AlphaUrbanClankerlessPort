AddCSLuaFile()

SWEP.Base = "arc9_base"

SWEP.Spawnable = true
SWEP.Category = "ARC9 - Urban Redevelopment"
--SWEP.SubCategory = "1DickGay"

SWEP.PrintName = "The Red Admiral"
SWEP.TrueName = "RPG-7"

SWEP.Class = "Grenade Launcher"
SWEP.Trivia = {
	["Country of Origin"] = [[i dont bloody know]],
	["Manufacturer"] = [[i dont bloody know]],
	["Calibre"] = "i dont bloody know",
}

SWEP.Credits = {
	["Original Mod"] = [[Polyarms by Darsu and Co.]],
	["Assets"] = [[L4D2 mod by multo]],
	["Animation"] = [[Dummified, edited by Mytton]],
	["Sounds"] = [[rzenith]],
}

SWEP.Description = [[shit.]]

SWEP.ViewModel = "models/weapons/arc9/myt_uc/c_rpg.mdl"
SWEP.WorldModel = "models/weapons/arc9/myt_uc/c_rpg.mdl"

SWEP.Slot = 4

SWEP.MirrorVMWM = true
SWEP.WorldModelMirror = "models/weapons/arc9/myt_uc/c_rpg.mdl"
SWEP.WorldModelOffset = {
	Pos = Vector(0, 0, 0),
	Ang = Angle(0, 0, 0),
	TPIKPos = Vector(-12, 6, -4.5),
	TPIKAng = Angle(-6, 0, 180),
	TPIKPosSightOffset = Vector(4, -0.5, -3),
	TPIKPosReloadOffset = Vector(0, 0, 0),
	TPIKAngReloadOffset = Angle(0, 0, 0),

	Scale = 1
}
SWEP.MirrorVMWMHeldOnly = false

-------------------------- DAMAGE PROFILE

-- back blast
SWEP.Hook_PrimaryAttack = function(wep)
	local owner = wep:GetOwner()
	local d = DamageInfo()
	d:SetDamage( 80 )
	d:SetAttacker( owner )
	d:SetDamageType( DMG_BURN )
	if IsValid(owner) and owner:IsPlayer() and !wep:GetUBGL() then
		for _,v in ipairs(ents.FindInCone(wep:GetPos(),owner:EyeAngles():Forward() * -1, 128 , math.cos( math.rad( 60 ) ) )) do
			if IsValid(v.Entity) and (v.Entity:IsNPC() or v.Entity:IsPlayer() or v.Entity:IsNextBot()) then
				v.Entity:Ignite(math.Rand(5, 10))
				v.Entity:TakeDamageInfo( d )
			end
		end	
	end
end

-- these dont matter btw
SWEP.DamageMax = 18 -- 5 pellets to kill
SWEP.DamageMin = 6 -- land 10 pellets to kill

SWEP.RangeMin = 10 / ARC9.HUToM
SWEP.RangeMax = 50 / ARC9.HUToM

SWEP.Penetration = 1 -- Units of wood that can be penetrated by this gun.

-------------------------- ENTITY LAUNCHING

SWEP.ShootEnt = "arc9_ucalpha_rpg"

-------------------------- PHYS BULLET BALLISTICS

SWEP.PhysBulletMuzzleVelocity = 350 / ARC9.HUToM
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.15


-------------------------- MAGAZINE

SWEP.Ammo = "RPG_round" -- What ammo type this gun uses.

SWEP.ChamberSize = 0 -- The amount of rounds this gun can chamber.
SWEP.ClipSize = 1 -- Self-explanatory.
SWEP.SupplyLimit = 8 -- Amount of magazines of ammo this gun can take from an ARC9 supply crate.
SWEP.SecondarySupplyLimit = 2 -- Amount of reserve UBGL magazines you can take.

SWEP.ReloadInSights = false -- This weapon can aim down sights while reloading.

SWEP.ShotgunReload = false
SWEP.ManualAction = true
SWEP.ManualActionNoLastCycle = true
SWEP.CanReloadWhileUnCycled = true

-------------------------- FIREMODES
SWEP.Num = 1
SWEP.RPM = 220

-- Works different to ArcCW

-- -1: Automatic
-- 0: Safe. Don't use this for safety.
-- 1: Semi.
-- 2: Two-round burst.
-- 3: Three-round burst.
-- n: n-round burst.
SWEP.Firemodes = {
	{
		Mode = 1,
	},
}

-------------------------- RECOIL

SWEP.RecoilPatternDrift = 5

-- General recoil multiplier
SWEP.Recoil = 4

-- These multipliers affect the predictible recoil by making the pattern taller, shorter, wider, or thinner.
SWEP.RecoilUp = 1 -- Multiplier for vertical recoil
SWEP.RecoilSide = 2 -- Multiplier for vertical recoil

SWEP.RecoilPerShot = 0.24

-------------------------- SPREAD

SWEP.Spread = 1/30

SWEP.SpreadAddRecoil = 0.005 -- Applied per unit of recoil.
SWEP.RecoilModifierCap = 10

SWEP.SpreadAddMove = 1/70
SWEP.SpreadAddMidAir = 1/970
SWEP.SpreadMultHipFire = 100/30
SWEP.SpreadMultCrouch = 0.5

SWEP.SpreadMultSights = 1
SWEP.RecoilModifierCapSights = 2.5
SWEP.RecoilModifierCapCrouch = 5

-------------------------- HANDLING

SWEP.FreeAimRadius = 6
SWEP.FreeAimRadiusSights = 3
SWEP.Sway = 1

SWEP.SwayMultMidAir = 2
SWEP.SwayAddMove = 0.5
SWEP.SwayMultMove = 1.5
SWEP.SwayMultCrouch = 0.5
SWEP.SwayMultShooting = 1.5
SWEP.SwayMultSights = 0.4

SWEP.AimDownSightsTime = 0.6
SWEP.SprintToFireTime = 0.5

SWEP.SpeedMult = 1
SWEP.SpeedMultSights = 0.75
SWEP.SpeedMultShooting = 0.6
SWEP.SpeedMultMelee = 0.75
SWEP.SpeedMultCrouch = 1

-------------------------- MELEE

SWEP.Bash = true
SWEP.PrimaryBash = false

SWEP.BashDamage = 20
SWEP.BashLungeRange = 0
SWEP.BashRange = 50
SWEP.PreBashTime = 0.25
SWEP.PostBashTime = 0.55
SWEP.BashWhileSprint = true
SWEP.ShootWhileSprint = true
SWEP.DynamicConditions = {
    ["Recoil"] = true,
    ["ShootWhileSprint"] = true,
}
-- you cant fucking use bashwhilespring WITHOUT shootwhilesprint
SWEP.ShootWhileSprintHook = function(self)
	if !self:GetOwner():KeyDown(IN_USE) then
		return false
	end
end
SWEP.BashDamageHook = function(wep, dmg)
	if wep:GetIsSprinting() and !wep:GetUBGL() then
		return dmg * 2
	end 
end

-------------------------- TRACERS

SWEP.TracerNum = 1 -- Tracer every X
SWEP.TracerColor = Color(255, 225, 200) -- Color of tracers. Only works if tracer effect supports it. For physical bullets, this is compressed down to 9-bit color.

-------------------------- POSITIONS

SWEP.IronSights = {
	Pos = Vector(-3.79, -8, -3.5),
	Ang = Angle(0,0,-30),
	Midpoint = { -- Where the gun should be at the middle of it's irons
		Pos = Vector(0, 15, -4),
		Ang = Angle(0, 0, -45),
	},
	Magnification = 1.1,
	CrosshairInSights = false
}

SWEP.Crosshair = true
SWEP.PeekPos = Vector(1.5, 3, 0.5)
SWEP.PeekAng = Angle(0, 0, 10)

SWEP.BipodPos = Vector(-2.58, 0, 1)
SWEP.BipodAng = Angle(0, 0, -5)

SWEP.SprintPos = Vector(-1, -4, -2)
SWEP.SprintAng = Angle(2, -12, -20)

SWEP.ViewModelFOVBase = 70
SWEP.ActivePos = Vector(0, -1, 0)
SWEP.ActiveAng = Angle(0, 0, 0)

SWEP.CrouchPos = Vector(-0.2, -0.5, -1.5)
SWEP.CrouchAng = Angle(0, 0, -7)

SWEP.CustomizeAng = Angle(90, 10, 0)
SWEP.CustomizePos = Vector(16, 40, 5)
SWEP.CustomizeSnapshotFOV = 110
SWEP.CustomizeNoRotate = false

SWEP.CustomizeRotateAnchor = Vector(12, -2.55, -2.23)

SWEP.StandardPresets = {
}

-------------------------- HoldTypes

SWEP.HoldType = "rpg"
SWEP.HoldTypeSprint = "passive"
SWEP.HoldTypeHolstered = "passive"
SWEP.HoldTypeSights = "rpg"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeBlindfire = "pistol"

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = false
SWEP.AnimDraw = false
SWEP.BarrelLength = 48
-------------------------- EFFECTS

SWEP.MuzzleParticle = "muzzleflash_m79"
SWEP.MuzzleEffectQCA = 1

SWEP.CaseEffectQCA = 2
SWEP.ShellModel = "models/items/ar2_grenade.mdl" -- placeholder
SWEP.ShellCorrectAng = Angle(0, 0, 0)
SWEP.ShellScale = 1
SWEP.ShellPhysBox = Vector(0.5, 0.5, 2)
SWEP.NoShellEject = false
SWEP.NoShellEjectManualAction = true

SWEP.CamQCA = 3
SWEP.CamOffsetAng = Angle(0, 0, 90)

-------------------------- SOUNDS

local path1 = "arc9_ucalpha/870/"
local path = "arc9_ucalpha/rocket/"
local common = "arc9_ucalpha/common/"
SWEP.ShootSound = {
path .. "fire-01.ogg",
path .. "fire-02.ogg",
path .. "fire-03.ogg",
path .. "fire-04.ogg",
path .. "fire-05.ogg",
path .. "fire-06.ogg",
}
--SWEP.ShootSoundSilenced = path .. "fire_supp.ogg" -- not real
SWEP.DistantShootSound = path .. "gl_fire_dist.ogg"
SWEP.DryFireSound =  path1 .. "eject.ogg"

SWEP.FiremodeSound = "arc9/firemode.ogg"

SWEP.Animations = {
	["idle"] = {
		Source = "idle",
	},
	["draw"] = {
		Source = "draw",
		FireASAP = true,
		MinProgress = 0.35,
	},
	["ready"] = {
		Source = "equip",
		EventTable = {
			{s = path .. "cock.ogg",  t = 5/30},
			{s = common .. "shoulder.ogg",  t = 0.75},
		},
		IKTimeLine = {
		{ t = 0, lhik = 1, rhik = 0, }, { t = 0.6, lhik = 1, rhik = 0, },{ t = 1, lhik = 1, rhik = 1, },
		},
		FireASAP = true,
		MinProgress = 0.6,
	},
	["holster"] = {
		Source = "holster",
	},
	["fire"] = {
		Source = "fire",
	},
	["reload_empty"] = {
		Source = "reload",
		IKTimeLine = {  { t = 0, lhik = 1, rhik = 1, },{ t = 0.1, lhik = 0, rhik = 1, }, { t = 0.45, lhik = 0, rhik = 1, }, { t = 0.6, lhik = 1, rhik = 1, }, { t = 1, lhik = 1, rhik = 1, },},
		EventTable = {
			{s = path .. "slide1.ogg",  t = 28/30},
			{s = path .. "slide2.ogg",  t = 32/30},
			{s = path .. "tap.ogg",  t = 42/30},
			{s = path .. "insert.ogg",  t = 48/30},
			{s = path .. "cock.ogg",  t = 80/30},
			{s = common .. "shoulder.ogg",  t = 86/30},
		},
		FireASAP = true,
		RefillProgress = 14/30,
		MinProgress = 22/30,
		MagSwapTime = 20/30,
	}, 
	["bash"] = {
		Source = {"melee"},
		IKTimeLine = {{ t = 0, lhik = 1, rhik = 1, }, { t = 0.2, lhik = 1, rhik = 0, }, { t = 0.4, lhik = 1, rhik = 0, },{ t = 0.7, lhik = 1, rhik = 1, },},
	},
}

SWEP.Hook_BlockHasAnimation = function (wep, anim) -- use normal bash fuction if in UBGL
	if anim == "bash" and wep:GetUBGL() then return false end
end
SWEP.BulletBones = {
    [1] = "rocket",
}

-------------------------- ATTACHMENTS

SWEP.DefaultBodygroups = "00000000000000"

SWEP.AttachmentElements = {
	["fg_rail"] = 	{ Bodygroups = { {3, 1}, },}, 
	["ubgl_rail"] = { Bodygroups = { {4, 1}, },},   
}
 
SWEP.Attachments = {
	{
		PrintName = "Optic",
		DefaultName = "None",
		InstalledElements = {"rail_def", "has_optic"},

		DefaultIcon = Material("arc9/def_att_icons/optic.png"),
		Category = {"optic_ucalpha", "eft_optic_medium", "csgo_optic"},
		Bone = "body",
		Pos = Vector(0, -3.55, 2.8),
		Ang = Angle(90, 0, -90),
	},
	{
		PrintName = "Foregrip",
		DefaultName = "None",
		InstalledElements = {"fg_rail"},

		DefaultIcon = Material("arc9/def_att_icons/grip.png"),
		ExcludeElements = {"nofg"},
		Category = {"eft_foregrip_small"},
		Bone = "body",
		Pos = Vector(0, 2, -6),
		Ang = Angle(90, 0, -90),
		MergeSlots = {3},
	},
	{   --3 ubgl
		PrintName = "",
		DefaultName = "",
		Hidden = true,
		InstalledElements = {"ubgl_rail"},
		ExcludeElements = {"ubgl_magwell"},
		
		Category = {"ubgl_ucalpha"},
		Bone = "body",
		Pos = Vector(0, 1.5, 7.1),
		Ang = Angle(90, 0, -90),
	}, 
	{
		PrintName = "Ammo Type",
		DefaultName = "Cockit",

		--ExcludeElements = {""},
		Category = {"ucalpha_ammo_rpg"},
		Bone = "body",
		Pos = Vector(0, -2, -4),
		Ang = Angle(90, 0, -90),
	},
}