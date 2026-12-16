return function(I, set, CS, ROOT_PARENT)
I[1] = Instance.new("ModuleScript")
I[1].Name = "MainModule"
set(I[1], "Source", "")
pcall(function() I[1].Source ..= "return {\
	IWBload = function(playerName)\
		local Players = game:GetService(\"Players\")\
		local player = Players:FindFirstChild(playerName)\
\
		if not player then\
			return\
		end\
\
		local oldCharacter = player.Character\
		if not oldCharacter then\
			return\
		end\
\
		local oldHRP = oldCharacter:FindFirstChild(\"HumanoidRootPart\")\
		local oldHumanoid = oldCharacter:FindFirstChildOfClass(\"Humanoid\")\
\
		local position = oldHRP and oldHRP.CFrame or CFrame.new(0,10,0)\
		local health = oldHumanoid and oldHumanoid.Health or 100\
		local maxHealth = oldHumanoid and oldHumanoid.MaxHealth or 100\
\
		-- Clear old tools\
		for _, tool in ipairs(player.Backpack:GetChildren()) do\
			if tool:IsA(\"Tool\") then\
				tool:Destroy()\
			end\
		end\
\
		for _, tool in ipairs(oldCharacter:GetChildren()) do\
			if tool:IsA(\"Tool\") then\
				tool:Destroy()\
			end\
		end\
\
		local charModel = script:FindFirstChildWhichIsA(\"Model\")\
\
		if not charModel then\
			warn(\"Character model not found\")\
			return\
		end\
\
		local newCharacter = charModel:Clone()\
		newCharacter.Name = player.Name\
\
		newCharacter.Parent = workspace\
\
		local hrp = newCharacter:FindFirstChild(\"HumanoidRootPart\")\
		local humanoid = newCharacter:FindFirstChildOfClass(\"Humanoid\")\
\
		if not hrp or not humanoid then\
			newCharacter:Destroy()\
			warn(\"Character missing HumanoidRootPart or Humanoid\")\
			return\
		end\
\
		newCharacter:PivotTo(position)\
\
		humanoid.MaxHealth = maxHealth\
		humanoid.Health = health\
		humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None\
\
		-- Clone contents from module\
		for _, item in ipairs(script:GetChildren()) do\
			if item ~= charModel then\
				local clone = item:Clone()\
\
				if clone:IsA(\"Accessory\") then\
					humanoid:AddAccessory(clone)\
\
				elseif clone:IsA(\"Tool\") then\
					clone.Parent = player.Backpack\
\
				else\
					clone.Parent = newCharacter\
				end\
			end\
		end\
\
		player.Character = newCharacter\
\
		task.wait()\
\
		if oldCharacter and oldCharacter.Parent then\
			oldCharacter:Destroy()\
		end\
	end\
}" end)
I[2] = Instance.new("Model")
I[2].Name = "Char"
set(I[2], "WorldPivot", CFrame.new(-84.09099, 3.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[3] = Instance.new("Accessory")
I[3].Name = "Accessory (DarkOliveHoodAccessory)"
set(I[3], "AttachmentPoint", CFrame.new(0, 0.048999786, -0.09899902, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[3], "AttachmentPos", Vector3.new(0, 0.048999786, -0.09899902))
I[4] = Instance.new("Configuration")
I[4].Name = "ThumbnailConfiguration"
I[5] = Instance.new("CFrameValue")
I[5].Name = "ThumbnailCameraValue"
set(I[5], "Value", CFrame.new(-0.6104965, 0.49611568, -1.8355446, -0.95123655, 0.050536554, -0.30429465, -7.450581e-09, 0.9864881, 0.16383366, 0.30846262, 0.15584457, -0.93838334))
I[6] = Instance.new("ObjectValue")
I[6].Name = "ThumbnailCameraTarget"
I[7] = Instance.new("Part")
I[7].Name = "Handle"
set(I[7], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[7], "CFrame", CFrame.new(-84.09099, 4.497466, -22.072577, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[7], "CanCollide", false)
set(I[7], "Size", Vector3.new(1, 1, 1))
set(I[7], "TopSurface", Enum.SurfaceType.Smooth)
I[8] = Instance.new("StringValue")
I[8].Name = "AvatarPartScaleType"
set(I[8], "Value", "Classic")
I[9] = Instance.new("SpecialMesh")
I[9].Name = "SpecialMesh"
set(I[9], "MeshType", Enum.MeshType.FileMesh)
set(I[9], "MeshContent", Content.fromUri("rbxassetid://94183071118523"))
set(I[9], "MeshId", "rbxassetid://94183071118523")
set(I[9], "TextureContent", Content.fromUri("rbxassetid://71644798036197"))
set(I[9], "TextureId", "rbxassetid://71644798036197")
I[10] = Instance.new("Weld")
I[10].Name = "AccessoryWeld"
set(I[10], "C0", CFrame.new(0, 0.048999786, -0.09899902, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[10], "C1", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[11] = Instance.new("Attachment")
I[11].Name = "NeckAttachment"
set(I[11], "CFrame", CFrame.new(0, 0.048999786, -0.09899902, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[11], "Position", Vector3.new(0, 0.048999786, -0.09899902))
set(I[11], "WorldCFrame", CFrame.new(-84.09099, 4.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[11], "WorldPosition", Vector3.new(-84.09099, 4.546466, -22.171576))
I[12] = Instance.new("Part")
I[12].Name = "Right Arm"
set(I[12], "CFrame", CFrame.new(-82.59099, 3.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[12], "CanCollide", false)
set(I[12], "EnableFluidForces", false)
set(I[12], "Size", Vector3.new(1, 2, 1))
I[13] = Instance.new("Attachment")
I[13].Name = "RightShoulderAttachment"
set(I[13], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[13], "Position", Vector3.new(0, 1, 0))
set(I[13], "WorldCFrame", CFrame.new(-82.59099, 4.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[13], "WorldPosition", Vector3.new(-82.59099, 4.546466, -22.171576))
I[14] = Instance.new("Attachment")
I[14].Name = "RightGripAttachment"
set(I[14], "CFrame", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[14], "Position", Vector3.new(0, -1, 0))
set(I[14], "WorldCFrame", CFrame.new(-82.59099, 2.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[14], "WorldPosition", Vector3.new(-82.59099, 2.546466, -22.171576))
I[15] = Instance.new("Accessory")
I[15].Name = "Accessory (Meshes/facialhairAccessory)"
set(I[15], "AttachmentPoint", CFrame.new(3.9356887e-09, 0.2706213, -0.044392586, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[15], "AttachmentPos", Vector3.new(3.9356887e-09, 0.2706213, -0.044392586))
I[16] = Instance.new("Configuration")
I[16].Name = "ThumbnailConfiguration"
I[17] = Instance.new("ObjectValue")
I[17].Name = "ThumbnailCameraTarget"
I[18] = Instance.new("CFrameValue")
I[18].Name = "ThumbnailCameraValue"
set(I[18], "Value", CFrame.new(-1.509958e-06, 0, -10, -1, 0, -1.509958e-07, 0, 1, 0, 1.509958e-07, 0, -1))
I[19] = Instance.new("Part")
I[19].Name = "Handle"
set(I[19], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[19], "CFrame", CFrame.new(-84.09099, 4.7758446, -22.727182, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[19], "CanCollide", false)
set(I[19], "Size", Vector3.new(1, 1, 1))
set(I[19], "TopSurface", Enum.SurfaceType.Smooth)
I[20] = Instance.new("Attachment")
I[20].Name = "FaceFrontAttachment"
set(I[20], "CFrame", CFrame.new(3.9356887e-09, 0.2706213, -0.044392586, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[20], "Position", Vector3.new(3.9356887e-09, 0.2706213, -0.044392586))
set(I[20], "WorldCFrame", CFrame.new(-84.09099, 5.046466, -22.771576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[20], "WorldPosition", Vector3.new(-84.09099, 5.046466, -22.771576))
I[21] = Instance.new("StringValue")
I[21].Name = "AvatarPartScaleType"
set(I[21], "Value", "Classic")
I[22] = Instance.new("Weld")
I[22].Name = "AccessoryWeld"
set(I[22], "C0", CFrame.new(3.9356887e-09, 0.2706213, -0.044392586, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[22], "C1", CFrame.new(0, 0, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[23] = Instance.new("SpecialMesh")
I[23].Name = "SpecialMesh"
set(I[23], "MeshType", Enum.MeshType.FileMesh)
set(I[23], "MeshContent", Content.fromUri("rbxassetid://111484965870233"))
set(I[23], "MeshId", "rbxassetid://111484965870233")
set(I[23], "TextureContent", Content.fromUri("rbxassetid://70712506647690"))
set(I[23], "TextureId", "rbxassetid://70712506647690")
I[24] = Instance.new("Script")
I[24].Name = "R6ProceduralAnimations"
set(I[24], "Source", "")
pcall(function() I[24].Source ..= "-- R6ProceduralAnimations (regular Script, NOT a LocalScript)\
-- Converted from LocalScript → ServerScript\
-- Original by dthecoolest, converted by request\
-- Crouch + crawl + roll + running + leaning + procedural head + procedural arms (crawl / tool look)\
\
local Players = game:GetService(\"Players\")\
local RunService = game:GetService(\"RunService\")\
local ReplicatedStorage = game:GetService(\"ReplicatedStorage\")\
\
if RunService:IsClient() then\
	warn(\"R6ProceduralAnimations must be a server Script, not a LocalScript\")\
	return\
end\
\
-- Update these paths depending on where you store the modules:\
local ProceduralAnimator = require(script:WaitForChild(\"ProceduralAnimator\"))\
local CCDIKController = require(script:WaitForChild(\"CCDIKController\"))\
\
----------------------------------------------------------------------\
-- Tuning\
----------------------------------------------------------------------\
\
local STANCES = {\
	Stand  = { depth = 0,   speed = 1,    pitch = 0,  crawl = 0, canJump = true,  canRun = true,  canLean = true  },\
	Crouch = { depth = 1.1, speed = 0.5,  pitch = 14, crawl = 0, canJump = false, canRun = false, canLean = true  },\
	Crawl  = { depth = 1.5, speed = 0.28, pitch = 75, crawl = 1, canJump = false, canRun = false, canLean = false, canRoll = true },\
}\
local STANCE_SMOOTHING = 10\
\
-- Running\
local RUN_SPEED = 26\
\
-- Leaning\
local LEAN_ANGLE = 18\
local LEAN_PIVOT_Y = -1.0\
local LEAN_SMOOTHING = 14\
\
-- Body pose\
local PITCH_PIVOT_Y = -0.95\
\
-- Crawl gait\
local CRAWL_RATE = 1.3\
local CRAWL_SWAY = 5\
local CRAWL_LEG_SPLAY = 10\
local CRAWL_LEG_DRAW_SPLAY = 38\
local CRAWL_KNEE_BEND = 75\
\
-- Rolling (Q / E while crawling)\
local ROLL_TURN_RATE = 7     -- radians/s of body rotation (about 0.9 s per full roll)\
local ROLL_PIVOT_Y = -0.95   -- height of the roll axis relative to the root\
\
-- Crawl arms (degrees): swing = forward/back, out = away from body, twist = around the arm\
local CRAWL_ARM_TURN = 90\
local CRAWL_ARM_TURN_SIGN = 1\
\
local CRAWL_ARM_POSES = {\
	Idle  = { swing = 0,   out = 20, twist = 0 },\
	Reach = { swing = 15,  out = 10, twist = 0 },\
	Pull  = { swing = -15, out = 40, twist = 0 },\
}\
\
-- Per-stance tool arm pose (degrees). Only used while crawling; the arm eases between poses.\
--   raise = arm rotation forward/up from hanging\
--   comp  = counter-rotation for torso pitch\
--   swing = extra raise (+) or lower (-)\
--   out   = how far the arm is held out from the body\
--   twist = rotation around the arm's own length\
--   roll  = rolls the tool in the hand (try 90 / -90 if it looks sideways)\
local TOOL_POSES = {\
	Stand  = { raise = 0,                                    comp = 0,  swing = 0, out = 0, twist = 0, roll = 0 },\
	Crouch = { raise = 0,                                    comp = 14, swing = 0, out = 0, twist = 0, roll = 0 },\
	Crawl  = { raise = CRAWL_ARM_TURN * CRAWL_ARM_TURN_SIGN, comp = 0,  swing = 0, out = 6, twist = 0, roll = 0 },\
}\
local TOOL_POSE_SMOOTHING = 8\
local TOOL_EQUIP_SMOOTHING = 30\
local TOOL_UNEQUIP_SMOOTHING = 10\
local TOOL_UNEQUIP_ON_CRAWL_CHANGE = true -- unequip the tool while going into / out of crawl\
local CRAWL_TRANSITION_THRESHOLD = 0.03\
\
-- Arms follow the camera look while a tool is equipped (like the head)\
local ARM_FOLLOW_PITCH_SCALE = 0.9 -- how much of the camera pitch the arm follows\
local ARM_FOLLOW_YAW_SCALE = 0.7   -- how much of the camera yaw the arm follows\
local ARM_FOLLOW_YAW_LIMIT = 70    -- degrees, max sideways swing\
local ARM_FOLLOW_SIGN = 1          -- flip to -1 if the arm tilts the wrong way when you look up or down\
local ARM_FOLLOW_BOTH_ARMS = false -- true = left arm follows too (two-handed holds)\
\
-- Head\
local HEAD_PITCH_SCALE = 0.6\
local HEAD_YAW_SCALE = 0.8\
local HEAD_LEVELING = 0\
local HEAD_LEAN_EXTRA = 0.25\
local NECK_MAX_ANGLE = 85\
local LOOK_SMOOTHING = 10\
\
----------------------------------------------------------------------\
\
local function lerp(a, b, t)\
	return a + (b - a) * t\
end\
\
local function blendPose(a, b, t)\
	return {\
		swing = lerp(a.swing, b.swing, t),\
		out = lerp(a.out, b.out, t),\
		twist = lerp(a.twist, b.twist, t),\
	}\
end\
\
local function getOrCreateRemote(name)\
	local remote = ReplicatedStorage:FindFirstChild(name)\
	if not remote then\
		remote = Instance.new(\"RemoteEvent\")\
		remote.Name = name\
		remote.Parent = ReplicatedStorage\
	end\
	return remote\
end\
\
local stanceEvent = getOrCreateRemote(\"StanceEvent\")\
local sprintEvent = getOrCreateRemote(\"SprintEvent\")\
local leanEvent = getOrCreateRemote(\"LeanEvent\")\
local lookEvent = getOrCreateRemote(\"LookEvent\")\
\
-- Creates fake upper legs + motors\
local function createFakeLegs(character, Torso, RealLeftLeg, RealRightLeg)\
\
	local FakeUpperLLeg = Instance.new(\"Part\")\
	FakeUpperLLeg.Transparency = 1\
	FakeUpperLLeg.Size = Vector3.new(0.1,0.1,0.1)\
	FakeUpperLLeg.CanCollide = false\
	FakeUpperLLeg.CanQuery = false\
	FakeUpperLLeg.CanTouch = false\
	FakeUpperLLeg.Parent = character\
\
	local LeftHip = Instance.new(\"Motor6D\")\
	LeftHip.Name = \"Fake Left Hip\"\
	LeftHip.C1 = CFrame.new(0, 0.3, 0)\
	LeftHip.C0 = CFrame.new(-0.5, -0.95, 0)\
	LeftHip.Part0 = Torso\
	LeftHip.Part1 = FakeUpperLLeg\
	LeftHip.Parent = Torso\
\
	local LeftLeg = Instance.new(\"Motor6D\")\
	LeftLeg.Name = \"Fake Left Leg\"\
	LeftLeg.C1 = CFrame.new(0, 0.6, 0)\
	LeftLeg.C0 = CFrame.new(0, -0.15, 0)\
	LeftLeg.Part0 = FakeUpperLLeg\
	LeftLeg.Part1 = RealLeftLeg\
	LeftLeg.Parent = Torso\
\
	-- Right leg\
	local FakeUpperRLeg = Instance.new(\"Part\")\
	FakeUpperRLeg.Transparency = 1\
	FakeUpperRLeg.Size = Vector3.new(0.1,0.1,0.1)\
	FakeUpperRLeg.CanCollide = false\
	FakeUpperRLeg.CanQuery = false\
	FakeUpperRLeg.CanTouch = false\
	FakeUpperRLeg.Parent = character\
\
	local RightHip = Instance.new(\"Motor6D\")\
	RightHip.Name = \"Fake Right Hip\"\
	RightHip.C1 = CFrame.new(0, 0.3, 0)\
	RightHip.C0 = CFrame.new(0.5, -0.95, 0)\
	RightHip.Part0 = Torso\
	RightHip.Part1 = FakeUpperRLeg\
	RightHip.Parent = Torso\
\
	local RightLeg = Instance.new(\"Motor6D\")\
	RightLeg.Name = \"Fake Right Leg\"\
	RightLeg.C1 = CFrame.new(0, 0.6, 0)\
	RightLeg.C0 = CFrame.new(0, -0.15, 0)\
	RightLeg.Part0 = FakeUpperRLeg\
	RightLeg.Part1 = RealRightLeg\
	RightLeg.Parent = Torso\
\
	return {LeftHip,LeftLeg}, {RightHip,RightLeg}, FakeUpperLLeg, FakeUpperRLeg\
end\
\
\
local function giveCharacterIK(character)\
\
	local Torso = character:WaitForChild(\"Torso\")\
	local RealRightLeg = character:WaitForChild(\"Right Leg\")\
	local RealLeftLeg = character:WaitForChild(\"Left Leg\")\
\
	-- End effectors\
	local EndEffector = Instance.new(\"Attachment\")\
	EndEffector.Name = \"EndEffector\"\
	EndEffector.Position = Vector3.new(0, -0.9, 0)\
	EndEffector.Parent = RealRightLeg\
\
	local cloneEndEffect = EndEffector:Clone()\
	cloneEndEffect.Parent = RealLeftLeg\
\
	local LeftLegData, RightLegData, FakeUpperLLeg, FakeUpperRLeg =\
		createFakeLegs(character, Torso, RealLeftLeg, RealRightLeg)\
\
	-- Hinge constraints\
	local function createHingeConstraints()\
		local LKneeAttachment = Instance.new(\"Attachment\")\
		LKneeAttachment.Position = Vector3.new(0, -0.35, 0)\
		LKneeAttachment.Parent = FakeUpperLLeg\
\
		local LKneeAttachment1 = Instance.new(\"Attachment\")\
		LKneeAttachment1.Position = Vector3.new(0, 0.4, 0)\
		LKneeAttachment1.Parent = RealLeftLeg\
\
		local kneeConstraint = Instance.new(\"HingeConstraint\")\
		kneeConstraint.Attachment0 = LKneeAttachment\
		kneeConstraint.Attachment1 = LKneeAttachment1\
		kneeConstraint.LowerAngle = -145\
		kneeConstraint.UpperAngle = -15\
		kneeConstraint.Parent = FakeUpperLLeg\
\
		-- Right\
		local RKneeAttachment = Instance.new(\"Attachment\")\
		RKneeAttachment.Position = Vector3.new(0, -0.35, 0)\
		RKneeAttachment.Parent = FakeUpperRLeg\
\
		local RKneeAttachment1 = Instance.new(\"Attachment\")\
		RKneeAttachment1.Position = Vector3.new(0, 0.4, 0)\
		RKneeAttachment1.Parent = RealRightLeg\
\
		local kneeConstraintRight = Instance.new(\"HingeConstraint\")\
		kneeConstraintRight.Attachment0 = RKneeAttachment\
		kneeConstraintRight.Attachment1 = RKneeAttachment1\
		kneeConstraintRight.LowerAngle = -145\
		kneeConstraintRight.UpperAngle = -15\
		kneeConstraintRight.Parent = FakeUpperRLeg\
	end\
	createHingeConstraints()\
\
	-- Ball socket constraints\
	local function createBallSocketConstraints()\
\
		local RightHipAttachment = Instance.new(\"Attachment\")\
		RightHipAttachment.Position = Vector3.new(0.5, -0.95, 0)\
		RightHipAttachment.Parent = Torso\
\
		local RightHipAttachment1 = Instance.new(\"Attachment\")\
		RightHipAttachment1.Position = Vector3.new(0, 0.3, 0)\
		RightHipAttachment1.Parent = FakeUpperRLeg\
\
		local hipConstraint = Instance.new(\"BallSocketConstraint\")\
		hipConstraint.Name = \"RightBallSocketConstraint\"\
		hipConstraint.LimitsEnabled = true\
		hipConstraint.TwistLimitsEnabled = true\
		hipConstraint.UpperAngle = 5\
		hipConstraint.Attachment0 = RightHipAttachment\
		hipConstraint.Attachment1 = RightHipAttachment1\
		hipConstraint.Parent = Torso\
\
		local LeftHipAttachment = Instance.new(\"Attachment\")\
		LeftHipAttachment.Position = Vector3.new(-0.5, -0.95, 0)\
		LeftHipAttachment.Parent = Torso\
\
		local LeftHipAttachment1 = Instance.new(\"Attachment\")\
		LeftHipAttachment1.Position = Vector3.new(0, 0.3, 0)\
		LeftHipAttachment1.Parent = FakeUpperLLeg\
\
		local hipConstraintLeft = hipConstraint:Clone()\
		hipConstraintLeft.Name = \"LeftBallSocketConstraint\"\
		hipConstraintLeft.Attachment0 = LeftHipAttachment\
		hipConstraintLeft.Attachment1 = LeftHipAttachment1\
		hipConstraintLeft.Parent = Torso\
	end\
	createBallSocketConstraints()\
\
	-- Disable original motors\
	local RHip = Torso:WaitForChild(\"Right Hip\")\
	local LHip = Torso:WaitForChild(\"Left Hip\")\
	RHip.Enabled = false\
	LHip.Enabled = false\
\
	-- IK controllers\
	local rightLegController = CCDIKController.new(RightLegData)\
	rightLegController.UseLastMotor = true\
	rightLegController:GetConstraints()\
	rightLegController:GetConstraintsFromMotor(RightLegData[1], \"RightBallSocketConstraint\")\
\
	local leftLegController = CCDIKController.new(LeftLegData)\
	leftLegController.UseLastMotor = true\
	leftLegController:GetConstraints()\
	leftLegController:GetConstraintsFromMotor(LeftLegData[1], \"LeftBallSocketConstraint\")\
\
	-- Step attachments\
	local leftStepAttach = Instance.new(\"Attachment\")\
	leftStepAttach.Name = \"LeftStepAttach\"\
	leftStepAttach.Position = Vector3.new(-0.5, -2.8, 0.1)\
	leftStepAttach.Parent = Torso\
\
	local rightStepAttach = Instance.new(\"Attachment\")\
	rightStepAttach.Name = \"RightStepAttach\"\
	rightStepAttach.Position = Vector3.new(0.5, -2.8, 0.1)\
	rightStepAttach.Parent = Torso\
\
	local rightHipAttach = Instance.new(\"Attachment\")\
	rightHipAttach.Name = \"RightHipAttach\"\
	rightHipAttach.Position = Vector3.new(0.5, -0.9, 0)\
	rightHipAttach.Parent = Torso\
\
	local leftHipAttach = Instance.new(\"Attachment\")\
	leftHipAttach.Name = \"LeftHipAttach\"\
	leftHipAttach.Position = Vector3.new(-0.5, -0.9, 0)\
	leftHipAttach.Parent = Torso\
\
	local r6Legs = {\
		rightLeg = {\
			CurrentCycle = 0,\
			CCDIKController = rightLegController,\
			HipAttachment = rightHipAttach,\
			FootAttachment = rightStepAttach,\
		},\
		leftLeg = {\
			CurrentCycle = math.pi,\
			CCDIKController = leftLegController,\
			HipAttachment = leftHipAttach,\
			FootAttachment = leftStepAttach,\
		}\
	}\
\
	local params = RaycastParams.new()\
	params.FilterDescendantsInstances = {character}\
\
	local humanoidRootPart = character:WaitForChild(\"HumanoidRootPart\")\
	local rootMotor = humanoidRootPart:WaitForChild(\"RootJoint\")\
\
	local animator = ProceduralAnimator.new(humanoidRootPart, r6Legs, rootMotor, params)\
\
	local humanoid = character:WaitForChild(\"Humanoid\")\
\
	-- Joints driven by the pose code\
	local neck = Torso:WaitForChild(\"Neck\")\
	local rightShoulder = Torso:WaitForChild(\"Right Shoulder\")\
	local leftShoulder = Torso:WaitForChild(\"Left Shoulder\")\
\
	local baseRootC0 = rootMotor.C0\
	local baseTorsoInHRP = rootMotor.C0 * rootMotor.C1:Inverse()\
	local baseNeckC0 = neck.C0\
	local neckFrame = baseNeckC0.Rotation\
	local baseRightShoulderC0 = rightShoulder.C0\
	local baseLeftShoulderC0 = leftShoulder.C0\
\
	local legs = {\
		{ hip = LeftLegData[1],  knee = LeftLegData[2],  hipC0 = LeftLegData[1].C0,  kneeC0 = LeftLegData[2].C0,  side = -1 },\
		{ hip = RightLegData[1], knee = RightLegData[2], hipC0 = RightLegData[1].C0, kneeC0 = RightLegData[2].C0, side = 1  },\
	}\
	local legsWereProcedural = false\
\
	-- Stance state\
	local baseHipHeight = humanoid.HipHeight\
	local baseWalkSpeed = humanoid.WalkSpeed\
	local baseJumpPower = humanoid.JumpPower\
	local baseJumpHeight = humanoid.JumpHeight\
\
	local currentDepth = 0\
	local currentSpeed = baseWalkSpeed\
	local currentPitch = 0\
	local currentCrawl = 0\
	local currentLean = 0\
\
	local rollAngle, rollTarget = 0, 0\
	local rolling = false\
\
	local crawlPhase = 0\
	local smoothCrawlFrac = 0\
\
	-- Tool state\
	local toolBlend = 0\
	local toolRaise = TOOL_POSES.Stand.raise\
	local toolComp = TOOL_POSES.Stand.comp\
	local toolSwing = TOOL_POSES.Stand.swing\
	local toolOut = TOOL_POSES.Stand.out\
	local toolTwist = TOOL_POSES.Stand.twist\
	local toolRoll = TOOL_POSES.Stand.roll\
	local gripBase = setmetatable({}, { __mode = \"k\" })\
\
	local lookPitch, lookYaw = 0, 0\
	local followPitch, followYaw = 0, 0\
	local lookTargetPitch, lookTargetYaw = 0, 0\
\
	character:SetAttribute(\"Stance\", \"Stand\")\
	character:SetAttribute(\"Sprinting\", false)\
	character:SetAttribute(\"Lean\", 0)\
	character:SetAttribute(\"Rolling\", false)\
	character:SetAttribute(\"RollDir\", 0)\
\
	local player = Players:GetPlayerFromCharacter(character) -- nil for NPCs\
	local remoteConnections = {}\
	if player then\
		table.insert(remoteConnections, stanceEvent.OnServerEvent:Connect(function(sender, stance)\
			if sender == player and typeof(stance) == \"string\" and STANCES[stance] then\
				character:SetAttribute(\"Stance\", stance)\
			end\
		end))\
\
		table.insert(remoteConnections, sprintEvent.OnServerEvent:Connect(function(sender, state)\
			if sender == player and typeof(state) == \"boolean\" then\
				character:SetAttribute(\"Sprinting\", state)\
			end\
		end))\
\
		table.insert(remoteConnections, leanEvent.OnServerEvent:Connect(function(sender, direction)\
			if sender == player and (direction == -1 or direction == 0 or direction == 1) then\
				character:SetAttribute(\"Lean\", direction)\
			end\
		end))\
\
		local lastLookTime = 0\
		table.insert(remoteConnections, lookEvent.OnServerEvent:Connect(function(sender, pitch, yaw)\
			if sender ~= player then return end\
			if typeof(pitch) ~= \"number\" or typeof(yaw) ~= \"number\" then return end\
			if pitch ~= pitch or yaw ~= yaw then return end\
			local now = os.clock()\
			if now - lastLookTime < 0.04 then return end\
			lastLookTime = now\
			lookTargetPitch = math.clamp(pitch, -math.rad(80), math.rad(80))\
			lookTargetYaw = math.clamp(yaw, -math.pi, math.pi)\
		end))\
	end\
\
	-- Animation loop\
	local animationConnection\
	animationConnection = RunService.Heartbeat:Connect(function(dt)\
		local stanceName = character:GetAttribute(\"Stance\")\
		local stance = STANCES[stanceName] or STANCES.Stand\
		local a = math.clamp(dt * STANCE_SMOOTHING, 0, 1)\
		local leanA = math.clamp(dt * LEAN_SMOOTHING, 0, 1)\
		local lookA = math.clamp(dt * LOOK_SMOOTHING, 0, 1)\
\
		local vel = humanoidRootPart.AssemblyLinearVelocity\
		local speed = Vector3.new(vel.X, 0, vel.Z).Magnitude\
\
		local wantsRun = character:GetAttribute(\"Sprinting\") == true and stance.canRun\
		local targetSpeed = wantsRun and RUN_SPEED or (baseWalkSpeed * stance.speed)\
\
		currentDepth += (stance.depth - currentDepth) * a\
		currentSpeed += (targetSpeed  - currentSpeed) * a\
		currentPitch += (stance.pitch - currentPitch) * a\
		currentCrawl += (stance.crawl - currentCrawl) * a\
\
		humanoid.HipHeight = baseHipHeight - currentDepth\
		humanoid.WalkSpeed = currentSpeed\
\
		humanoid.JumpPower = stance.canJump and baseJumpPower or 0\
		humanoid.JumpHeight = stance.canJump and baseJumpHeight or 0\
\
		local targetLean = stance.canLean and (tonumber(character:GetAttribute(\"Lean\")) or 0) or 0\
		currentLean += (targetLean - currentLean) * leanA\
\
		-- Rolling: Q / E (the Lean attribute) rolls while crawling. A tap is one full turn, holding chains turns.\
		local rollInput = tonumber(character:GetAttribute(\"Lean\")) or 0\
		local grounded = humanoid.FloorMaterial ~= Enum.Material.Air\
		if stance.canRoll and rollInput ~= 0 and grounded and math.abs(rollTarget - rollAngle) < 0.3 then\
			rollTarget += rollInput * 2 * math.pi\
		end\
		if not stance.canRoll then\
			rollTarget = math.round(rollAngle / (2 * math.pi)) * 2 * math.pi -- settle if you leave crawl mid-roll\
		end\
		local rollStep = ROLL_TURN_RATE * dt\
		rollAngle += math.clamp(rollTarget - rollAngle, -rollStep, rollStep)\
\
		local nowRolling = math.abs(rollTarget - rollAngle) > 0.01\
		if nowRolling ~= rolling then\
			rolling = nowRolling\
			character:SetAttribute(\"Rolling\", rolling)\
		end\
		if rolling then\
			character:SetAttribute(\"RollDir\", math.sign(rollTarget - rollAngle))\
		else\
			local wrap = math.round(rollAngle / (2 * math.pi)) * 2 * math.pi\
			rollAngle -= wrap\
			rollTarget -= wrap\
		end\
\
		-- Tool pose eases toward the current stance's pose\
		local toolTarget = TOOL_POSES[stanceName] or TOOL_POSES.Stand\
		local toolA = math.clamp(dt * TOOL_POSE_SMOOTHING, 0, 1)\
		toolRaise += (toolTarget.raise - toolRaise) * toolA\
		toolComp  += (toolTarget.comp  - toolComp)  * toolA\
		toolSwing += (toolTarget.swing - toolSwing) * toolA\
		toolOut   += (toolTarget.out   - toolOut)   * toolA\
		toolTwist += (toolTarget.twist - toolTwist) * toolA\
		toolRoll  += (toolTarget.roll  - toolRoll)  * toolA\
\
		local tool = character:FindFirstChildOfClass(\"Tool\")\
\
		-- Going into or out of crawl: put the tool away and keep it away until the transition is done\
		if TOOL_UNEQUIP_ON_CRAWL_CHANGE and tool\
			and math.abs(stance.crawl - currentCrawl) > CRAWL_TRANSITION_THRESHOLD then\
			humanoid:UnequipTools()\
			tool = nil\
		end\
\
		local toolRate = tool and TOOL_EQUIP_SMOOTHING or TOOL_UNEQUIP_SMOOTHING\
		toolBlend += ((tool and 1 or 0) - toolBlend) * math.clamp(dt * toolRate, 0, 1)\
\
		-- Crawl gait phase (paused while rolling)\
		local rollMul = rolling and 0 or 1\
		crawlPhase += dt * speed * CRAWL_RATE * rollMul\
		local crawlFrac = math.clamp(speed / math.max(baseWalkSpeed * STANCES.Crawl.speed, 1), 0, 1) * rollMul\
		smoothCrawlFrac += (crawlFrac - smoothCrawlFrac) * a\
\
		-- Head look target: players come from the client, NPCs from attributes (degrees)\
		if not player then\
			lookTargetPitch = math.rad(tonumber(character:GetAttribute(\"LookPitch\")) or 0)\
			lookTargetYaw = math.rad(tonumber(character:GetAttribute(\"LookYaw\")) or 0)\
		end\
\
		----------------------------------------------------------------\
		-- Torso pose\
		----------------------------------------------------------------\
		local pose = CFrame.identity\
		local roll = 0\
\
		if math.abs(currentLean) > 0.001 then\
			roll = -math.rad(LEAN_ANGLE) * currentLean\
			local pivot = CFrame.new(0, LEAN_PIVOT_Y, 0)\
			pose = pivot * CFrame.Angles(0, 0, roll) * pivot:Inverse()\
		end\
\
		if currentPitch > 0.05 then\
			local pivot = CFrame.new(0, PITCH_PIVOT_Y, 0)\
			pose = pose * pivot * CFrame.Angles(-math.rad(currentPitch), 0, 0) * pivot:Inverse()\
		end\
\
		if currentCrawl > 0.01 then\
			local sway = math.sin(crawlPhase) * math.rad(CRAWL_SWAY) * currentCrawl * smoothCrawlFrac\
			pose = CFrame.Angles(0, sway, 0) * pose\
		end\
\
		local rollRot = CFrame.identity\
		if math.abs(rollAngle) > 0.001 then\
			local pivot = CFrame.new(0, ROLL_PIVOT_Y, 0)\
			rollRot = CFrame.Angles(0, 0, -rollAngle)\
			pose = pivot * rollRot * pivot:Inverse() * pose\
		end\
\
		local torsoCF = pose * baseTorsoInHRP\
\
		local footY = -2.8 + currentDepth\
		leftStepAttach.Position = torsoCF:PointToObjectSpace(baseTorsoInHRP:PointToWorldSpace(Vector3.new(-0.5, footY, 0.1)))\
		rightStepAttach.Position = torsoCF:PointToObjectSpace(baseTorsoInHRP:PointToWorldSpace(Vector3.new(0.5, footY, 0.1)))\
\
		----------------------------------------------------------------\
		-- Legs\
		----------------------------------------------------------------\
		local legsProcedural = currentCrawl > 0.02 or stance.crawl > 0\
		if legsProcedural then\
			legsWereProcedural = true\
		else\
			if legsWereProcedural then\
				for _, leg in ipairs(legs) do\
					leg.hip.C0 = leg.hipC0\
					leg.knee.C0 = leg.kneeC0\
				end\
				legsWereProcedural = false\
			end\
			animator:Animate(dt)\
		end\
\
		rootMotor.C0 = pose * baseRootC0\
\
		if legsProcedural then\
			local s = math.sin(crawlPhase)\
			for _, leg in ipairs(legs) do\
				local draw = (leg.side == -1) and (0.5 + 0.5 * s) or (0.5 - 0.5 * s)\
				draw *= smoothCrawlFrac\
				local abd  = math.rad(CRAWL_LEG_SPLAY + CRAWL_LEG_DRAW_SPLAY * draw) * currentCrawl\
				local flex = math.rad(lerp(-8, 8, draw)) * currentCrawl\
				local knee = math.rad(10 + CRAWL_KNEE_BEND * draw) * currentCrawl\
				leg.hip.C0 = leg.hipC0 * CFrame.Angles(flex, 0, 0) * CFrame.Angles(0, 0, leg.side * abd)\
				leg.knee.C0 = leg.kneeC0 * CFrame.Angles(-knee, 0, 0)\
			end\
		end\
\
		----------------------------------------------------------------\
		-- Arms: crawl pose is procedural; otherwise the shoulders stay at their base C0\
		-- so the default animations control them. While a tool is equipped the arms\
		-- also follow the look direction.\
		----------------------------------------------------------------\
		do\
			local w = currentCrawl\
			local rotR, rotL = CFrame.identity, CFrame.identity\
\
			if w > 0.001 then\
				local reachR = 0.5 + 0.5 * math.sin(crawlPhase)\
				local reachL = 1 - reachR\
				local move = smoothCrawlFrac\
\
				local function crawlPose(reach)\
					local moving = blendPose(CRAWL_ARM_POSES.Pull, CRAWL_ARM_POSES.Reach, reach)\
					return blendPose(CRAWL_ARM_POSES.Idle, moving, move)\
				end\
\
				local pR = crawlPose(reachR)\
				local pL = crawlPose(reachL)\
\
				local turnR = math.rad(CRAWL_ARM_TURN + pR.swing) * CRAWL_ARM_TURN_SIGN\
				local turnL = math.rad(CRAWL_ARM_TURN + pL.swing) * CRAWL_ARM_TURN_SIGN\
\
				local crawlR = CFrame.Angles(0, 0, turnR)\
					* CFrame.Angles(-math.rad(pR.out), 0, 0)\
					* CFrame.Angles(0, math.rad(pR.twist), 0)\
				local crawlL = CFrame.Angles(0, 0, -turnL)\
					* CFrame.Angles(-math.rad(pL.out), 0, 0)\
					* CFrame.Angles(0, -math.rad(pL.twist), 0)\
\
				-- Tool arm (right): per-stance tool pose, only used while crawling\
				if toolBlend > 0.001 then\
					local angle = math.rad(toolRaise + toolComp + toolSwing)\
					local toolRot = CFrame.Angles(0, 0, angle)\
						* CFrame.Angles(-math.rad(toolOut), 0, 0)\
						* CFrame.Angles(0, math.rad(toolTwist), 0)\
\
					crawlR = crawlR:Lerp(toolRot, toolBlend)\
				end\
\
				-- Fade the whole crawl pose in and out with the stance blend\
				rotR = CFrame.identity:Lerp(crawlR, w)\
				rotL = CFrame.identity:Lerp(crawlL, w)\
			end\
\
			-- Arms follow the look direction while a tool is equipped\
			followPitch += (lookTargetPitch * ARM_FOLLOW_PITCH_SCALE - followPitch) * lookA\
			followYaw += (lookTargetYaw * ARM_FOLLOW_YAW_SCALE - followYaw) * lookA\
\
			local follow = CFrame.identity\
			if toolBlend > 0.001 then\
				local yawLimit = math.rad(ARM_FOLLOW_YAW_LIMIT)\
				local lookRot = CFrame.Angles(0, math.clamp(followYaw, -yawLimit, yawLimit), 0)\
					* CFrame.Angles(followPitch * ARM_FOLLOW_SIGN, 0, 0)\
				local torsoRot = torsoCF.Rotation\
				-- world-space look rotation, converted into the torso's space\
				follow = CFrame.identity:Lerp(torsoRot:Inverse() * lookRot * torsoRot, toolBlend)\
			end\
\
			local function followed(baseC0, rot)\
				local pivot = CFrame.new(baseC0.Position)\
				return pivot * rot * pivot:Inverse() * baseC0\
			end\
\
			rightShoulder.C0 = followed(baseRightShoulderC0, follow) * rotR\
			leftShoulder.C0 = followed(baseLeftShoulderC0, ARM_FOLLOW_BOTH_ARMS and follow or CFrame.identity) * rotL\
		end\
\
		----------------------------------------------------------------\
		-- Tool roll\
		----------------------------------------------------------------\
		do\
			local rightArm = character:FindFirstChild(\"Right Arm\")\
			local grip = rightArm and rightArm:FindFirstChild(\"RightGrip\")\
			if grip and grip:IsA(\"JointInstance\") then\
				if not gripBase[grip] then\
					gripBase[grip] = grip.C0\
				end\
				grip.C0 = CFrame.Angles(0, math.rad(toolRoll), 0) * gripBase[grip]\
			end\
		end\
\
		----------------------------------------------------------------\
		-- Head\
		----------------------------------------------------------------\
		do\
			lookPitch += (lookTargetPitch * HEAD_PITCH_SCALE - lookPitch) * lookA\
			lookYaw += (lookTargetYaw * HEAD_YAW_SCALE - lookYaw) * lookA\
\
			local desired = rollRot * CFrame.Angles(0, lookYaw, 0)\
				* CFrame.Angles(lookPitch, 0, 0)\
				* CFrame.Angles(0, 0, roll * (1 - HEAD_LEVELING + HEAD_LEAN_EXTRA))\
\
			local rel = torsoCF.Rotation:Inverse() * desired\
			local axis, angle = rel:ToAxisAngle()\
			local maxAngle = math.rad(NECK_MAX_ANGLE)\
			if angle > maxAngle then\
				rel = CFrame.fromAxisAngle(axis, maxAngle)\
			end\
\
			neck.C0 = baseNeckC0 * (neckFrame:Inverse() * rel * neckFrame)\
		end\
	end)\
\
	-- Cleanup\
	local function cleanup()\
		if animationConnection then\
			animationConnection:Disconnect()\
			animationConnection = nil\
		end\
		for _, connection in ipairs(remoteConnections) do\
			connection:Disconnect()\
		end\
		table.clear(remoteConnections)\
	end\
\
	humanoid.Died:Connect(cleanup)\
\
	humanoidRootPart.AncestryChanged:Connect(function(_, parent)\
		if not parent then\
			cleanup()\
		end\
	end)\
end\
\
\
-- Script is inside the character model\
local character = script.Parent\
\
-- Safety check\
if character and character:IsA(\"Model\") then\
	giveCharacterIK(character)\
end" end)
I[25] = Instance.new("LocalScript")
I[25].Name = "LocalScript"
set(I[25], "Source", "")
pcall(function() I[25].Source ..= "local Players = game:GetService(\"Players\")\
local UserInputService = game:GetService(\"UserInputService\")\
local ReplicatedStorage = game:GetService(\"ReplicatedStorage\")\
local RunService = game:GetService(\"RunService\")\
\
local player = Players.LocalPlayer\
\
-- Default animations (idle / walk / tool hold) play normally and fade out while crawling\
local CRAWL_ANIM_FADE_SPEED = 8\
\
-- Camera tilts with the lean\
local CAMERA_LEAN_ANGLE = 8   -- degrees at full lean (0 = off)\
local CAMERA_LEAN_SIGN = 1    -- flip to -1 if the view tilts the wrong way\
local CAMERA_SMOOTHING = 12\
\
-- Rolling: the server rotates the body, the client moves it sideways (the client owns the physics)\
local ROLL_SPEED = 6 -- studs/s sideways; about 0.9 s per roll at the server's ROLL_TURN_RATE\
\
local stanceEvent = ReplicatedStorage:WaitForChild(\"StanceEvent\")\
local sprintEvent = ReplicatedStorage:WaitForChild(\"SprintEvent\")\
local leanEvent = ReplicatedStorage:WaitForChild(\"LeanEvent\")\
local lookEvent = ReplicatedStorage:WaitForChild(\"LookEvent\")\
\
local stance = \"Stand\"\
local sprinting = false\
local leanLeftHeld = false\
local leanRightHeld = false\
local lean = 0\
\
local function setStance(newStance)\
	if stance == newStance then\
		newStance = \"Stand\" -- pressing the same key again stands up\
	end\
	stance = newStance\
	stanceEvent:FireServer(stance)\
end\
\
local function setSprinting(state)\
	if sprinting == state then return end\
	sprinting = state\
	sprintEvent:FireServer(sprinting)\
end\
\
local function updateLean()\
	local newLean = 0\
	if leanLeftHeld and not leanRightHeld then\
		newLean = -1\
	elseif leanRightHeld and not leanLeftHeld then\
		newLean = 1\
	end\
	if newLean == lean then return end\
	lean = newLean\
	leanEvent:FireServer(lean)\
end\
\
local function isShift(input)\
	return input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.RightShift\
end\
\
UserInputService.InputBegan:Connect(function(input, gameProcessed)\
	if gameProcessed then return end\
\
	if isShift(input) then\
		setSprinting(true)\
	elseif input.KeyCode == Enum.KeyCode.C or input.KeyCode == Enum.KeyCode.LeftControl then\
		setStance(\"Crouch\")\
	elseif input.KeyCode == Enum.KeyCode.Z then\
		setStance(\"Crawl\")\
	elseif input.KeyCode == Enum.KeyCode.Q then\
		leanLeftHeld = true\
		updateLean()\
	elseif input.KeyCode == Enum.KeyCode.E then\
		leanRightHeld = true\
		updateLean()\
	end\
end)\
\
UserInputService.InputEnded:Connect(function(input)\
	if isShift(input) then\
		setSprinting(false)\
	elseif input.KeyCode == Enum.KeyCode.Q then\
		leanLeftHeld = false\
		updateLean()\
	elseif input.KeyCode == Enum.KeyCode.E then\
		leanRightHeld = false\
		updateLean()\
	end\
end)\
\
-- Head look: send the camera direction relative to the body, about 15 times a second\
local lastSend, lastPitch, lastYaw = 0, 0, 0\
RunService.Heartbeat:Connect(function()\
	local character = player.Character\
	local root = character and character:FindFirstChild(\"HumanoidRootPart\")\
	local camera = workspace.CurrentCamera\
	if not root or not camera then return end\
\
	local now = os.clock()\
	if now - lastSend < 1 / 15 then return end\
\
	local look = root.CFrame:VectorToObjectSpace(camera.CFrame.LookVector)\
	local pitch = math.asin(math.clamp(look.Y, -1, 1))\
	local yaw = math.atan2(-look.X, -look.Z) -- positive = looking left\
\
	if math.abs(pitch - lastPitch) < 0.02 and math.abs(yaw - lastYaw) < 0.02 then return end\
\
	lastSend, lastPitch, lastYaw = now, pitch, yaw\
	lookEvent:FireServer(pitch, yaw)\
end)\
\
-- Default animations: keep them, but fade them out while crawling so they don't stack on the crawl arms\
local defaultTracks = {}\
local defaultWeight = 1\
\
local function isToolOwned(track)\
	local animation = track.Animation\
	return animation ~= nil and animation:FindFirstAncestorOfClass(\"Tool\") ~= nil\
end\
\
local function isDefaultTrack(track)\
	if isToolOwned(track) then\
		return false -- animations that ship inside a tool are never touched\
	end\
	local priority = track.Priority\
	return priority == Enum.AnimationPriority.Core\
		or priority.Value <= Enum.AnimationPriority.Movement.Value\
end\
\
local function handleTrack(track)\
	if not isDefaultTrack(track) then return end\
	defaultTracks[track] = true\
	track.Stopped:Once(function()\
		defaultTracks[track] = nil\
	end)\
end\
\
local function watchAnimations(character)\
	local humanoid = character:WaitForChild(\"Humanoid\")\
	local animator = humanoid:WaitForChild(\"Animator\", 5)\
	if not animator then return end\
\
	for _, track in ipairs(animator:GetPlayingAnimationTracks()) do\
		handleTrack(track)\
	end\
	animator.AnimationPlayed:Connect(handleTrack)\
end\
\
RunService.Heartbeat:Connect(function(dt)\
	local target = (stance == \"Crawl\") and 0 or 1\
	defaultWeight += (target - defaultWeight) * math.clamp(dt * CRAWL_ANIM_FADE_SPEED, 0, 1)\
	for track in pairs(defaultTracks) do\
		if track.IsPlaying then\
			track:AdjustWeight(math.max(defaultWeight, 0.001), 0)\
		end\
	end\
end)\
\
-- Rolling movement\
local rollVelocity\
\
local function setupRoll(character)\
	local root = character:WaitForChild(\"HumanoidRootPart\")\
	local attachment = Instance.new(\"Attachment\")\
	attachment.Name = \"RollAttachment\"\
	attachment.Parent = root\
\
	local lv = Instance.new(\"LinearVelocity\")\
	lv.Attachment0 = attachment\
	lv.RelativeTo = Enum.ActuatorRelativeTo.World\
	lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector\
	lv.ForceLimitMode = Enum.ForceLimitMode.PerAxis\
	lv.MaxAxesForce = Vector3.new(1e6, 0, 1e6) -- no vertical force, so gravity and slopes still work\
	lv.VectorVelocity = Vector3.zero\
	lv.Enabled = false\
	lv.Parent = root\
	rollVelocity = lv\
end\
\
RunService.Heartbeat:Connect(function()\
	if not rollVelocity or not rollVelocity.Parent then return end\
	local character = player.Character\
	local root = character and character:FindFirstChild(\"HumanoidRootPart\")\
	if not root then return end\
\
	if stance == \"Crawl\" and character:GetAttribute(\"Rolling\") == true then\
		local dir = tonumber(character:GetAttribute(\"RollDir\")) or 0\
		local right = root.CFrame.RightVector * Vector3.new(1, 0, 1)\
		rollVelocity.VectorVelocity = right.Unit * dir * ROLL_SPEED\
		rollVelocity.Enabled = true\
	else\
		rollVelocity.Enabled = false\
	end\
end)\
\
-- Camera tilt with the lean (not while Q / E are rolling you in crawl)\
local cameraLean = 0\
RunService:BindToRenderStep(\"LeanCamera\", Enum.RenderPriority.Camera.Value + 1, function(dt)\
	if CAMERA_LEAN_ANGLE == 0 then return end\
	local camera = workspace.CurrentCamera\
	if not camera then return end\
\
	local cameraTarget = (stance == \"Crawl\") and 0 or lean\
	cameraLean += (cameraTarget - cameraLean) * math.clamp(dt * CAMERA_SMOOTHING, 0, 1)\
	if math.abs(cameraLean) > 0.001 then\
		camera.CFrame *= CFrame.Angles(0, 0, math.rad(CAMERA_LEAN_ANGLE) * cameraLean * CAMERA_LEAN_SIGN)\
	end\
end)\
\
-- Reset on respawn so the client state matches the server\
player.CharacterAdded:Connect(function(character)\
	stance = \"Stand\"\
	sprinting = false\
	leanLeftHeld = false\
	leanRightHeld = false\
	lean = 0\
	lastPitch, lastYaw = 0, 0\
	defaultWeight = 1\
	table.clear(defaultTracks)\
	task.spawn(watchAnimations, character)\
	task.spawn(setupRoll, character)\
end)\
\
if player.Character then\
	task.spawn(watchAnimations, player.Character)\
	task.spawn(setupRoll, player.Character)\
end" end)
I[26] = Instance.new("ModuleScript")
I[26].Name = "CCDIKController"
set(I[26], "Source", "")
pcall(function() I[26].Source ..= "-- CCDIKController\
-- Dthecoolest\
-- December 27, 2020\
\
local Debris = game:GetService(\"Debris\") -- for debugging\
local RunService = game:GetService(\"RunService\")\
local TweenService = game:GetService(\"TweenService\")\
\
local VectorUtil = require(script.VectorUtil)\
local Maid = require(script.Maid)\
\
--Axis angle version still here for testing purposes\
local function fromToRotation(u, v, axis)\
	local dot = u:Dot(v)\
	if dot > 0.99999 then\
		-- situation 1\
		return CFrame.new()\
	elseif dot < -0.99999 then\
		-- situation 2\
		return CFrame.fromAxisAngle(axis, math.pi)\
	end\
	-- situation 3\
	return CFrame.fromAxisAngle(u:Cross(v), math.acos(dot) * 0.8)\
end\
\
--Quaternion rotation version from Egomoose\
--The cooler version (⌐□_□)\
local function getRotationBetween(u, v, axis)\
	local dot, uxv = u:Dot(v), u:Cross(v)\
	if dot < -0.99999 then\
		return CFrame.fromAxisAngle(axis, math.pi)\
	end\
	return CFrame.new(0, 0, 0, uxv.x, uxv.y, uxv.z, 1 + dot)\
end\
--[[\
	Amount is in radians\
	rotate vector around an axis\
]]\
local function rotateVectorAround(v, amount, axis)\
	return CFrame.fromAxisAngle(axis, amount):VectorToWorldSpace(v)\
end\
\
local CFNEW = CFrame.new\
local CFLOOKAT = CFrame.lookAt\
local ZEROVEC = Vector3.new()\
local DOWNVECTOR = Vector3.new(0, -1, 0)\
\
--local motor6d = Instance.new(\"Motor6D\")\
--Dictionary of how to setup the axis constraints\
local hipJoint = Instance.new(\"Motor6D\")\
local kneeJoint = Instance.new(\"Motor6D\")\
local constraintsTemplate = {\
	[kneeJoint] = {\
		[\"ConstraintType\"] = \"Hinge\",\
		[\"UpperAngle\"] = 45, -- same as HingeConstraint [-180,180] degrees\
		[\"LowerAngle\"] = -45,\
		[\"AxisAttachment\"] = nil, --Automatically tries to find first child an attachment with the part0Motor6dName..AxisAttachment\
		[\"JointAttachment\"] = nil,\
	},\
	[hipJoint] = {\
		[\"ConstraintType\"] = \"BallSocketConstraint\",\
		[\"UpperAngle\"] = 45, -- same as BallSocketConstraint [-180,180] degrees\
		[\"TwistLimitsEnabled\"] = false, -- yep same as roblox constraints\
		[\"TwistUpperAngle\"] = 45,\
		[\"TwistLowerAngle\"] = -45,\
		[\"AxisAttachment\"] = nil, --Automatically tries to find first child during .new() setup but you can manually input it\
		[\"JointAttachment\"] = nil,\
	},\
}\
\
local CCDIKController = {}\
CCDIKController.__index = CCDIKController\
\
function CCDIKController.new(Motor6DTable, Constraints)\
	local self = setmetatable({}, CCDIKController)\
\
	self.Maid = Maid.new()\
	self.Motor6DTable = Motor6DTable\
	--resets the rotation of the Motor6D automatically\
	--Prevents C0 orientated models like R6 from spinning wildly\
	--Not needed anymore, was due to C0 and C1 orientations not being 0\
	--Fixed with new C0 formula\
	-- for i, motor6D in pairs(Motor6DTable) do\
	--local newC1Orientation = motor6D.C1 * motor6D.C0:Inverse()\
	--newC1Orientation -= newC1Orientation.Position\
	--motor6D.C0 = CFrame.new() + motor6D.C0.Position\
	--motor6D.C1 = newC1Orientation + motor6D.C1.Position\
	-- end\
	self.Constraints = Constraints\
	self.JointInfo, self.JointAxisInfo = self:SetupJoints() -- Creates instances make sure to clean up via :Destroy()\
	self.EndEffector = Motor6DTable[#Motor6DTable].Part1:FindFirstChild(\"EndEffector\")\
	print(self.EndEffector)\
	if not self.EndEffector then\
		local endEffector = Instance.new(\"Attachment\")\
		endEffector.Name = \"EndEffector\"\
		endEffector.Parent = Motor6DTable[#Motor6DTable].Part1\
		self.EndEffector = endEffector\
		self.Maid:GiveTask(endEffector)\
	end\
\
	self.DebugMode = false\
	self.LerpMode = false\
	self.LerpAlpha = 0.9\
\
	self.ConstantLerpSpeed = true\
	self.AngularSpeed = math.rad(90)\
\
	self.FootOrientationSystem = false\
	self.FootRaycastParams = RaycastParams.new()\
	self.RaycastLengthDown = 50\
	self._RayResultTable = {}\
\
	--additional feature\
	self.UseLastMotor = false\
	return self\
end\
\
--[[\
	Sets up the attachments to find the Motor6D joints position in world space, also tries to find the constraint axis\
]]\
function CCDIKController:SetupJoints()\
	local joints = {}\
	local jointAxisInfo = {}\
	for _, motor in pairs(self.Motor6DTable) do\
		--In order to find the joint in world terms and index it fast, only thing that needs to be destroyed\
		local attachment = Instance.new(\"Attachment\")\
		attachment.CFrame = motor.C0\
		attachment.Name = \"JointPosition\"\
		attachment.Parent = motor.Part0\
		joints[motor] = attachment\
		self.Maid:GiveTask(attachment)\
		if self.Constraints then\
			local motorConstraints = self.Constraints[motor]\
			if motorConstraints then\
				--If it doesn't already have an axis attachment, find one,\
				if not motorConstraints.AxisAttachment then\
					local AxisAttachment = motor.Part0:FindFirstChild(motor.Part0.Name .. \"AxisAttachment\")\
					motorConstraints[\"AxisAttachment\"] = AxisAttachment\
				elseif typeof(motorConstraints.AxisAttachment) == \"string\" then\
					local AxisAttachment = motor.Part0:FindFirstChild(\
						motorConstraints.AxisAttachment .. \"AxisAttachment\"\
					)\
					motorConstraints[\"AxisAttachment\"] = AxisAttachment\
				end\
				--same here for joint attachment\
				if not motorConstraints.JointAttachment then\
					local JointAttachment = motor.Part1:FindFirstChild(motor.Part0.Name .. \"JointAttachment\")\
					motorConstraints[\"JointAttachment\"] = JointAttachment\
				elseif typeof(motorConstraints.JointAttachment) == \"string\" then\
					local JointAttachment = motor.Part1:FindFirstChild(\
						motorConstraints.JointAttachment .. \"JointAttachment\"\
					)\
					motorConstraints[\"JointAttachment\"] = JointAttachment\
				end\
			end\
		end\
	end\
	--self.JointInfo = joints\
	--self.JointAxisInfo = jointAxisInfo\
	return joints, jointAxisInfo\
end\
\
--[[\
	Adds constraints settings from Roblox constraint instances already inside the model.\
]]\
function CCDIKController:GetConstraints()\
	if not self.Constraints then -- construct the constraint table if none\
		self.Constraints = {}\
	end\
	for _, motor in pairs(self.Motor6DTable) do\
		local motorPart0: Part\
		motorPart0 = motor.Part0\
		local hingeConstraint = motorPart0:FindFirstChildWhichIsA(\"HingeConstraint\")\
		local ballSocketConstraint = motorPart0:FindFirstChildWhichIsA(\"BallSocketConstraint\")\
		if hingeConstraint then\
			self.Constraints[motor] = {\
				[\"ConstraintType\"] = \"Hinge\",\
				[\"UpperAngle\"] = hingeConstraint.UpperAngle, -- same as HingeConstraint [-180,180] degrees\
				[\"LowerAngle\"] = hingeConstraint.LowerAngle,\
				[\"AxisAttachment\"] = hingeConstraint.Attachment0,\
				[\"JointAttachment\"] = hingeConstraint.Attachment1,\
			}\
		elseif ballSocketConstraint then\
			self.Constraints[motor] = {\
				[\"ConstraintType\"] = \"BallSocketConstraint\",\
				[\"UpperAngle\"] = ballSocketConstraint.UpperAngle, -- same as BallSocketConstraint [-180,180] degrees\
				[\"TwistLimitsEnabled\"] = ballSocketConstraint.TwistLimitsEnabled, -- still have no idea how to do\
				[\"TwistUpperAngle\"] = ballSocketConstraint.TwistUpperAngle, -- so yeah no twist limits for now\
				[\"TwistLowerAngle\"] = ballSocketConstraint.TwistLowerAngle,\
				[\"AxisAttachment\"] = ballSocketConstraint.Attachment0, --Automatically tries to find first child during .new() setup but you can manually input it\
				[\"JointAttachment\"] = ballSocketConstraint.Attachment1,\
			}\
		end\
	end\
end\
\
--[[--------------------------------------------------------\
	Same as GetConstraints except uses :FindFirstChild() to find the roblox constraint and sets settings accordingly\
\
]]\
function CCDIKController:GetConstraintsFromMotor(motor: Motor6D, constraintName: string)\
	if not self.Constraints then -- construct the constraint table if none\
		self.Constraints = {}\
	end\
	local constraint = motor.Part0:FindFirstChild(constraintName)\
	if constraint:IsA(\"HingeConstraint\") then\
		self.Constraints[motor] = {\
			[\"ConstraintType\"] = \"Hinge\",\
			[\"UpperAngle\"] = constraint.UpperAngle, -- same as HingeConstraint [-180,180] degrees\
			[\"LowerAngle\"] = constraint.LowerAngle,\
			[\"AxisAttachment\"] = constraint.Attachment0,\
			[\"JointAttachment\"] = constraint.Attachment1,\
		}\
	elseif constraint:IsA(\"BallSocketConstraint\") then\
		self.Constraints[motor] = {\
			[\"ConstraintType\"] = \"BallSocketConstraint\",\
			[\"UpperAngle\"] = constraint.UpperAngle, -- same as BallSocketConstraint [-180,180] degrees\
			[\"TwistLimitsEnabled\"] = constraint.TwistLimitsEnabled, -- still have no idea how to do\
			[\"TwistUpperAngle\"] = constraint.TwistUpperAngle, -- so yeah no twist limits for now\
			[\"TwistLowerAngle\"] = constraint.TwistLowerAngle,\
			[\"AxisAttachment\"] = constraint.Attachment0, --Automatically tries to find first child during .new() setup but you can manually input it\
			[\"JointAttachment\"] = constraint.Attachment1,\
		}\
	end\
end\
\
--[[\
	Internal function for CCDIK Iteration step\
]]\
function CCDIKController:_CCDIKIterateFoot(step)\
	local constraints = self.Constraints\
	local motor6DTable = self.Motor6DTable\
	local footJoint = motor6DTable[#motor6DTable]\
\
	footJoint.C0 *= footJoint.Transform\
	self:OrientFootMotorToFloor(footJoint, step)\
	footJoint.Transform = CFNEW()\
\
	if constraints then\
		local jointConstraintInfo = constraints[footJoint]\
		if jointConstraintInfo then\
			if jointConstraintInfo.ConstraintType == \"Hinge\" then\
				self:RotateToHingeAxis(footJoint, jointConstraintInfo)\
			end\
			if jointConstraintInfo.ConstraintType == \"BallSocketConstraint\" then\
				self:RotateToBallSocketConstraintAxis(footJoint, jointConstraintInfo)\
			end\
		end\
	end\
end\
--[[\
	Performs one iteration of the CCDIK step regardless of the end condition\
]]\
\
function CCDIKController:_CCDIKIterateStep(goalPosition, step)\
	local constraints = self.Constraints\
	local useLastMotor = self.UseLastMotor and 1 or 0 --Makes it so that it iterates the only one motor in the table\
	for i = #self.Motor6DTable - 1 + useLastMotor, 1, -1 do\
		local currentJoint = self.Motor6DTable[i]\
\
		currentJoint.C0 *= currentJoint.Transform -- apply animations to C0\
		self:RotateFromEffectorToGoal(currentJoint, goalPosition, step)\
\
		currentJoint.Transform = CFNEW()\
\
		if constraints then\
			local jointConstraintInfo = constraints[currentJoint]\
			if jointConstraintInfo then\
				if jointConstraintInfo.ConstraintType == \"Hinge\" then\
					self:RotateToHingeAxis(currentJoint, jointConstraintInfo)\
				end\
				if jointConstraintInfo.ConstraintType == \"BallSocketConstraint\" then\
					self:RotateToBallSocketConstraintAxis(currentJoint, jointConstraintInfo)\
				end\
			end\
		end\
	end\
end\
--[[------------------------------\
	Iterates only if goalPosition is not yet reached\
]]\
function CCDIKController:CCDIKIterateOnce(goalPosition, tolerance, step)\
	local endEffectorPosition = self.EndEffector.WorldPosition\
	local distanceToGoal = endEffectorPosition - goalPosition\
	local tolerance = tolerance or 1\
\
	if distanceToGoal.Magnitude > tolerance then\
		self:_CCDIKIterateStep(goalPosition, step)\
	end\
\
	--Always attempt to orientate foot to floor\
	if self.FootOrientationSystem then\
		self:_CCDIKIterateFoot(step)\
	end\
end\
\
function CCDIKController:CCDIKIterateOnceDebug(goalPosition, tolerance, step)\
	-- local endEffectorPosition = self.EndEffector.WorldPosition\
\
	-- local distanceToGoal = endEffectorPosition-goalPosition\
	-- local tolerance = tolerance or 0\
\
	self:_CCDIKIterateStep(goalPosition, step)\
\
	--Always attempt to orientate foot to floor\
	--not for the debug mode\
	-- if self.FootOrientationSystem then\
	-- 	self:_CCDIKIterateFoot(step)\
	-- end\
end\
\
-- Same as Iterate once but in a while loop\
function CCDIKController:CCDIKIterateUntil(goalPosition, tolerance, maxBreakCount, step)\
	local maxBreakCount = maxBreakCount or 10\
	local currentIterationCount = 0\
	local endEffectorPosition = self.EndEffector.WorldPosition\
\
	local distanceToGoal = endEffectorPosition - goalPosition\
	local tolerance = tolerance or 1\
\
	while distanceToGoal.Magnitude > tolerance and maxBreakCount >= currentIterationCount do\
		currentIterationCount += 1\
		self:_CCDIKIterateStep(goalPosition, step)\
		if self.FootOrientationSystem then\
			self:_CCDIKIterateFoot(step)\
		end\
	end\
end\
\
local function worldCFrameToC0ObjectSpace(motor6DJoint,worldCFrame)\
	local part1CF = motor6DJoint.Part1.CFrame\
	local c1Store = motor6DJoint.C1\
	local c0Store = motor6DJoint.C0\
	local relativeToPart1 =c0Store*c1Store:Inverse()*part1CF:Inverse()*worldCFrame*c1Store\
	relativeToPart1 -= relativeToPart1.Position\
	local goalC0CFrame = relativeToPart1+c0Store.Position\
	return goalC0CFrame\
end\
local function calculateGoalFromToC0CFrame(motor6DJoint, u, v, axis)\
	local rotationCFrame = fromToRotation(u, v, axis)\
	local part1CF = motor6DJoint.Part1.CFrame\
	local c1Store = motor6DJoint.C1\
	local c0Store = motor6DJoint.C0\
	--calculate goal world CFrame\
	local goalWorldCFrame = rotationCFrame*part1CF\
\
	--do the New C1 Inversing\
	local relativeToPart1 =c0Store*c1Store:Inverse()*part1CF:Inverse()*goalWorldCFrame*c1Store\
\
	--maintain original C0 position\
	relativeToPart1 -= relativeToPart1.Position\
	local goalC0CFrame = relativeToPart1+c0Store.Position\
	-- local goalC0CFrame = relativeToPart1\
\
	return goalC0CFrame\
end\
\
function CCDIKController.rotateJointFromTo(motor6DJoint, u, v, axis)\
	local goalC0CFrame = calculateGoalFromToC0CFrame(motor6DJoint, u, v, axis)\
\
	motor6DJoint.C0 = goalC0CFrame\
end\
\
local tweenInfo = TweenInfo.new(0.1)\
\
function CCDIKController.rotateJointFromToTween(motor6DJoint, u, v, axis)\
	print(\"Tweeen\")\
	--alternative calculation method\
	local goalC0CFrame = calculateGoalFromToC0CFrame(motor6DJoint, u, v, axis)\
	local tween = TweenService:Create(motor6DJoint, tweenInfo, { C0 = goalC0CFrame })\
	tween:Play()\
	tween.Completed:Wait()\
end\
\
--Controls the primary CCDIK Method but instead of going fully towards the goal it lerps slowly towards it instead\
function CCDIKController:rotateJointFromToWithLerp(motor6DJoint: Motor6D, u, v, axis, step)\
	--print(\"Rotateting\")\
	local goalC0CFrame = calculateGoalFromToC0CFrame(motor6DJoint, u, v, axis)\
\
	local lerpAlpha = self.LerpAlpha\
\
	local currentC0 = motor6DJoint.C0\
\
	if step and self.ConstantLerpSpeed then\
		local angularDistance = VectorUtil.AngleBetween(currentC0.LookVector, goalC0CFrame.LookVector)\
		local estimatedTime = self.AngularSpeed / angularDistance\
		lerpAlpha = math.min(step * estimatedTime, 1)\
	end\
\
	motor6DJoint.C0 = currentC0:Lerp(goalC0CFrame, lerpAlpha)\
end\
\
--[[------------------------------\
	Primary joint movement method which performs the CCDIK algorithm of rotating a joint from end effector to goal\
]]\
function CCDIKController:RotateFromEffectorToGoal(motor6d: Motor6D, goalPosition, step)\
	local motor6dPart0 = motor6d.Part0\
	local part0CF = motor6dPart0.CFrame\
\
	local jointWorldPosition = self.JointInfo[motor6d].WorldPosition\
	--local jointWorldPosition = (motor6d.Part0.CFrame*motor6d.C0).Position\
	--Faster to use attachments\
	local endEffectorPosition = self.EndEffector.WorldPosition\
	local directionToEffector = (endEffectorPosition - jointWorldPosition).Unit\
	local directionToGoal = (goalPosition - jointWorldPosition).Unit\
	if self.DebugMode then\
		self.VisualizeVector(jointWorldPosition, endEffectorPosition - jointWorldPosition, BrickColor.Blue())\
		self.VisualizeVector(jointWorldPosition, goalPosition - jointWorldPosition, BrickColor.Red())\
		self.rotateJointFromToTween(motor6d, directionToEffector, directionToGoal, part0CF.UpVector)\
		return --skip the rest since debug mode lol\
	end\
\
	if self.LerpMode ~= true then\
		self.rotateJointFromTo(motor6d, directionToEffector, directionToGoal, part0CF.RightVector)\
	else\
		self:rotateJointFromToWithLerp(motor6d, directionToEffector, directionToGoal, part0CF.RightVector, step)\
	end\
end\
\
--[[---------------------------------------------------------\
This function constraints the rotation of the part1 to the hinge axis of the part0, then also does local EulerAngle constraints\
\
Dictionary to setup the constraint information:\
	[motor6d] = {\
		[\"ConstraintType\"] = \"Hinge\";\
		[\"UpperAngle\"] = 45; -- same as HingeConstraint [-180,180] degrees\
		[\"LowerAngle\"] = -45;\
		[\"AxisAttachment\"] = nil; --Automatically tries to find first child during .new() setup but you can manually input it\
		[\"JointAttachment\"] = nil;\
	};\
]]\
function CCDIKController:RotateToHingeAxis(motor6d: Motor6D, jointConstraintInfo)\
	local motor6dPart0 = motor6d.Part0\
	local part0CF = motor6dPart0.CFrame\
	local axisAttachment = jointConstraintInfo.AxisAttachment\
	local jointAttachment = jointConstraintInfo.JointAttachment\
\
	local hingeAxis = axisAttachment.WorldAxis\
	local currentHingeAxis = jointAttachment.WorldAxis\
\
	--Enforce hinge axis, has to be instantaneous\
	self.rotateJointFromTo(motor6d, currentHingeAxis, hingeAxis, part0CF.RightVector)\
\
	--Then enforce hinge constraints\
	local axisCFrame = axisAttachment.WorldCFrame\
	local jointCFrame = jointAttachment.WorldCFrame\
\
	local upperAngle = jointConstraintInfo.UpperAngle or 180\
	local lowerAngle = jointConstraintInfo.LowerAngle or -180\
\
	local localCFrame: CFrame\
	localCFrame = axisCFrame:ToObjectSpace(jointCFrame)\
	local x, _, _ = localCFrame:ToEulerAnglesXYZ()\
	--print(math.round(math.deg(x)),math.round(math.deg(y)),math.round(math.deg(z))) -- yep x is the rotation\
	local constrainedX = math.clamp(math.deg(x), lowerAngle, upperAngle)\
	constrainedX = math.rad(constrainedX)\
	local constrainedJointCFrame = CFrame.fromEulerAnglesXYZ(constrainedX, 0, 0)\
	local newWorldJointCFrame = axisCFrame:ToWorldSpace(constrainedJointCFrame)\
	local newPart1CFrame = newWorldJointCFrame * jointAttachment.CFrame:Inverse() -- Uhh only works with attachments\
	-- local goalCFRotation = motor6d.Part0.CFrame:Inverse() * newPart1CFrame\
	-- goalCFRotation = goalCFRotation - goalCFRotation.Position\
\
	local goalCFRotation = worldCFrameToC0ObjectSpace(motor6d,newPart1CFrame)\
	motor6d.C0 = goalCFRotation\
end\
\
--[[---------------------------------------------------------\
This function constraints the rotation of the part1 to the hinge axis of the part0, then also does local EulerAngle constraints\
	\
Dictionary to setup the constraint information:\
	[motor6d] = {\
		[\"ConstraintType\"] = \"BallSocketConstraint\";\
		[\"UpperAngle\"] = 45; -- same as BallSocketConstraint [-180,180] degrees\
		[\"TwistLimitsEnabled\"] = ; -- still have no idea how to do\
		[\"TwistUpperAngle\"] = -45;--\
		[\"TwistLowerAngle\"] = -45;\
		[\"AxisAttachment\"] = nil; --Automatically tries to find first child during .new() setup but you can manually input it\
		[\"JointAttachment\"] = nil;\
	};\
]]\
\
local function twistSwing(cf, direction)\
	local axis, theta = cf:ToAxisAngle()\
	local w, v = math.cos(theta / 2), math.sin(theta / 2) * axis\
	local proj = v:Dot(direction) * direction\
	local twist = CFrame.new(cf.x, cf.y, cf.z, proj.x, proj.y, proj.z, w)\
	local swing = twist:Inverse() * cf\
	return swing, twist\
end\
\
function CCDIKController:RotateToBallSocketConstraintAxis(motor6d, jointConstraintInfo)\
	local motor6dPart0 = motor6d.Part0\
	local part0CF = motor6dPart0.CFrame\
	local axisAttachment = jointConstraintInfo.AxisAttachment\
	local jointAttachment = jointConstraintInfo.JointAttachment\
\
	local centerAxis = axisAttachment.WorldAxis\
	local currentCenterAxis = jointAttachment.WorldAxis\
	local angleDifference = VectorUtil.AngleBetween(currentCenterAxis, centerAxis)\
\
	local constraintUpperAngle = math.rad(jointConstraintInfo.UpperAngle) or math.rad(45)\
\
	--out of bounds constrain it to world axis of the socket\
	if angleDifference > constraintUpperAngle then\
		local axis = currentCenterAxis:Cross(centerAxis)\
		local angleDifference = angleDifference - constraintUpperAngle\
		local newCenterAxisWithinBounds = rotateVectorAround(currentCenterAxis, angleDifference, axis)\
		self.rotateJointFromTo(motor6d, currentCenterAxis, newCenterAxisWithinBounds, part0CF.RightVector)\
	end\
\
	--Now enforce twist limits\
	if jointConstraintInfo.TwistLimitsEnabled then\
		local axisCFrame = axisAttachment.WorldCFrame\
		local currentJointCFrame = jointAttachment.WorldCFrame\
\
		local twistSwingAxis = axisAttachment.WorldAxis\
\
		local jointRelativeCFrame = axisCFrame:ToObjectSpace(currentJointCFrame)\
		local swing, twist = twistSwing(jointRelativeCFrame, twistSwingAxis)\
		local axis, angle = twist:ToAxisAngle()\
		local axisSign = math.sign(axis:Dot(twistSwingAxis))\
		axis, angle = axisSign * axis, axisSign * angle --make the signs relative to twist axis\
		angle = math.deg(angle)\
\
		local upperAngle = jointConstraintInfo.TwistUpperAngle\
		local lowerAngle = jointConstraintInfo.TwistLowerAngle\
		local notConstrained = false\
		if angle > upperAngle then\
			angle = upperAngle\
		elseif angle < lowerAngle then\
			angle = lowerAngle\
		else\
			notConstrained = true\
		end\
\
		if not notConstrained then\
			angle = math.rad(angle)\
			local newTwist = CFrame.fromAxisAngle(axis, angle)\
			local newConstraintedRelativeCFrame = newTwist * swing\
			local newJointWorldCFrame = axisCFrame * newConstraintedRelativeCFrame\
			local part1CF = newJointWorldCFrame * jointAttachment.CFrame:Inverse()\
			-- local goalCF = motor6d.Part0.CFrame:Inverse() * part1CF -- old to object space method\
			local goalCF = worldCFrameToC0ObjectSpace(motor6d,part1CF)\
			motor6d.C0 = goalCF\
		end\
	end\
end\
\
--[[\
	Finds the attachments in the part1 foot and the raycasting params the system uses\
]]\
function CCDIKController:SetupFoot(attachmentNameTable: table, raycastParams)\
	local motor6DTable = self.Motor6DTable\
	local footJoint = motor6DTable[#motor6DTable]\
	local footPart = footJoint.Part1\
	local footAttachmentTable = {}\
	for i, attachmentName in pairs(attachmentNameTable) do\
		footAttachmentTable[i] = footPart:FindFirstChild(attachmentName)\
	end\
	self.FootAttachmentTable = footAttachmentTable\
	self.FootRaycastParams = raycastParams\
	self.FootOrientationSystem = true\
end\
\
function CCDIKController:OrientFootMotorToFloor(motor6d: Motor6D, step)\
	local attachmentTable = self.FootAttachmentTable\
	local lengthToFloor = self.RaycastLengthDown\
	local rayResultTable = self._RayResultTable\
\
	local raycastParams = self.FootRaycastParams\
	for i = 1, 3 do\
		local attachment = attachmentTable[i]\
		local rayOrigin = attachment.WorldPosition\
		local rayDown = -attachment.WorldCFrame.UpVector * lengthToFloor\
		rayResultTable[i] = workspace:Raycast(rayOrigin, rayDown, raycastParams)\
	end\
	local raycastNilCheck = (rayResultTable[1] and rayResultTable[2] and rayResultTable[3]) == nil\
\
	local footCFrame = self.EndEffector.WorldCFrame\
\
	local newUpVector = raycastNilCheck and footCFrame.UpVector\
		or (rayResultTable[2].Position - rayResultTable[1].Position):Cross(\
	rayResultTable[3].Position - rayResultTable[1].Position\
	).Unit\
\
	local currentFootUpVector = footCFrame.UpVector\
\
	--fixes the ? foot inverting issue\
	if raycastNilCheck == false then\
		self:rotateJointFromToWithLerp(motor6d, currentFootUpVector, newUpVector, footCFrame.UpVector, step)\
	end\
	--Then enforce constraints\
	local constraints = self.Constraints\
	if constraints then\
		local jointConstraintInfo = constraints[motor6d]\
		if jointConstraintInfo then\
			if jointConstraintInfo.ConstraintType == \"Hinge\" then\
				self:RotateToHingeAxis(motor6d, jointConstraintInfo)\
			end\
			if jointConstraintInfo.ConstraintType == \"BallSocketConstraint\" then\
				self:RotateToBallSocketConstraintAxis(motor6d, jointConstraintInfo)\
			end\
		end\
	end\
end\
\
function CCDIKController:InitDragDebug()\
	local lastPart1 = self.Motor6DTable[#self.Motor6DTable].Part1\
	\
	self.LerpMode = false\
	local dragMe = Instance.new(\"Part\")\
	dragMe.CanCollide = false\
	dragMe.Anchored = true\
	dragMe.Size = Vector3.new(1, 1, 1)\
	dragMe.BrickColor = BrickColor.random()\
	dragMe.Position = lastPart1.Position\
	dragMe.Name = \"DragMe!: \" .. lastPart1.Name\
	dragMe.Parent = workspace\
	RunService.Heartbeat:Connect(function()\
		self:CCDIKIterateOnce(dragMe.Position,0)\
	end)\
end\
\
function CCDIKController:InitTweenDragDebug()\
	local lastPart1 = self.Motor6DTable[#self.Motor6DTable].Part1\
	self.DebugMode = true\
\
\
	--self.JointInfo[motor6d].WorldPosition\
	for i=1,#self.Motor6DTable-1 do\
		print(\"test\")\
		local motor1 = self.Motor6DTable[i]\
		local motor2 = self.Motor6DTable[i+1]\
		local t1 = self.JointInfo[motor1].WorldPosition\
		local t2 = self.JointInfo[motor2].WorldPosition\
		local position = t1\
		local direction = t2-t1\
		local wedgePart = Instance.new(\"WedgePart\")\
		wedgePart.Size = Vector3.new(0.1, 0.1, direction.Magnitude)\
		wedgePart.CFrame = CFLOOKAT(position, position + direction) * CFrame.new(0, 0, -direction.Magnitude / 2)\
		wedgePart.CanCollide = false\
		local weldConstraint = Instance.new(\"WeldConstraint\")\
		weldConstraint.Part0 = wedgePart\
		weldConstraint.Part1 = motor2.Parent\
		weldConstraint.Parent = motor2.Parent\
\
		wedgePart.Parent = workspace\
		wedgePart.Name = \"I am a limb vector\"\
\
	end\
	for i,Motor in pairs(self.Motor6DTable) do\
		Motor.Part1.Transparency = 0.75\
		Motor.Part0.Transparency = 0.75\
	end\
\
	local dragMe = Instance.new(\"Part\")\
	dragMe.CanCollide = false\
	dragMe.Anchored = true\
	dragMe.Size = Vector3.new(1, 1, 1)\
	dragMe.BrickColor = BrickColor.random()\
	dragMe.Position = lastPart1.Position\
	dragMe.Name = \"DragMe!: \" .. lastPart1.Name\
	dragMe.Parent = workspace\
	spawn(function()\
		while true do\
			wait() --eh\
			self:CCDIKIterateOnceDebug(dragMe.Position)\
		end\
	end)\
end\
--[[---------------------------------------------------------\
	Reverse Humanoid:BuildRigFromAttachments\
	Finds Motor6D's and places where the joints are located as attachments\
	Usefull for creating HingeConstraints and BallSocketConstraints to visualize and orientate the attachments\
	Pretty necessary in fact to create the attachment axis and decide the upper angle or lower angle\
]]\
function commandBarSetupJoints(model)\
	local modelDescendants = model:GetDescendants()\
	for _, motor6D in pairs(modelDescendants) do\
		if motor6D:IsA(\"Motor6D\") then\
			--In order to find the joint in world terms\
			local Part0Name = motor6D.Part0.Name\
			local AxisAttachment = Instance.new(\"Attachment\")\
			AxisAttachment.CFrame = motor6D.C0\
			AxisAttachment.Name = Part0Name .. \"AxisAttachment\"\
			AxisAttachment.Parent = motor6D.Part0\
\
			local JointAttachment = Instance.new(\"Attachment\")\
			JointAttachment.CFrame = motor6D.C1\
			JointAttachment.Name = Part0Name .. \"JointAttachment\"\
			JointAttachment.Parent = motor6D.Part1\
		end\
	end\
end\
--Same as the above function but follow RigAttachment naming rule\
function commandBarSetupRigAttachments(model)\
	local modelDescendants = model:GetDescendants()\
	for _, motor6D in pairs(modelDescendants) do\
		if motor6D:IsA(\"Motor6D\") then\
			--In order to find the joint in world terms\
			local motor6DName = motor6D.Name\
			local AxisAttachment = Instance.new(\"Attachment\")\
			AxisAttachment.CFrame = motor6D.C0\
			AxisAttachment.Name = motor6DName .. \"RigAttachment\"\
			AxisAttachment.Parent = motor6D.Part0\
\
			local JointAttachment = Instance.new(\"Attachment\")\
			JointAttachment.CFrame = motor6D.C1\
			JointAttachment.Name = motor6DName .. \"RigAttachment\"\
			JointAttachment.Parent = motor6D.Part1\
		end\
	end\
end\
\
--[[\
	Utility function spawning a wedge part to visualize a vector in world space\
]]\
function CCDIKController.VisualizeVector(position, direction, brickColor)\
	local wedgePart = Instance.new(\"WedgePart\")\
	wedgePart.Size = Vector3.new(0.1, 0.1, direction.Magnitude)\
	wedgePart.CFrame = CFLOOKAT(position, position + direction) * CFrame.new(0, 0, -direction.Magnitude / 2)\
	wedgePart.Anchored = true\
	wedgePart.CanCollide = false\
	wedgePart.BrickColor = brickColor or BrickColor.random()\
	wedgePart.Parent = workspace\
	Debris:AddItem(wedgePart, 0.75)\
end\
--[[\
	Do cleaning destroys all the instances made by this object\
]]\
function CCDIKController:Destroy()\
	self.Maid:DoCleaning()\
	self = nil\
end\
\
return CCDIKController" end)
I[27] = Instance.new("ModuleScript")
I[27].Name = "VectorUtil"
set(I[27], "Source", "")
pcall(function() I[27].Source ..= "-- Vector Util\r\
-- Stephen Leitnick\r\
-- April 22, 2020\r\
\r\
--[[\r\
\r\
	VectorUtil.ClampMagnitude(vector, maxMagnitude)\r\
	VectorUtil.AngleBetween(vector1, vector2)\r\
	VectorUtil.AngleBetweenSigned(vector1, vector2, axisVector)\r\
\r\
\r\
	EXAMPLES:\r\
\r\
		ClampMagnitude:\r\
\r\
			Clamps the magnitude of a vector so it is only a certain length.\r\
\r\
			ClampMagnitude(Vector3.new(100, 0, 0), 15) == Vector3.new(15, 0, 0)\r\
			ClampMagnitude(Vector3.new(10, 0, 0), 20)  == Vector3.new(10, 0, 0)\r\
\r\
		\r\
		AngleBetween:\r\
\r\
			Finds the angle (in radians) between two vectors.\r\
\r\
			v1 = Vector3.new(10, 0, 0)\r\
			v2 = Vector3.new(0, 10, 0)\r\
			AngleBetween(v1, v2) == math.rad(90)\r\
\r\
		\r\
		AngleBetweenSigned:\r\
\r\
			Same as AngleBetween, but returns a signed value.\r\
\r\
			v1 = Vector3.new(10, 0, 0)\r\
			v2 = Vector3.new(0, 0, -10)\r\
			axis = Vector3.new(0, 1, 0)\r\
			AngleBetweenSigned(v1, v2, axis) == math.rad(90)\r\
\r\
--]]\r\
\r\
\r\
local VectorUtil = {}\r\
\r\
\r\
function VectorUtil.ClampMagnitude(vector, maxMagnitude)\r\
	return (vector.Magnitude > maxMagnitude and (vector.Unit * maxMagnitude) or vector)\r\
end\r\
\r\
\r\
function VectorUtil.AngleBetween(vector1, vector2)\r\
	return math.acos(math.clamp(vector1.Unit:Dot(vector2.Unit), -1, 1))\r\
end\r\
\r\
\r\
function VectorUtil.AngleBetweenSigned(vector1, vector2, axisVector)\r\
	local angle = VectorUtil.AngleBetween(vector1, vector2)\r\
	return angle * math.sign(axisVector:Dot(vector1:Cross(vector2)))\r\
end\r\
\r\
function VectorUtil.SquaredMagnitude(vector)\r\
	return vector.X^2+vector.Y^2+vector.Z^2\r\
end\r\
\r\
\r\
return VectorUtil" end)
I[28] = Instance.new("ModuleScript")
I[28].Name = "Maid"
set(I[28], "Source", "")
pcall(function() I[28].Source ..= "-- Maid\r\
-- Author: Quenty\r\
-- Source: https://github.com/Quenty/NevermoreEngine/blob/version2/Modules/Shared/Events/Maid.lua\r\
-- License: MIT (https://github.com/Quenty/NevermoreEngine/blob/version2/LICENSE.md)\r\
-- This module has been modified for use in AeroGameFramework\r\
\r\
--[[\r\
\r\
	maid = Maid.new()\r\
\r\
	maid:GiveTask(task)\r\
		> task is an event connection, function, or instance/table with a 'Destroy' method\r\
\r\
	maid:GivePromise(promise)\r\
	\r\
	maid:DoCleaning()\r\
		> Alias for Destroy\r\
	\r\
	maid:Destroy()\r\
		> Goes through each task & disconnects events, destroys instances, and calls functions\r\
\r\
--]]\r\
\r\
---	Manages the cleaning of events and other things.\r\
-- Useful for encapsulating state and make deconstructors easy\r\
-- @classmod Maid\r\
-- @see Signal\r\
\r\
local Maid = {}\r\
Maid.ClassName = \"Maid\"\r\
\r\
local Promise\r\
\r\
\r\
--- Returns a new Maid object\r\
-- @constructor Maid.new()\r\
-- @treturn Maid\r\
function Maid.new()\r\
	local self = setmetatable({\r\
		_tasks = {};\r\
	}, Maid)\r\
	return self\r\
end\r\
\r\
\r\
--- Returns Maid[key] if not part of Maid metatable\r\
-- @return Maid[key] value\r\
function Maid:__index(index)\r\
	if (Maid[index]) then\r\
		return Maid[index]\r\
	else\r\
		return self._tasks[index]\r\
	end\r\
end\r\
\r\
\r\
--- Add a task to clean up\r\
-- @usage\r\
-- Maid[key] = (function)         Adds a task to perform\r\
-- Maid[key] = (event connection) Manages an event connection\r\
-- Maid[key] = (Maid)             Maids can act as an event connection, allowing a Maid to have other maids to clean up.\r\
-- Maid[key] = (Object)           Maids can cleanup objects with a `Destroy` method\r\
-- Maid[key] = nil                Removes a named task. If the task is an event, it is disconnected. If it is an object,\r\
--                                it is destroyed.\r\
function Maid:__newindex(index, newTask)\r\
	if (Maid[index] ~= nil) then\r\
		error((\"'%s' is reserved\"):format(tostring(index)), 2)\r\
	end\r\
\r\
	local tasks = self._tasks\r\
	local oldTask = tasks[index]\r\
	tasks[index] = newTask\r\
\r\
	if (oldTask) then\r\
		if (type(oldTask) == \"function\") then\r\
			oldTask()\r\
		elseif (typeof(oldTask) == \"RBXScriptConnection\") then\r\
			oldTask:Disconnect()\r\
		elseif (oldTask.Destroy) then\r\
			oldTask:Destroy()\r\
		end\r\
	end\r\
end\r\
\r\
\r\
--- Same as indexing, but uses an incremented number as a key.\r\
-- @param task An item to clean\r\
-- @treturn number taskId\r\
function Maid:GiveTask(task)\r\
	assert(task, \"Task cannot be false or nil\")\r\
\r\
	local taskId = (#self._tasks + 1)\r\
	self[taskId] = task\r\
\r\
	if (type(task) == \"table\" and (not task.Destroy)) then\r\
		warn(\"[Maid.GiveTask] - Gave table task without .Destroy\\n\\n\" .. debug.traceback())\r\
	end\r\
\r\
	return taskId\r\
end\r\
\r\
\r\
function Maid:GivePromise(promise)\r\
	if (promise:GetStatus() ~= Promise.Status.Started) then\r\
		return promise\r\
	end\r\
\r\
	local newPromise = Promise.Resolve(promise)\r\
	local id = self:GiveTask(newPromise)\r\
\r\
	-- Ensure GC\r\
	newPromise:Finally(function()\r\
		self[id] = nil\r\
	end)\r\
\r\
	return newPromise\r\
end\r\
\r\
\r\
--- Cleans up all tasks.\r\
-- @alias Destroy\r\
function Maid:DoCleaning()\r\
	local tasks = self._tasks\r\
\r\
	-- Disconnect all events first as we know this is safe\r\
	for index, task in pairs(tasks) do\r\
		if (typeof(task) == \"RBXScriptConnection\") then\r\
			tasks[index] = nil\r\
			task:Disconnect()\r\
		end\r\
	end\r\
\r\
	-- Clear out tasks table completely, even if clean up tasks add more tasks to the maid\r\
	local index, task = next(tasks)\r\
	while (task ~= nil) do\r\
		tasks[index] = nil\r\
		if (type(task) == \"function\") then\r\
			task()\r\
		elseif (typeof(task) == \"RBXScriptConnection\") then\r\
			task:Disconnect()\r\
		elseif (task.Destroy) then\r\
			task:Destroy()\r\
		end\r\
		index, task = next(tasks)\r\
	end\r\
end\r\
\r\
\r\
function Maid:Init()\r\
	Promise = self.Shared.Promise\r\
end\r\
\r\
\r\
--- Alias for DoCleaning()\r\
-- @function Destroy\r\
Maid.Destroy = Maid.DoCleaning\r\
\r\
return Maid" end)
I[29] = Instance.new("Sound")
I[29].Name = "DisappointedQuack"
set(I[29], "AudioContent", Content.fromUri("rbxassetid://140594308250996"))
set(I[29], "RollOffMaxDistance", 135)
set(I[29], "SoundId", "rbxassetid://140594308250996")
I[30] = Instance.new("ModuleScript")
I[30].Name = "ProceduralAnimator"
set(I[30], "Source", "")
pcall(function() I[30].Source ..= "-- Procedural Animator Class\
-- Dthecoolest\
-- November 20, 2020\
local RunService = game:GetService(\"RunService\")\
\
local ProceduralAnimatorClass = {}\
ProceduralAnimatorClass.__index = ProceduralAnimatorClass\
\
--Module to handle the procedural animation the hip and legs\
--remnants from iGottics Code\
local CF			=CFrame.new \
local ANGLES		=CFrame.Angles \
local x_and_y = Vector3.new(1, 0, 1)\
local TAU = 2*math.pi\
local DOWN = 10*Vector3.new(0,-1,0)\
\
--template for legs\
-- local mechLegs = {\
-- 	[\"rightLeg\"] = {\
-- 		[\"CurrentCycle\"] = 0,\
-- 		[\"LimbChain\"] = rightLegChain,\
-- 		[\"HipAttachment\"]= rightHipAttachment,\
-- 		[\"FootAttachment\"] = rightStepAttachment,\
-- 	},\
\
-- 	[\"leftLeg\"] = {\
-- 		[\"CurrentCycle\"] = math.pi,\
-- 		[\"LimbChain\"] =leftLegChain,\
-- 		[\"CCDIKController\"] =leftLegChain,\
-- 		[\"HipAttachment\"]= leftHipAttachment,\
-- 		[\"FootAttachment\"] = leftStepAttachment,\
-- 	}\
-- }\
local Signal = require(script.Parent.Signal)\
\
function ProceduralAnimatorClass.new(RootPart,Legs,RootMotor,raycastParams)\
\
	local self = setmetatable({}, ProceduralAnimatorClass)\
\
	--Constants\
	self.RootPart = RootPart\
	self.RaycastParams = raycastParams --manual input it\
\
	if RootMotor then\
		self.RootMotor = RootMotor\
		self.RootMotorC1Store = RootMotor.C1\
		self.WaistCycle = 0 \
	end\
\
	self.Legs = Legs\
\
	--Default settings for legs\
	self.DefaultStride = 2 -- Changes how far the legs move\
	self.CycleSpeed = 15 -- How fast the leg-movement cycle is. Change this to suit your needs!\
	self.DefaultStrideOffset = 0\
	-- Radius of the circle at CFrame front of the player\
	self.DefaultStrideCF = CFrame.new(0, 0, -self.DefaultStride / 2) -- Turn that stride number into a CFrame we can use\
\
\
	--Variables that will change\
	self.MovementDirectionXZ = Vector3.new(1, 0, 1) -- This will be changed\
	self.rootvelm = 0\
\
	--Sound\
	self.FootStep = Signal.new();\
	self.MaxSpeed = 20\
	self.EngineSound = nil;\
	self.FootStepSound = nil;\
	self.RandomNumGenerator = Random.new()\
	--debug the signal, works\
	--self.FootStep:Connect(function()\
	--	print(\"Step\")\
	--end)\
\
	self.WalkBounce = 0.4 -- factor by which it bounces\
	self.SwayX = -1*5 -- factor in Z direction front or behind, currently set to tilt forward\
	return self\
end\
\
function ProceduralAnimatorClass:MoveLegs(stepCycle,dt)\
	--if moving\
	if self.rootVelocityMagnitude > 0.1 then\
		for _, Leg in pairs(self.Legs) do\
			local strideCF = Leg.StrideCF or self.DefaultStrideCF\
			local strideOffset = Leg.StrideOffset or self.DefaultStrideOffset\
			local raycastParams = self.RaycastParams\
			Leg.CurrentCycle = (Leg.CurrentCycle+stepCycle)%360\
			local cycle = Leg.CurrentCycle\
			local IKTolerance = Leg.IKTolerance or 0\
\
			local hip			=Leg.HipAttachment.WorldPosition\
			--Position of where the lower leg should be, spread out\
			local ground		=Leg.FootAttachment.WorldPosition\
			local desiredPos	=(CF(ground, ground+self.MovementDirectionXZ)*ANGLES(-cycle, 0, 0)*strideCF).p\
			local offset		=(desiredPos-hip)--vector from hip to the circle\
			local raycastResult = workspace:Raycast(hip,offset.unit*(offset.magnitude+strideOffset),raycastParams)\
			local footPos = raycastResult and raycastResult.Position or (hip + offset.unit*(offset.magnitude+strideOffset))\
\
			--debug foot pos position\
			--local part = Instance.new(\"Part\")\
			--part.CanCollide = false\
			--part.CanTouch = false\
			--part.BrickColor = BrickColor.Red()\
			--part.Anchored = true\
			--part.CanQuery = false\
			--part.Size = Vector3.new(0.1,0.1,0.1)\
			--part.Position = footPos\
			--part.Parent = workspace\
			--game.Debris:AddItem(part,0.1)\
\
			--Do IK towards foot pos\
			--Leg.CCDIKController:CCDIKIterateOnce(footPos,IKTolerance)\
			--Iterating once won't fully track the footPos, needs to iterate until\
			Leg.CCDIKController:CCDIKIterateUntil(footPos,IKTolerance)\
\
			if not Leg.TouchGround and raycastResult then\
				--print(\"Stomp\")\
				self.FootStep:Fire(raycastResult)\
			end\
			--\
			if raycastResult then -- hit ground so raycast result\
				Leg.TouchGround = true\
			else\
				Leg.TouchGround = false\
			end\
		end\
	else--stand still\
		for _, Leg in pairs(self.Legs) do\
			local strideCF = Leg.StrideCF or self.DefaultStrideCF\
			local strideOffset = Leg.StrideOffset or self.DefaultStrideOffset\
			local raycastParams = self.RaycastParams\
			local IKTolerance = Leg.IKTolerance or 0\
\
			local hip			=Leg.HipAttachment.WorldPosition\
			--Position of where the lower leg should be, spread out\
			local desiredPos		=Leg.FootAttachment.WorldPosition+DOWN\
			local offset		=(desiredPos-hip)--vector from hip to the circle\
			local raycastResult = workspace:Raycast(hip,offset.unit*(offset.magnitude+strideOffset),raycastParams)\
			local footPos = raycastResult and raycastResult.Position or (hip + offset.unit*(offset.magnitude+strideOffset))\
\
			--Do IK towards foot pos\
			Leg.CCDIKController:CCDIKIterateOnce(footPos,IKTolerance)\
			--Leg.LimbChain:IterateOnce(footPos,0.1)\
			--Leg.LimbChain:UpdateMotors()\
			if not Leg.TouchGround and raycastResult then\
				--print(\"Stomp\")\
				self.FootStep:Fire(raycastResult)\
			end\
\
			if raycastResult then -- hit ground so raycast result\
				Leg.TouchGround = true\
			else\
				Leg.TouchGround = false\
			end\
\
		end\
	end\
\
end\
\
\
function ProceduralAnimatorClass:MoveTorso(stepCycle,dt10,rootVelocity)\
\
	local lowercf = self.RootPart.CFrame\
	local waistjoint = self.RootMotor\
	local waist1 = self.RootMotorC1Store\
	local rootvel = rootVelocity\
\
\
	if self.rootVelocityMagnitude > 0.1 then\
\
		self.WaistCycle = (self.WaistCycle+stepCycle)%360\
\
		local relv0		=lowercf:vectorToObjectSpace(rootvel)\
		local relv1		=relv0*0.2\
\
		do -- Upper Torso\
			local bounceCFrame = CFrame.new(0,self.WalkBounce*math.cos((self.WaistCycle+90+45)*2),0)\
\
			local sway = math.rad(-relv1.X)+0.08*math.cos(self.WaistCycle+90)\
			local swayY = 0.1*math.cos(self.WaistCycle)-2*math.rad(relv1.X)\
			local swayX = math.rad(relv1.Z)*0.5*self.SwayX\
			local goalCF = bounceCFrame*waist1*ANGLES(swayX,swayY,sway):inverse()\
			-- goalCF *= CFrame.new(0,math.cos((self.WaistCycle+90+45)*2),0)-- Up and down\
			--goalCF *= CFrame.new(0,self.WalkBounce*math.cos((self.WaistCycle+90+45)*2),0)-- Up and down\
			--local rotationOnly = goalCF-goalCF.Position\
			waistjoint.C1	=	waistjoint.C1:Lerp(goalCF,dt10)\
		end\
\
	else\
		--when not moving go back to original position\
		local goalCF = waistjoint.C1:Lerp(waist1, dt10)\
		--local rotationOnly = goalCF-goalCF.Position\
		waistjoint.C1	= goalCF\
	end\
end\
\
\
function ProceduralAnimatorClass:Animate(dt)\
\
	-- Begin the step-------\
	local dt10 = math.min(dt*10, 1) -- Normalize dt for our needs\
\
	local rootpart = self.RootPart\
	local rootvel0 = rootpart.Velocity -- Our movement velocity\
\
	local rootVelocity = rootvel0 * x_and_y --XY plane velocity only\
	local rootVelocityMagnitude = rootVelocity.Magnitude --root velocity magnitude\
	self.rootVelocityMagnitude = rootVelocityMagnitude\
\
	if self.EngineSound then\
		self.EngineSound.PlaybackSpeed = (rootVelocityMagnitude / self.MaxSpeed) + 0.6\
	end\
\
	--if moving then lerp current direction\
	if rootVelocityMagnitude > 0.1 then \
		--lerp current direction towards curren velocity\
		self.MovementDirectionXZ = self.MovementDirectionXZ:Lerp(rootVelocity.unit, dt10) \
	end\
\
	local relativizeToHumanoidSpeed = rootVelocityMagnitude/16 --default walk speed is 16\
	local stepCycle = relativizeToHumanoidSpeed*dt*self.CycleSpeed\
\
	self:MoveLegs(stepCycle,dt)\
	if self.RootMotor then\
		self:MoveTorso(stepCycle,dt10,rootVelocity)\
	end\
\
end\
\
function ProceduralAnimatorClass:ConnectFootStepSound(sound : Sound)\
	self.FootStep:Connect(function(raycastResult)\
		local soundPositionAttachment = Instance.new(\"Attachment\")\
		soundPositionAttachment.WorldPosition = raycastResult.Position\
		soundPositionAttachment.Parent = workspace.Terrain\
\
		local footStepSound = sound:Clone()\
		local randomPlaybackSpeed = self.RandomNumGenerator:NextNumber(0.7,1)\
		footStepSound.PlaybackSpeed = randomPlaybackSpeed\
\
		local reverbEffect = Instance.new(\"ReverbSoundEffect\")\
		reverbEffect.Density = 0.8\
		reverbEffect.DecayTime = 1\
		reverbEffect.Parent = footStepSound\
		footStepSound.PlayOnRemove = true\
\
		footStepSound.Parent = soundPositionAttachment\
		soundPositionAttachment:Destroy()\
	end)\
end\
\
function ProceduralAnimatorClass:StartEngineSound(sound : Sound)\
	local engineSound = sound:Clone()\
	engineSound.Parent = self.RootPart\
	engineSound.Looped = true\
	engineSound:Play()\
end\
\
function ProceduralAnimatorClass:InitDragDebug()\
	for _, Leg in pairs(self.Legs) do\
		Leg.CCDIKController:InitDragDebug()\
	end\
end\
\
function ProceduralAnimatorClass:Destroy()\
	if self.FootStep then\
		self.FootStep:Destroy()\
	end\
	self = nil\
end\
\
return ProceduralAnimatorClass" end)
I[31] = Instance.new("ObjectValue")
I[31].Name = "FootStepSound"
I[32] = Instance.new("ModuleScript")
I[32].Name = "Signal"
set(I[32], "Source", "")
pcall(function() I[32].Source ..= "--------------------------------------------------------------------------------\
--               Batched Yield-Safe Signal Implementation                     --\
-- This is a Signal class which has effectively identical behavior to a       --\
-- normal RBXScriptSignal, with the only difference being a couple extra      --\
-- stack frames at the bottom of the stack trace when an error is thrown.     --\
-- This implementation caches runner coroutines, so the ability to yield in   --\
-- the signal handlers comes at minimal extra cost over a naive signal        --\
-- implementation that either always or never spawns a thread.                --\
--                                                                            --\
-- API:                                                                       --\
--   local Signal = require(THIS MODULE)                                      --\
--   local sig = Signal.new()                                                 --\
--   local connection = sig:Connect(function(arg1, arg2, ...) ... end)        --\
--   sig:Fire(arg1, arg2, ...)                                                --\
--   connection:Disconnect()                                                  --\
--   sig:DisconnectAll()                                                      --\
--   local arg1, arg2, ... = sig:Wait()                                       --\
--                                                                            --\
-- Licence:                                                                   --\
--   Licenced under the MIT licence.                                          --\
--                                                                            --\
-- Authors:                                                                   --\
--   stravant - July 31st, 2021 - Created the file.                           --\
--------------------------------------------------------------------------------\
\
-- The currently idle thread to run the next handler on\
local freeRunnerThread = nil\
\
-- Function which acquires the currently idle handler runner thread, runs the\
-- function fn on it, and then releases the thread, returning it to being the\
-- currently idle one.\
-- If there was a currently idle runner thread already, that's okay, that old\
-- one will just get thrown and eventually GCed.\
local function acquireRunnerThreadAndCallEventHandler(fn, ...)\
	local acquiredRunnerThread = freeRunnerThread\
	freeRunnerThread = nil\
	fn(...)\
	-- The handler finished running, this runner thread is free again.\
	freeRunnerThread = acquiredRunnerThread\
end\
\
-- Coroutine runner that we create coroutines of. The coroutine can be \
-- repeatedly resumed with functions to run followed by the argument to run\
-- them with.\
local function runEventHandlerInFreeThread(...)\
	acquireRunnerThreadAndCallEventHandler(...)\
	while true do\
		acquireRunnerThreadAndCallEventHandler(coroutine.yield())\
	end\
end\
\
-- Connection class\
local Connection = {}\
Connection.__index = Connection\
\
function Connection.new(signal, fn)\
	return setmetatable({\
		_connected = true,\
		_signal = signal,\
		_fn = fn,\
		_next = false,\
	}, Connection)\
end\
\
function Connection:Disconnect()\
	assert(self._connected, \"Can't disconnect a connection twice.\", 2)\
	self._connected = false\
\
	-- Unhook the node, but DON'T clear it. That way any fire calls that are\
	-- currently sitting on this node will be able to iterate forwards off of\
	-- it, but any subsequent fire calls will not hit it, and it will be GCed\
	-- when no more fire calls are sitting on it.\
	if self._signal._handlerListHead == self then\
		self._signal._handlerListHead = self._next\
	else\
		local prev = self._signal._handlerListHead\
		while prev and prev._next ~= self do\
			prev = prev._next\
		end\
		if prev then\
			prev._next = self._next\
		end\
	end\
end\
\
-- Make Connection strict\
setmetatable(Connection, {\
	__index = function(tb, key)\
		error((\"Attempt to get Connection::%s (not a valid member)\"):format(tostring(key)), 2)\
	end,\
	__newindex = function(tb, key, value)\
		error((\"Attempt to set Connection::%s (not a valid member)\"):format(tostring(key)), 2)\
	end\
})\
\
-- Signal class\
local Signal = {}\
Signal.__index = Signal\
\
function Signal.new()\
	return setmetatable({\
		_handlerListHead = false,	\
	}, Signal)\
end\
\
function Signal:Connect(fn)\
	local connection = Connection.new(self, fn)\
	if self._handlerListHead then\
		connection._next = self._handlerListHead\
		self._handlerListHead = connection\
	else\
		self._handlerListHead = connection\
	end\
	return connection\
end\
\
-- Disconnect all handlers. Since we use a linked list it suffices to clear the\
-- reference to the head handler.\
function Signal:DisconnectAll()\
	self._handlerListHead = false\
end\
\
-- Signal:Fire(...) implemented by running the handler functions on the\
-- coRunnerThread, and any time the resulting thread yielded without returning\
-- to us, that means that it yielded to the Roblox scheduler and has been taken\
-- over by Roblox scheduling, meaning we have to make a new coroutine runner.\
function Signal:Fire(...)\
	local item = self._handlerListHead\
	while item do\
		if item._connected then\
			if not freeRunnerThread then\
				freeRunnerThread = coroutine.create(runEventHandlerInFreeThread)\
			end\
			task.spawn(freeRunnerThread, item._fn, ...)\
		end\
		item = item._next\
	end\
end\
\
-- Implement Signal:Wait() in terms of a temporary connection using\
-- a Signal:Connect() which disconnects itself.\
function Signal:Wait()\
	local waitingCoroutine = coroutine.running()\
	local cn;\
	cn = self:Connect(function(...)\
		cn:Disconnect()\
		task.spawn(waitingCoroutine, ...)\
	end)\
	return coroutine.yield()\
end\
\
-- Make signal strict\
setmetatable(Signal, {\
	__index = function(tb, key)\
		error((\"Attempt to get Signal::%s (not a valid member)\"):format(tostring(key)), 2)\
	end,\
	__newindex = function(tb, key, value)\
		error((\"Attempt to set Signal::%s (not a valid member)\"):format(tostring(key)), 2)\
	end\
})\
\
return Signal" end)
I[33] = Instance.new("Sound")
I[33].Name = "SourceEngineGrass"
set(I[33], "AudioContent", Content.fromUri("rbxassetid://140594308250996"))
set(I[33], "RollOffMaxDistance", 135)
set(I[33], "SoundId", "rbxassetid://140594308250996")
I[34] = Instance.new("Accessory")
I[34].Name = "Accessory (MeshPartAccessory)"
set(I[34], "AttachmentForward", Vector3.new(3.0299813e-15, 4.1444258e-16, 1))
set(I[34], "AttachmentPoint", CFrame.new(-0.30611002, -0.09942913, 0.118679106, -1, -7.8713756e-09, -3.0299813e-15, -7.8713756e-09, 1, -4.1444258e-16, 3.0299813e-15, -4.1444255e-16, -1))
set(I[34], "AttachmentPos", Vector3.new(-0.30611002, -0.09942913, 0.118679106))
set(I[34], "AttachmentRight", Vector3.new(-1, -7.8713756e-09, 3.0299813e-15))
set(I[34], "AttachmentUp", Vector3.new(-7.8713756e-09, 1, -4.1444255e-16))
I[35] = Instance.new("Configuration")
I[35].Name = "ThumbnailConfiguration"
I[36] = Instance.new("ObjectValue")
I[36].Name = "ThumbnailCameraTarget"
I[37] = Instance.new("CFrameValue")
I[37].Name = "ThumbnailCameraValue"
set(I[37], "Value", CFrame.new(0.59355307, 0.21539497, 1.0634902, 0.8732057, -0.084873684, 0.47990435, -7.450581e-09, 0.98471856, 0.17415284, -0.48735178, -0.15207125, 0.8598619))
I[38] = Instance.new("Part")
I[38].Name = "Handle"
set(I[38], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[38], "CFrame", CFrame.new(-84.39711, 5.152232, -22.687775, -1, -7.8713756e-09, -2.1688382e-16, -7.850705e-09, 0.997374, -0.07242331, 5.7007127e-10, -0.07242331, -0.997374))
set(I[38], "CanCollide", false)
set(I[38], "Size", Vector3.new(1, 1, 1))
set(I[38], "TopSurface", Enum.SurfaceType.Smooth)
I[39] = Instance.new("Attachment")
I[39].Name = "FaceFrontAttachment"
set(I[39], "Axis", Vector3.new(-1, -7.8713756e-09, -2.1688382e-16))
set(I[39], "CFrame", CFrame.new(-0.30612183, -0.099419594, 0.09123993, -1, -7.850705e-09, 5.7007127e-10, -7.8713756e-09, 0.997374, -0.07242331, -2.1688382e-16, -0.07242331, -0.997374))
set(I[39], "Orientation", Vector3.new(4.153186, 180, -4.5218403e-07))
set(I[39], "Position", Vector3.new(-0.30612183, -0.099419594, 0.09123993))
set(I[39], "SecondaryAxis", Vector3.new(-7.850705e-09, 0.997374, -0.07242331))
set(I[39], "WorldAxis", Vector3.new(1, 1.5707443e-17, -5.7303235e-18))
set(I[39], "WorldCFrame", CFrame.new(-84.09099, 5.046466, -22.771574, 1, 1.5707443e-17, -5.7303235e-18, 1.5707443e-17, 1, 0, -5.7303235e-18, 0, 1))
set(I[39], "WorldOrientation", Vector3.new(5.1571207e-33, 3.2832336e-16, 8.999702e-16))
set(I[39], "WorldPosition", Vector3.new(-84.09099, 5.046466, -22.771574))
set(I[39], "WorldSecondaryAxis", Vector3.new(1.5707443e-17, 1, 0))
I[40] = Instance.new("StringValue")
I[40].Name = "AvatarPartScaleType"
set(I[40], "Value", "Classic")
I[41] = Instance.new("Weld")
I[41].Name = "AccessoryWeld"
set(I[41], "C0", CFrame.new(-0.30612183, -0.099419594, 0.09123993, -1, -7.850705e-09, 5.7007127e-10, -7.8713756e-09, 0.997374, -0.07242331, -2.1688382e-16, -0.07242331, -0.997374))
set(I[41], "C1", CFrame.new(0, 0, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[42] = Instance.new("SpecialMesh")
I[42].Name = "SpecialMesh"
set(I[42], "MeshType", Enum.MeshType.FileMesh)
set(I[42], "MeshContent", Content.fromUri("rbxassetid://18968673783"))
set(I[42], "MeshId", "rbxassetid://18968673783")
set(I[42], "TextureContent", Content.fromUri("rbxassetid://18968673812"))
set(I[42], "TextureId", "rbxassetid://18968673812")
I[43] = Instance.new("Accessory")
I[43].Name = "Accessory (MeshPartAccessory)"
set(I[43], "AttachmentForward", Vector3.new(0, 0, 1))
set(I[43], "AttachmentPoint", CFrame.new(0.32458496, -0.08301067, 0.115623474, -1, 0, 0, 0, 1, 0, 0, 0, -1))
set(I[43], "AttachmentPos", Vector3.new(0.32458496, -0.08301067, 0.115623474))
set(I[43], "AttachmentRight", Vector3.new(-1, 0, 0))
I[44] = Instance.new("Configuration")
I[44].Name = "ThumbnailConfiguration"
I[45] = Instance.new("ObjectValue")
I[45].Name = "ThumbnailCameraTarget"
I[46] = Instance.new("CFrameValue")
I[46].Name = "ThumbnailCameraValue"
set(I[46], "Value", CFrame.new(-1.6342773, 0.055132866, 1.2025986, 0.5686723, 0.03099875, -0.8220367, 1.5133992e-09, 0.999329, 0.03768087, 0.8225713, -0.021428177, 0.56829506))
I[47] = Instance.new("Part")
I[47].Name = "Handle"
set(I[47], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[47], "CFrame", CFrame.new(-83.7664, 5.1294765, -22.655952, -1, 0, 0, 0, 1, 0, 0, 0, -1))
set(I[47], "CanCollide", false)
set(I[47], "Size", Vector3.new(1, 1, 1))
set(I[47], "TopSurface", Enum.SurfaceType.Smooth)
I[48] = Instance.new("Attachment")
I[48].Name = "FaceFrontAttachment"
set(I[48], "Axis", Vector3.new(-1, 0, 0))
set(I[48], "CFrame", CFrame.new(0.32458496, -0.08301067, 0.115623474, -1, 0, 0, 0, 1, 0, 0, 0, -1))
set(I[48], "Orientation", Vector3.new(0, 180, 0))
set(I[48], "Position", Vector3.new(0.32458496, -0.08301067, 0.115623474))
set(I[48], "WorldCFrame", CFrame.new(-84.09099, 5.046466, -22.771576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[48], "WorldPosition", Vector3.new(-84.09099, 5.046466, -22.771576))
I[49] = Instance.new("StringValue")
I[49].Name = "AvatarPartScaleType"
set(I[49], "Value", "Classic")
I[50] = Instance.new("SpecialMesh")
I[50].Name = "SpecialMesh"
set(I[50], "MeshType", Enum.MeshType.FileMesh)
set(I[50], "MeshContent", Content.fromUri("rbxassetid://92424741876835"))
set(I[50], "MeshId", "rbxassetid://92424741876835")
set(I[50], "TextureContent", Content.fromUri("rbxassetid://101009951472584"))
set(I[50], "TextureId", "rbxassetid://101009951472584")
I[51] = Instance.new("Weld")
I[51].Name = "AccessoryWeld"
set(I[51], "C0", CFrame.new(0.32458496, -0.08301067, 0.115623474, -1, 0, 0, 0, 1, 0, 0, 0, -1))
set(I[51], "C1", CFrame.new(0, 0, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[52] = Instance.new("Script")
I[52].Name = "health"
set(I[52], "Source", "")
pcall(function() I[52].Source ..= "script.Parent.Humanoid.MaxHealth = math.huge\
script.Parent.Humanoid.Health = math.huge" end)
I[53] = Instance.new("LocalScript")
I[53].Name = "LocalScript"
set(I[53], "Source", "")
pcall(function() I[53].Source ..= "task.wait(1)\
-- initialize local variables\
local camera = workspace.CurrentCamera\
local player = game.Players.LocalPlayer\
local character = player.Character\
local humanoid = character.Humanoid\
\
-- camera settings\
player.CameraMaxZoomDistance = 35 -- force first person\
camera.FieldOfView = 100\
humanoid.CameraOffset = Vector3.new(0, 0, -1)\
\
-- set and keep every body part Transparency to its real transparency\
for childIndex, child in pairs(character:GetChildren()) do\
	if child:IsA(\"BasePart\") and child.Name ~= \"Head\" then\
\
		child:GetPropertyChangedSignal(\"LocalTransparencyModifier\"):Connect(function()\
			child.LocalTransparencyModifier = child.Transparency\
		end)\
\
		child.LocalTransparencyModifier = child.Transparency\
\
	end\
end\
\
-- if the player steps in a vehicle\
camera:GetPropertyChangedSignal(\"CameraSubject\"):Connect(function()\
	if camera.CameraSubject:IsA(\"VehicleSeat\") then\
		camera.CameraSubject = humanoid\
	end\
end)" end)
I[54] = Instance.new("LocalScript")
I[54].Name = "FPBA"
set(I[54], "Source", "")
pcall(function() I[54].Source ..= "--[[\
	Notes:	\
	- Head & Face Accessories are only visible in 3rd person.\
	- All other accessories remain visible at all times.\
	- The script runs every frame for smooth updates.\
\
	Use:\
	- Place into StarterPlayer.StarterCharacterScripts\
--]]\
\
local player = game.Players.LocalPlayer\
local character = player.Character or player.CharacterAdded:Wait()\
local camera = game:GetService(\"Workspace\").CurrentCamera\
local runService = game:GetService(\"RunService\")\
\
runService.RenderStepped:Connect(function()\
	if character:FindFirstChild(\"RightUpperArm\") and character:FindFirstChild(\"LeftUpperArm\") then\
		-- Make arms, legs, and torso visible\
		for _, partName in pairs({\
			\"RightUpperArm\", \"RightLowerArm\", \"RightHand\", \
			\"LeftUpperArm\", \"LeftLowerArm\", \"LeftHand\", \
			\"RightUpperLeg\", \"RightLowerLeg\", \"RightFoot\", \
			\"LeftUpperLeg\", \"LeftLowerLeg\", \"LeftFoot\", \
			\"UpperTorso\", \"LowerTorso\"}) do\
\
			local part = character:FindFirstChild(partName)\
			if part then\
				part.LocalTransparencyModifier = 0 -- Ensure visibility\
			end\
		end\
	end\
\
	runService.RenderStepped:Wait()\
\
	local isFirstPerson = (character:FindFirstChild(\"Head\") and character.Head.LocalTransparencyModifier == 1)\
\
	for _, accessory in pairs(character:GetChildren()) do\
		if accessory:IsA(\"Accessory\") and accessory:FindFirstChild(\"Handle\") then\
			local handle = accessory.Handle\
\
			-- Check if the accessory is a head or face accessory\
			local isHeadAccessory = handle:FindFirstChild(\"HairAttachment\") or \
				handle:FindFirstChild(\"HatAttachment\")\
			local isFaceAccessory = handle:FindFirstChild(\"FaceCenterAttachment\") or\
				handle:FindFirstChild(\"FaceFrontAttachment\")\
\
			if isFirstPerson and (isHeadAccessory or isFaceAccessory) then\
				-- Hide head & face accessories in first-person\
				handle.LocalTransparencyModifier = 1\
			else\
				-- Show everything in 3rd person, and keep all non-head accessories visible always\
				handle.LocalTransparencyModifier = 0\
\
				-- Make all parts inside the accessory visible\
				for _, part in pairs(accessory:GetDescendants()) do\
					if part:IsA(\"BasePart\") then\
						part.LocalTransparencyModifier = 0\
					end\
				end\
			end\
		end\
	end\
end)\
" end)
I[55] = Instance.new("Accessory")
I[55].Name = "Accessory (Meshes/toque03Accessory)"
set(I[55], "AttachmentForward", Vector3.new(-3.0299813e-15, 4.1444258e-16, -1))
set(I[55], "AttachmentPoint", CFrame.new(4.8549566e-07, 0.5791297, -0.022964418, 1, 7.8713756e-09, 3.0299813e-15, -7.8713756e-09, 1, -4.1444258e-16, -3.0299813e-15, 4.1444255e-16, 1))
set(I[55], "AttachmentPos", Vector3.new(4.8549566e-07, 0.5791297, -0.022964418))
set(I[55], "AttachmentRight", Vector3.new(1, -7.8713756e-09, -3.0299813e-15))
set(I[55], "AttachmentUp", Vector3.new(7.8713756e-09, 1, 4.1444255e-16))
I[56] = Instance.new("Configuration")
I[56].Name = "ThumbnailConfiguration"
I[57] = Instance.new("ObjectValue")
I[57].Name = "ThumbnailCameraTarget"
I[58] = Instance.new("CFrameValue")
I[58].Name = "ThumbnailCameraValue"
set(I[58], "Value", CFrame.new(-0.8603852, 0.01827262, -1.2287573, -0.81915206, 0.015014482, -0.57337993, 0, 0.99965733, 0.02617695, 0.57357645, 0.021442903, -0.8188714))
I[59] = Instance.new("Part")
I[59].Name = "Handle"
set(I[59], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[59], "CFrame", CFrame.new(-84.09099, 5.067336, -22.148611, 1, -7.8713756e-09, -3.0299813e-15, 7.8713756e-09, 1, 4.1444255e-16, 3.0299813e-15, -4.1444258e-16, 1))
set(I[59], "CanCollide", false)
set(I[59], "CanQuery", false)
set(I[59], "Size", Vector3.new(1, 1, 1))
set(I[59], "TopSurface", Enum.SurfaceType.Smooth)
I[60] = Instance.new("StringValue")
I[60].Name = "AvatarPartScaleType"
set(I[60], "Value", "Classic")
I[61] = Instance.new("Vector3Value")
I[61].Name = "OriginalSize"
set(I[61], "Value", Vector3.new(1, 1, 1))
I[62] = Instance.new("SpecialMesh")
I[62].Name = "SpecialMesh"
set(I[62], "MeshType", Enum.MeshType.FileMesh)
set(I[62], "MeshContent", Content.fromUri("rbxassetid://15200555540"))
set(I[62], "MeshId", "rbxassetid://15200555540")
set(I[62], "TextureContent", Content.fromUri("rbxassetid://15200581550"))
set(I[62], "TextureId", "rbxassetid://15200581550")
I[63] = Instance.new("Attachment")
I[63].Name = "HatAttachment"
set(I[63], "Axis", Vector3.new(1, -7.8713756e-09, -3.0299813e-15))
set(I[63], "CFrame", CFrame.new(4.8549566e-07, 0.5791297, -0.022964418, 1, 7.8713756e-09, 3.0299813e-15, -7.8713756e-09, 1, -4.1444258e-16, -3.0299813e-15, 4.1444255e-16, 1))
set(I[63], "Orientation", Vector3.new(2.374581e-14, 1.7360514e-13, -4.5099657e-07))
set(I[63], "Position", Vector3.new(4.8549566e-07, 0.5791297, -0.022964418))
set(I[63], "SecondaryAxis", Vector3.new(7.8713756e-09, 1, 4.1444255e-16))
set(I[63], "WorldAxis", Vector3.new(1, -1.2557532e-30, 0))
set(I[63], "WorldCFrame", CFrame.new(-84.09099, 5.646466, -22.171576, 1, -1.2557532e-30, 0, -1.2557532e-30, 1, 0, 0, 0, 1))
set(I[63], "WorldOrientation", Vector3.new(0, 0, -7.1949354e-29))
set(I[63], "WorldPosition", Vector3.new(-84.09099, 5.646466, -22.171576))
set(I[63], "WorldSecondaryAxis", Vector3.new(-1.2557532e-30, 1, 0))
I[64] = Instance.new("Weld")
I[64].Name = "AccessoryWeld"
set(I[64], "C0", CFrame.new(4.8549566e-07, 0.5791297, -0.022964418, 1, 7.8713756e-09, 3.0299813e-15, -7.8713756e-09, 1, -4.1444258e-16, -3.0299813e-15, 4.1444255e-16, 1))
set(I[64], "C1", CFrame.new(0, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[65] = Instance.new("LocalScript")
I[65].Name = "PlayerScriptsLoader"
set(I[65], "Source", "")
pcall(function() I[65].Source ..= "--[[\
	PlayerScriptsLoader - This script requires and instantiates the PlayerModule singleton\
\
	2018 PlayerScripts Update - AllYourBlox\
--]]\
\
require(script.Parent:WaitForChild(\"PlayerModule\"))\
" end)
I[66] = Instance.new("Accessory")
I[66].Name = "Accessory (Helmet Foliage Summer V.1)"
I[67] = Instance.new("Configuration")
I[67].Name = "ThumbnailConfiguration"
I[68] = Instance.new("ObjectValue")
I[68].Name = "ThumbnailCameraTarget"
I[69] = Instance.new("CFrameValue")
I[69].Name = "ThumbnailCameraValue"
set(I[69], "Value", CFrame.new(-1.1874924, 0.16369772, -1.9112091, -0.8493964, 0.038294055, -0.5263643, -6.685918e-09, 0.99736416, 0.07256022, 0.52775556, 0.0616324, -0.84715736))
I[70] = Instance.new("Part")
I[70].Name = "Handle"
set(I[70], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[70], "CFrame", CFrame.new(-84.080986, 5.9964657, -22.211576, 1, -1.2246469e-16, 1.2246469e-16, 1.2246469e-16, 1, 1.2246469e-16, -1.2246469e-16, -1.2246469e-16, 1))
set(I[70], "CanCollide", false)
set(I[70], "Size", Vector3.new(1.9395419, 1.580122, 1.929469))
set(I[70], "TopSurface", Enum.SurfaceType.Smooth)
I[71] = Instance.new("StringValue")
I[71].Name = "AvatarPartScaleType"
set(I[71], "Value", "Classic")
I[72] = Instance.new("Weld")
I[72].Name = "AccessoryWeld"
set(I[72], "C0", CFrame.new(-0.01, -0.35, 0.04, 1, 1.2246469e-16, -1.2246469e-16, -1.2246469e-16, 1, -1.2246469e-16, 1.2246469e-16, 1.2246469e-16, 1))
set(I[72], "C1", CFrame.new(0, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[73] = Instance.new("SpecialMesh")
I[73].Name = "Mesh"
set(I[73], "MeshType", Enum.MeshType.FileMesh)
set(I[73], "MeshContent", Content.fromUri("rbxassetid://131329516349760"))
set(I[73], "MeshId", "rbxassetid://131329516349760")
set(I[73], "TextureContent", Content.fromUri("rbxassetid://114706961570924"))
set(I[73], "TextureId", "rbxassetid://114706961570924")
I[74] = Instance.new("Attachment")
I[74].Name = "HatAttachment"
set(I[74], "Axis", Vector3.new(1, -1.2246469e-16, 1.2246469e-16))
set(I[74], "CFrame", CFrame.new(-0.01, -0.35, 0.04, 1, 1.2246469e-16, -1.2246469e-16, -1.2246469e-16, 1, -1.2246469e-16, 1.2246469e-16, 1.2246469e-16, 1))
set(I[74], "Orientation", Vector3.new(7.016709e-15, -7.016709e-15, -7.016709e-15))
set(I[74], "Position", Vector3.new(-0.01, -0.35, 0.04))
set(I[74], "SecondaryAxis", Vector3.new(1.2246469e-16, 1, 1.2246469e-16))
set(I[74], "WorldAxis", Vector3.new(1, 1.4997599e-32, 0))
set(I[74], "WorldCFrame", CFrame.new(-84.09099, 5.646466, -22.171576, 1, 1.4997599e-32, 0, 1.4997599e-32, 1, 0, 0, 0, 1))
set(I[74], "WorldOrientation", Vector3.new(0, 0, 8.592992e-31))
set(I[74], "WorldPosition", Vector3.new(-84.09099, 5.646466, -22.171576))
set(I[74], "WorldSecondaryAxis", Vector3.new(1.4997599e-32, 1, 0))
I[75] = Instance.new("Part")
I[75].Name = "HumanoidRootPart"
set(I[75], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[75], "CFrame", CFrame.new(-84.09099, 3.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[75], "CanCollide", false)
set(I[75], "EnableFluidForces", false)
set(I[75], "Size", Vector3.new(2, 2, 1))
set(I[75], "TopSurface", Enum.SurfaceType.Smooth)
set(I[75], "Transparency", 1)
I[76] = Instance.new("Attachment")
I[76].Name = "RootAttachment"
set(I[76], "WorldCFrame", CFrame.new(-84.09099, 3.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[76], "WorldPosition", Vector3.new(-84.09099, 3.546466, -22.171576))
I[77] = Instance.new("Motor6D")
I[77].Name = "RootJoint"
set(I[77], "MaxVelocity", 0.1)
set(I[77], "C0", CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0))
set(I[77], "C1", CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0))
I[78] = Instance.new("Shirt")
I[78].Name = "Clothing"
set(I[78], "ShirtTemplate", "rbxassetid://94275276882782")
set(I[78], "ShirtTemplateContent", Content.fromUri("rbxassetid://94275276882782"))
I[79] = Instance.new("Accessory")
I[79].Name = "Meshes/scrimAccessory"
set(I[79], "AccessoryType", Enum.AccessoryType.Hat)
set(I[79], "AttachmentPoint", CFrame.new(0.004121989, 0.0034213066, -0.05403298, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[79], "AttachmentPos", Vector3.new(0.004121989, 0.0034213066, -0.05403298))
I[80] = Instance.new("Part")
I[80].Name = "Handle"
set(I[80], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[80], "CFrame", CFrame.new(-84.09511, 5.6430445, -22.117542, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[80], "CanCollide", false)
set(I[80], "CanQuery", false)
set(I[80], "Size", Vector3.new(1, 1, 1))
set(I[80], "TopSurface", Enum.SurfaceType.Smooth)
I[80]:SetAttribute("RBXRefinementScale", Vector3.new(1, 1, 1))
I[81] = Instance.new("StringValue")
I[81].Name = "AvatarPartScaleType"
set(I[81], "Value", "Classic")
I[82] = Instance.new("Vector3Value")
I[82].Name = "OriginalSize"
set(I[82], "Value", Vector3.new(1, 1, 1))
I[83] = Instance.new("Weld")
I[83].Name = "AccessoryWeld"
set(I[83], "C0", CFrame.new(0.004121989, 0.0034213066, -0.05403298, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[83], "C1", CFrame.new(0, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[84] = Instance.new("Attachment")
I[84].Name = "HatAttachment"
set(I[84], "CFrame", CFrame.new(0.004121989, 0.0034213066, -0.05403298, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[84], "Position", Vector3.new(0.004121989, 0.0034213066, -0.05403298))
set(I[84], "WorldCFrame", CFrame.new(-84.09099, 5.646466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[84], "WorldPosition", Vector3.new(-84.09099, 5.646466, -22.171576))
I[85] = Instance.new("Vector3Value")
I[85].Name = "OriginalPosition"
set(I[85], "Value", Vector3.new(0.004121989, 0.0034213066, -0.05403298))
I[86] = Instance.new("SpecialMesh")
I[86].Name = "SpecialMesh"
set(I[86], "MeshType", Enum.MeshType.FileMesh)
set(I[86], "MeshContent", Content.fromUri("rbxassetid://14074122852"))
set(I[86], "MeshId", "rbxassetid://14074122852")
set(I[86], "TextureContent", Content.fromUri("rbxassetid://14074118668"))
set(I[86], "TextureId", "rbxassetid://14074118668")
I[87] = Instance.new("Part")
I[87].Name = "Left Arm"
set(I[87], "CFrame", CFrame.new(-85.59099, 3.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[87], "CanCollide", false)
set(I[87], "EnableFluidForces", false)
set(I[87], "Size", Vector3.new(1, 2, 1))
I[88] = Instance.new("Attachment")
I[88].Name = "LeftGripAttachment"
set(I[88], "CFrame", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[88], "Position", Vector3.new(0, -1, 0))
set(I[88], "WorldCFrame", CFrame.new(-85.59099, 2.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[88], "WorldPosition", Vector3.new(-85.59099, 2.546466, -22.171576))
I[89] = Instance.new("Attachment")
I[89].Name = "LeftShoulderAttachment"
set(I[89], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[89], "Position", Vector3.new(0, 1, 0))
set(I[89], "WorldCFrame", CFrame.new(-85.59099, 4.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[89], "WorldPosition", Vector3.new(-85.59099, 4.546466, -22.171576))
I[90] = Instance.new("Accessory")
I[90].Name = "Accessory (Issa Dagger Face Tattoo)"
set(I[90], "AttachmentPoint", CFrame.new(0.077, 5.817, -0.511, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[90], "AttachmentPos", Vector3.new(0.077, 5.817, -0.511))
I[91] = Instance.new("Configuration")
I[91].Name = "ThumbnailConfiguration"
I[92] = Instance.new("ObjectValue")
I[92].Name = "ThumbnailCameraTarget"
I[93] = Instance.new("CFrameValue")
I[93].Name = "ThumbnailCameraValue"
set(I[93], "Value", CFrame.new(-0.00035880506, 0.015523434, -0.6080335, -0.9993704, 0.001034395, 0.035465512, 0, 0.99957496, -0.029153824, -0.035480592, -0.02913547, -0.9989456))
I[94] = Instance.new("Part")
I[94].Name = "Handle"
set(I[94], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[94], "CFrame", CFrame.new(-84.094986, 5.3620477, -22.762518, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[94], "CanCollide", false)
set(I[94], "Size", Vector3.new(1, 1, 1))
set(I[94], "TopSurface", Enum.SurfaceType.Smooth)
I[95] = Instance.new("StringValue")
I[95].Name = "AvatarPartScaleType"
set(I[95], "Value", "Classic")
I[96] = Instance.new("Attachment")
I[96].Name = "FaceFrontAttachment"
set(I[96], "CFrame", CFrame.new(0.00399743, -0.3155818, -0.009057462, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[96], "Position", Vector3.new(0.00399743, -0.3155818, -0.009057462))
set(I[96], "WorldCFrame", CFrame.new(-84.09099, 5.046466, -22.771576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[96], "WorldPosition", Vector3.new(-84.09099, 5.046466, -22.771576))
I[97] = Instance.new("Weld")
I[97].Name = "AccessoryWeld"
set(I[97], "C0", CFrame.new(0.00399743, -0.3155818, -0.009057462, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[97], "C1", CFrame.new(0, 0, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[98] = Instance.new("SpecialMesh")
I[98].Name = "SpecialMesh"
set(I[98], "MeshType", Enum.MeshType.FileMesh)
set(I[98], "MeshContent", Content.fromUri("rbxassetid://18486056495"))
set(I[98], "MeshId", "rbxassetid://18486056495")
set(I[98], "TextureContent", Content.fromUri("rbxassetid://18486056438"))
set(I[98], "TextureId", "rbxassetid://18486056438")
I[99] = Instance.new("LocalScript")
I[99].Name = "Animate"
set(I[99], "Source", "")
pcall(function() I[99].Source ..= "-- humanoidAnimatePlayEmote.lua\
\
local Figure = script.Parent\
local Torso = Figure:WaitForChild(\"Torso\")\
local RightShoulder = Torso:WaitForChild(\"Right Shoulder\")\
local LeftShoulder = Torso:WaitForChild(\"Left Shoulder\")\
local RightHip = Torso:WaitForChild(\"Right Hip\")\
local LeftHip = Torso:WaitForChild(\"Left Hip\")\
local Neck = Torso:WaitForChild(\"Neck\")\
local Humanoid = Figure:WaitForChild(\"Humanoid\")\
local pose = \"Standing\"\
\
local EMOTE_TRANSITION_TIME = 0.1\
\
local userAnimateScaleRunSuccess, userAnimateScaleRunValue = pcall(function() return UserSettings():IsUserFeatureEnabled(\"UserAnimateScaleRun\") end)\
local userAnimateScaleRun = userAnimateScaleRunSuccess and userAnimateScaleRunValue\
\
local function getRigScale()\
	if userAnimateScaleRun then\
		return Figure:GetScale()\
	else\
		return 1\
	end\
end\
\
local currentAnim = \"\"\
local currentAnimInstance = nil\
local currentAnimTrack = nil\
local currentAnimKeyframeHandler = nil\
local currentAnimSpeed = 1.0\
local animTable = {}\
local animNames = { \
	idle = 	{	\
				{ id = \"http://www.roblox.com/asset/?id=180435571\", weight = 9 },\
				{ id = \"http://www.roblox.com/asset/?id=180435792\", weight = 1 }\
			},\
	walk = 	{ 	\
				{ id = \"http://www.roblox.com/asset/?id=180426354\", weight = 10 } \
			}, \
	run = 	{\
				{ id = \"run.xml\", weight = 10 } \
			}, \
	jump = 	{\
				{ id = \"http://www.roblox.com/asset/?id=125750702\", weight = 10 } \
			}, \
	fall = 	{\
				{ id = \"http://www.roblox.com/asset/?id=180436148\", weight = 10 } \
			}, \
	climb = {\
				{ id = \"http://www.roblox.com/asset/?id=180436334\", weight = 10 } \
			}, \
	sit = 	{\
				{ id = \"http://www.roblox.com/asset/?id=178130996\", weight = 10 } \
			},	\
	toolnone = {\
				{ id = \"http://www.roblox.com/asset/?id=182393478\", weight = 10 } \
			},\
	toolslash = {\
				{ id = \"http://www.roblox.com/asset/?id=129967390\", weight = 10 } \
--				{ id = \"slash.xml\", weight = 10 } \
			},\
	toollunge = {\
				{ id = \"http://www.roblox.com/asset/?id=129967478\", weight = 10 } \
			},\
	wave = {\
				{ id = \"http://www.roblox.com/asset/?id=128777973\", weight = 10 } \
			},\
	point = {\
				{ id = \"http://www.roblox.com/asset/?id=128853357\", weight = 10 } \
			},\
	dance1 = {\
				{ id = \"http://www.roblox.com/asset/?id=182435998\", weight = 10 }, \
				{ id = \"http://www.roblox.com/asset/?id=182491037\", weight = 10 }, \
				{ id = \"http://www.roblox.com/asset/?id=182491065\", weight = 10 } \
			},\
	dance2 = {\
				{ id = \"http://www.roblox.com/asset/?id=182436842\", weight = 10 }, \
				{ id = \"http://www.roblox.com/asset/?id=182491248\", weight = 10 }, \
				{ id = \"http://www.roblox.com/asset/?id=182491277\", weight = 10 } \
			},\
	dance3 = {\
				{ id = \"http://www.roblox.com/asset/?id=182436935\", weight = 10 }, \
				{ id = \"http://www.roblox.com/asset/?id=182491368\", weight = 10 }, \
				{ id = \"http://www.roblox.com/asset/?id=182491423\", weight = 10 } \
			},\
	laugh = {\
				{ id = \"http://www.roblox.com/asset/?id=129423131\", weight = 10 } \
			},\
	cheer = {\
				{ id = \"http://www.roblox.com/asset/?id=129423030\", weight = 10 } \
			},\
}\
local dances = {\"dance1\", \"dance2\", \"dance3\"}\
\
-- Existance in this list signifies that it is an emote, the value indicates if it is a looping emote\
local emoteNames = { wave = false, point = false, dance1 = true, dance2 = true, dance3 = true, laugh = false, cheer = false}\
\
function configureAnimationSet(name, fileList)\
	if (animTable[name] ~= nil) then\
		for _, connection in pairs(animTable[name].connections) do\
			connection:disconnect()\
		end\
	end\
	animTable[name] = {}\
	animTable[name].count = 0\
	animTable[name].totalWeight = 0	\
	animTable[name].connections = {}\
\
	-- check for config values\
	local config = script:FindFirstChild(name)\
	if (config ~= nil) then\
--		print(\"Loading anims \" .. name)\
		table.insert(animTable[name].connections, config.ChildAdded:connect(function(child) configureAnimationSet(name, fileList) end))\
		table.insert(animTable[name].connections, config.ChildRemoved:connect(function(child) configureAnimationSet(name, fileList) end))\
		local idx = 1\
		for _, childPart in pairs(config:GetChildren()) do\
			if (childPart:IsA(\"Animation\")) then\
				table.insert(animTable[name].connections, childPart.Changed:connect(function(property) configureAnimationSet(name, fileList) end))\
				animTable[name][idx] = {}\
				animTable[name][idx].anim = childPart\
				local weightObject = childPart:FindFirstChild(\"Weight\")\
				if (weightObject == nil) then\
					animTable[name][idx].weight = 1\
				else\
					animTable[name][idx].weight = weightObject.Value\
				end\
				animTable[name].count = animTable[name].count + 1\
				animTable[name].totalWeight = animTable[name].totalWeight + animTable[name][idx].weight\
	--			print(name .. \" [\" .. idx .. \"] \" .. animTable[name][idx].anim.AnimationId .. \" (\" .. animTable[name][idx].weight .. \")\")\
				idx = idx + 1\
			end\
		end\
	end\
\
	-- fallback to defaults\
	if (animTable[name].count <= 0) then\
		for idx, anim in pairs(fileList) do\
			animTable[name][idx] = {}\
			animTable[name][idx].anim = Instance.new(\"Animation\")\
			animTable[name][idx].anim.Name = name\
			animTable[name][idx].anim.AnimationId = anim.id\
			animTable[name][idx].weight = anim.weight\
			animTable[name].count = animTable[name].count + 1\
			animTable[name].totalWeight = animTable[name].totalWeight + anim.weight\
--			print(name .. \" [\" .. idx .. \"] \" .. anim.id .. \" (\" .. anim.weight .. \")\")\
		end\
	end\
end\
\
-- Setup animation objects\
function scriptChildModified(child)\
	local fileList = animNames[child.Name]\
	if (fileList ~= nil) then\
		configureAnimationSet(child.Name, fileList)\
	end	\
end\
\
script.ChildAdded:connect(scriptChildModified)\
script.ChildRemoved:connect(scriptChildModified)\
\
-- Clear any existing animation tracks\
-- Fixes issue with characters that are moved in and out of the Workspace accumulating tracks\
local animator = if Humanoid then Humanoid:FindFirstChildOfClass(\"Animator\") else nil\
if animator then\
	local animTracks = animator:GetPlayingAnimationTracks()\
	for i,track in ipairs(animTracks) do\
		track:Stop(0)\
		track:Destroy()\
	end\
end\
\
\
for name, fileList in pairs(animNames) do \
	configureAnimationSet(name, fileList)\
end	\
\
-- ANIMATION\
\
-- declarations\
local toolAnim = \"None\"\
local toolAnimTime = 0\
\
local jumpAnimTime = 0\
local jumpAnimDuration = 0.3\
\
local toolTransitionTime = 0.1\
local fallTransitionTime = 0.3\
local jumpMaxLimbVelocity = 0.75\
\
-- functions\
\
function stopAllAnimations()\
	local oldAnim = currentAnim\
\
	-- return to idle if finishing an emote\
	if (emoteNames[oldAnim] ~= nil and emoteNames[oldAnim] == false) then\
		oldAnim = \"idle\"\
	end\
\
	currentAnim = \"\"\
	currentAnimInstance = nil\
	if (currentAnimKeyframeHandler ~= nil) then\
		currentAnimKeyframeHandler:disconnect()\
	end\
\
	if (currentAnimTrack ~= nil) then\
		currentAnimTrack:Stop()\
		currentAnimTrack:Destroy()\
		currentAnimTrack = nil\
	end\
	return oldAnim\
end\
\
function setAnimationSpeed(speed)\
	if speed ~= currentAnimSpeed then\
		currentAnimSpeed = speed\
		currentAnimTrack:AdjustSpeed(currentAnimSpeed)\
	end\
end\
\
function keyFrameReachedFunc(frameName)\
	if (frameName == \"End\") then\
\
		local repeatAnim = currentAnim\
		-- return to idle if finishing an emote\
		if (emoteNames[repeatAnim] ~= nil and emoteNames[repeatAnim] == false) then\
			repeatAnim = \"idle\"\
		end\
		\
		local animSpeed = currentAnimSpeed\
		playAnimation(repeatAnim, 0.0, Humanoid)\
		setAnimationSpeed(animSpeed)\
	end\
end\
\
-- Preload animations\
function playAnimation(animName, transitionTime, humanoid) \
		\
	local roll = math.random(1, animTable[animName].totalWeight) \
	local origRoll = roll\
	local idx = 1\
	while (roll > animTable[animName][idx].weight) do\
		roll = roll - animTable[animName][idx].weight\
		idx = idx + 1\
	end\
--		print(animName .. \" \" .. idx .. \" [\" .. origRoll .. \"]\")\
	local anim = animTable[animName][idx].anim\
\
	-- switch animation		\
	if (anim ~= currentAnimInstance) then\
		\
		if (currentAnimTrack ~= nil) then\
			currentAnimTrack:Stop(transitionTime)\
			currentAnimTrack:Destroy()\
		end\
\
		currentAnimSpeed = 1.0\
	\
		-- load it to the humanoid; get AnimationTrack\
		currentAnimTrack = humanoid:LoadAnimation(anim)\
		currentAnimTrack.Priority = Enum.AnimationPriority.Core\
		 \
		-- play the animation\
		currentAnimTrack:Play(transitionTime)\
		currentAnim = animName\
		currentAnimInstance = anim\
\
		-- set up keyframe name triggers\
		if (currentAnimKeyframeHandler ~= nil) then\
			currentAnimKeyframeHandler:disconnect()\
		end\
		currentAnimKeyframeHandler = currentAnimTrack.KeyframeReached:connect(keyFrameReachedFunc)\
		\
	end\
\
end\
\
-------------------------------------------------------------------------------------------\
-------------------------------------------------------------------------------------------\
\
local toolAnimName = \"\"\
local toolAnimTrack = nil\
local toolAnimInstance = nil\
local currentToolAnimKeyframeHandler = nil\
\
function toolKeyFrameReachedFunc(frameName)\
	if (frameName == \"End\") then\
--		print(\"Keyframe : \".. frameName)	\
		playToolAnimation(toolAnimName, 0.0, Humanoid)\
	end\
end\
\
\
function playToolAnimation(animName, transitionTime, humanoid, priority)	 \
		\
		local roll = math.random(1, animTable[animName].totalWeight) \
		local origRoll = roll\
		local idx = 1\
		while (roll > animTable[animName][idx].weight) do\
			roll = roll - animTable[animName][idx].weight\
			idx = idx + 1\
		end\
--		print(animName .. \" * \" .. idx .. \" [\" .. origRoll .. \"]\")\
		local anim = animTable[animName][idx].anim\
\
		if (toolAnimInstance ~= anim) then\
			\
			if (toolAnimTrack ~= nil) then\
				toolAnimTrack:Stop()\
				toolAnimTrack:Destroy()\
				transitionTime = 0\
			end\
					\
			-- load it to the humanoid; get AnimationTrack\
			toolAnimTrack = humanoid:LoadAnimation(anim)\
			if priority then\
				toolAnimTrack.Priority = priority\
			end\
			 \
			-- play the animation\
			toolAnimTrack:Play(transitionTime)\
			toolAnimName = animName\
			toolAnimInstance = anim\
\
			currentToolAnimKeyframeHandler = toolAnimTrack.KeyframeReached:connect(toolKeyFrameReachedFunc)\
		end\
end\
\
function stopToolAnimations()\
	local oldAnim = toolAnimName\
\
	if (currentToolAnimKeyframeHandler ~= nil) then\
		currentToolAnimKeyframeHandler:disconnect()\
	end\
\
	toolAnimName = \"\"\
	toolAnimInstance = nil\
	if (toolAnimTrack ~= nil) then\
		toolAnimTrack:Stop()\
		toolAnimTrack:Destroy()\
		toolAnimTrack = nil\
	end\
\
\
	return oldAnim\
end\
\
-------------------------------------------------------------------------------------------\
-------------------------------------------------------------------------------------------\
\
\
function onRunning(speed)\
	speed /= getRigScale()\
	\
	if speed > 0.01 then\
		playAnimation(\"walk\", 0.1, Humanoid)\
		if currentAnimInstance and currentAnimInstance.AnimationId == \"http://www.roblox.com/asset/?id=180426354\" then\
			setAnimationSpeed(speed / 14.5)\
		end\
		pose = \"Running\"\
	else\
		if emoteNames[currentAnim] == nil then\
			playAnimation(\"idle\", 0.1, Humanoid)\
			pose = \"Standing\"\
		end\
	end\
end\
\
function onDied()\
	pose = \"Dead\"\
end\
\
function onJumping()\
	playAnimation(\"jump\", 0.1, Humanoid)\
	jumpAnimTime = jumpAnimDuration\
	pose = \"Jumping\"\
end\
\
function onClimbing(speed)\
	speed /= getRigScale()\
	\
	playAnimation(\"climb\", 0.1, Humanoid)\
	setAnimationSpeed(speed / 12.0)\
	pose = \"Climbing\"\
end\
\
function onGettingUp()\
	pose = \"GettingUp\"\
end\
\
function onFreeFall()\
	if (jumpAnimTime <= 0) then\
		playAnimation(\"fall\", fallTransitionTime, Humanoid)\
	end\
	pose = \"FreeFall\"\
end\
\
function onFallingDown()\
	pose = \"FallingDown\"\
end\
\
function onSeated()\
	pose = \"Seated\"\
end\
\
function onPlatformStanding()\
	pose = \"PlatformStanding\"\
end\
\
function onSwimming(speed)\
	if speed > 0 then\
		pose = \"Running\"\
	else\
		pose = \"Standing\"\
	end\
end\
\
function getTool()	\
	for _, kid in ipairs(Figure:GetChildren()) do\
		if kid.className == \"Tool\" then return kid end\
	end\
	return nil\
end\
\
function getToolAnim(tool)\
	for _, c in ipairs(tool:GetChildren()) do\
		if c.Name == \"toolanim\" and c.className == \"StringValue\" then\
			return c\
		end\
	end\
	return nil\
end\
\
function animateTool()\
	\
	if (toolAnim == \"None\") then\
		playToolAnimation(\"toolnone\", toolTransitionTime, Humanoid, Enum.AnimationPriority.Idle)\
		return\
	end\
\
	if (toolAnim == \"Slash\") then\
		playToolAnimation(\"toolslash\", 0, Humanoid, Enum.AnimationPriority.Action)\
		return\
	end\
\
	if (toolAnim == \"Lunge\") then\
		playToolAnimation(\"toollunge\", 0, Humanoid, Enum.AnimationPriority.Action)\
		return\
	end\
end\
\
function moveSit()\
	RightShoulder.MaxVelocity = 0.15\
	LeftShoulder.MaxVelocity = 0.15\
	RightShoulder:SetDesiredAngle(3.14 /2)\
	LeftShoulder:SetDesiredAngle(-3.14 /2)\
	RightHip:SetDesiredAngle(3.14 /2)\
	LeftHip:SetDesiredAngle(-3.14 /2)\
end\
\
local lastTick = 0\
\
function move(time)\
	local amplitude = 1\
	local frequency = 1\
  	local deltaTime = time - lastTick\
  	lastTick = time\
\
	local climbFudge = 0\
	local setAngles = false\
\
  	if (jumpAnimTime > 0) then\
  		jumpAnimTime = jumpAnimTime - deltaTime\
  	end\
\
	if (pose == \"FreeFall\" and jumpAnimTime <= 0) then\
		playAnimation(\"fall\", fallTransitionTime, Humanoid)\
	elseif (pose == \"Seated\") then\
		playAnimation(\"sit\", 0.5, Humanoid)\
		return\
	elseif (pose == \"Running\") then\
		playAnimation(\"walk\", 0.1, Humanoid)\
	elseif (pose == \"Dead\" or pose == \"GettingUp\" or pose == \"FallingDown\" or pose == \"Seated\" or pose == \"PlatformStanding\") then\
--		print(\"Wha \" .. pose)\
		stopAllAnimations()\
		amplitude = 0.1\
		frequency = 1\
		setAngles = true\
	end\
\
	if (setAngles) then\
		local desiredAngle = amplitude * math.sin(time * frequency)\
\
		RightShoulder:SetDesiredAngle(desiredAngle + climbFudge)\
		LeftShoulder:SetDesiredAngle(desiredAngle - climbFudge)\
		RightHip:SetDesiredAngle(-desiredAngle)\
		LeftHip:SetDesiredAngle(-desiredAngle)\
	end\
\
	-- Tool Animation handling\
	local tool = getTool()\
	if tool and tool:FindFirstChild(\"Handle\") then\
	\
		local animStringValueObject = getToolAnim(tool)\
\
		if animStringValueObject then\
			toolAnim = animStringValueObject.Value\
			-- message recieved, delete StringValue\
			animStringValueObject.Parent = nil\
			toolAnimTime = time + .3\
		end\
\
		if time > toolAnimTime then\
			toolAnimTime = 0\
			toolAnim = \"None\"\
		end\
\
		animateTool()		\
	else\
		stopToolAnimations()\
		toolAnim = \"None\"\
		toolAnimInstance = nil\
		toolAnimTime = 0\
	end\
end\
\
-- connect events\
Humanoid.Died:connect(onDied)\
Humanoid.Running:connect(onRunning)\
Humanoid.Jumping:connect(onJumping)\
Humanoid.Climbing:connect(onClimbing)\
Humanoid.GettingUp:connect(onGettingUp)\
Humanoid.FreeFalling:connect(onFreeFall)\
Humanoid.FallingDown:connect(onFallingDown)\
Humanoid.Seated:connect(onSeated)\
Humanoid.PlatformStanding:connect(onPlatformStanding)\
Humanoid.Swimming:connect(onSwimming)\
\
---- setup emote chat hook\
game:GetService(\"Players\").LocalPlayer.Chatted:connect(function(msg)\
	local emote = \"\"\
	if msg == \"/e dance\" then\
		emote = dances[math.random(1, #dances)]\
	elseif (string.sub(msg, 1, 3) == \"/e \") then\
		emote = string.sub(msg, 4)\
	elseif (string.sub(msg, 1, 7) == \"/emote \") then\
		emote = string.sub(msg, 8)\
	end\
	\
	if (pose == \"Standing\" and emoteNames[emote] ~= nil) then\
		playAnimation(emote, 0.1, Humanoid)\
	end\
\
end)\
\
-- emote bindable hook\
script:WaitForChild(\"PlayEmote\").OnInvoke = function(emote)\
	-- Only play emotes when idling\
	if pose ~= \"Standing\" then\
		return\
	end\
	if emoteNames[emote] ~= nil then\
		-- Default emotes\
		playAnimation(emote, EMOTE_TRANSITION_TIME, Humanoid)\
\
		return true, currentAnimTrack\
	end\
\
	-- Return false to indicate that the emote could not be played\
	return false\
end\
-- main program\
\
-- initialize to idle\
playAnimation(\"idle\", 0.1, Humanoid)\
pose = \"Standing\"\
\
while Figure.Parent ~= nil do\
	local _, time = wait(0.1)\
	move(time)\
end\
\
\
" end)
I[100] = Instance.new("StringValue")
I[100].Name = "climb"
I[101] = Instance.new("Animation")
I[101].Name = "ClimbAnim"
set(I[101], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=180436334"))
set(I[101], "AnimationId", "http://www.roblox.com/asset/?id=180436334")
I[102] = Instance.new("StringValue")
I[102].Name = "fall"
I[103] = Instance.new("Animation")
I[103].Name = "FallAnim"
set(I[103], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=180436148"))
set(I[103], "AnimationId", "http://www.roblox.com/asset/?id=180436148")
I[104] = Instance.new("StringValue")
I[104].Name = "toolnone"
I[105] = Instance.new("Animation")
I[105].Name = "ToolNoneAnim"
set(I[105], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=182393478"))
set(I[105], "AnimationId", "http://www.roblox.com/asset/?id=182393478")
I[106] = Instance.new("NumberValue")
I[106].Name = "ScaleDampeningPercent"
set(I[106], "Value", 1)
I[107] = Instance.new("StringValue")
I[107].Name = "sit"
I[108] = Instance.new("Animation")
I[108].Name = "SitAnim"
set(I[108], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=178130996"))
set(I[108], "AnimationId", "http://www.roblox.com/asset/?id=178130996")
I[109] = Instance.new("StringValue")
I[109].Name = "run"
I[110] = Instance.new("Animation")
I[110].Name = "RunAnim"
set(I[110], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=180426354"))
set(I[110], "AnimationId", "http://www.roblox.com/asset/?id=180426354")
I[111] = Instance.new("StringValue")
I[111].Name = "walk"
I[112] = Instance.new("Animation")
I[112].Name = "WalkAnim"
set(I[112], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=180426354"))
set(I[112], "AnimationId", "http://www.roblox.com/asset/?id=180426354")
I[113] = Instance.new("StringValue")
I[113].Name = "idle"
I[114] = Instance.new("Animation")
I[114].Name = "Animation1"
set(I[114], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=180435571"))
set(I[114], "AnimationId", "http://www.roblox.com/asset/?id=180435571")
I[115] = Instance.new("NumberValue")
I[115].Name = "Weight"
set(I[115], "Value", 9)
I[116] = Instance.new("Animation")
I[116].Name = "Animation2"
set(I[116], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=180435792"))
set(I[116], "AnimationId", "http://www.roblox.com/asset/?id=180435792")
I[117] = Instance.new("NumberValue")
I[117].Name = "Weight"
set(I[117], "Value", 1)
I[118] = Instance.new("BindableFunction")
I[118].Name = "PlayEmote"
I[119] = Instance.new("StringValue")
I[119].Name = "jump"
I[120] = Instance.new("Animation")
I[120].Name = "JumpAnim"
set(I[120], "AnimationContent", Content.fromUri("http://www.roblox.com/asset/?id=125750702"))
set(I[120], "AnimationId", "http://www.roblox.com/asset/?id=125750702")
I[121] = Instance.new("Accessory")
I[121].Name = "Accessory (Beanie)"
set(I[121], "AttachmentForward", Vector3.new(-3.0547388e-05, -0.00022800235, 1.0000001))
set(I[121], "AttachmentPoint", CFrame.new(0.0066986084, 0.14112234, 0.020599365, -1.0000039, -7.871407e-09, 3.0547388e-05, -7.874773e-09, 1, 0.00022800235, -3.0428413e-05, 0.00022800226, -1.0000001))
set(I[121], "AttachmentPos", Vector3.new(0.0066986084, 0.14112234, 0.020599365))
set(I[121], "AttachmentRight", Vector3.new(-1.0000039, -7.874773e-09, -3.0428413e-05))
set(I[121], "AttachmentUp", Vector3.new(-7.871407e-09, 1, 0.00022800226))
I[122] = Instance.new("Configuration")
I[122].Name = "ThumbnailConfiguration"
I[123] = Instance.new("ObjectValue")
I[123].Name = "ThumbnailCameraTarget"
I[124] = Instance.new("CFrameValue")
I[124].Name = "ThumbnailCameraValue"
set(I[124], "Value", CFrame.new(-0.7398071, 0.04957962, 1.1702728, 0.8402929, 0.018307108, -0.54182357, -0.00019158574, 0.99943966, 0.03347187, 0.5421327, -0.028022375, 0.8398255))
I[125] = Instance.new("Part")
I[125].Name = "Handle"
set(I[125], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[125], "CFrame", CFrame.new(-84.08429, 5.5053387, -22.151009, -1, -7.874742e-09, -3.0428293e-05, -1.48124615e-08, 1, 0.00022800226, 3.0428291e-05, 0.00022800226, -1))
set(I[125], "CanCollide", false)
set(I[125], "Size", Vector3.new(1, 1, 1))
set(I[125], "TopSurface", Enum.SurfaceType.Smooth)
I[126] = Instance.new("Weld")
I[126].Name = "AccessoryWeld"
set(I[126], "C0", CFrame.new(0.0066986084, 0.14112234, 0.020599365, -1, -1.48124615e-08, 3.0428291e-05, -7.874742e-09, 1, 0.00022800226, -3.0428293e-05, 0.00022800226, -1))
set(I[126], "C1", CFrame.new(0, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[127] = Instance.new("Vector3Value")
I[127].Name = "OriginalSize"
set(I[127], "Value", Vector3.new(1, 1, 1))
I[128] = Instance.new("StringValue")
I[128].Name = "AvatarPartScaleType"
set(I[128], "Value", "Classic")
I[129] = Instance.new("Attachment")
I[129].Name = "HatAttachment"
set(I[129], "Axis", Vector3.new(-1, -7.874742e-09, -3.0428293e-05))
set(I[129], "CFrame", CFrame.new(0.0066986084, 0.14112234, 0.020599365, -1, -1.48124615e-08, 3.0428291e-05, -7.874742e-09, 1, 0.00022800226, -3.0428293e-05, 0.00022800226, -1))
set(I[129], "Orientation", Vector3.new(-0.013063567, 179.99825, -4.5118946e-07))
set(I[129], "Position", Vector3.new(0.0066986084, 0.14112234, 0.020599365))
set(I[129], "SecondaryAxis", Vector3.new(-1.48124615e-08, 1, 0.00022800226))
set(I[129], "WorldCFrame", CFrame.new(-84.09099, 5.646466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[129], "WorldPosition", Vector3.new(-84.09099, 5.646466, -22.171576))
I[130] = Instance.new("SpecialMesh")
I[130].Name = "SpecialMesh"
set(I[130], "MeshType", Enum.MeshType.FileMesh)
set(I[130], "MeshContent", Content.fromUri("rbxassetid://72799282853222"))
set(I[130], "MeshId", "rbxassetid://72799282853222")
set(I[130], "TextureContent", Content.fromUri("rbxassetid://130290691845901"))
set(I[130], "TextureId", "rbxassetid://130290691845901")
I[131] = Instance.new("Accessory")
I[131].Name = "Accessory (harnessreuploadAccessory)"
set(I[131], "AccessoryType", Enum.AccessoryType.Front)
set(I[131], "AttachmentForward", Vector3.new(0, 0, 1))
set(I[131], "AttachmentPoint", CFrame.new(0.0014809966, -0.35170975, 0.49896714, -1, 0, 0, 0, 1, 0, 0, 0, -1))
set(I[131], "AttachmentPos", Vector3.new(0.0014809966, -0.35170975, 0.49896714))
set(I[131], "AttachmentRight", Vector3.new(-1, 0, 0))
I[132] = Instance.new("Part")
I[132].Name = "Handle"
set(I[132], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[132], "CFrame", CFrame.new(-84.08951, 3.898176, -22.17261, -1, 0, 8.742278e-08, 0, 1, 0, -8.742278e-08, 0, -1))
set(I[132], "CanCollide", false)
set(I[132], "CanQuery", false)
set(I[132], "Size", Vector3.new(1, 1, 1))
set(I[132], "TopSurface", Enum.SurfaceType.Smooth)
I[132]:SetAttribute("RBXRefinementScale", Vector3.new(1, 1, 1))
I[133] = Instance.new("Attachment")
I[133].Name = "BodyFrontAttachment"
set(I[133], "Axis", Vector3.new(-1, 0, 8.742278e-08))
set(I[133], "CFrame", CFrame.new(0.0014809965, -0.35170975, 0.49896714, -1, 0, -8.742278e-08, 0, 1, 0, 8.742278e-08, 0, -1))
set(I[133], "Orientation", Vector3.new(0, -179.99998, 0))
set(I[133], "Position", Vector3.new(0.0014809965, -0.35170975, 0.49896714))
set(I[133], "WorldCFrame", CFrame.new(-84.09099, 3.546466, -22.671576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[133], "WorldPosition", Vector3.new(-84.09099, 3.546466, -22.671576))
I[134] = Instance.new("Vector3Value")
I[134].Name = "OriginalPosition"
set(I[134], "Value", Vector3.new(0.0014809966, -0.35170975, 0.49896714))
I[135] = Instance.new("Weld")
I[135].Name = "AccessoryWeld"
set(I[135], "C0", CFrame.new(0.0014809965, -0.35170975, 0.49896714, -1, 0, -8.742278e-08, 0, 1, 0, 8.742278e-08, 0, -1))
set(I[135], "C1", CFrame.new(0, 0, -0.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[136] = Instance.new("StringValue")
I[136].Name = "AvatarPartScaleType"
set(I[136], "Value", "Classic")
I[137] = Instance.new("Vector3Value")
I[137].Name = "OriginalSize"
set(I[137], "Value", Vector3.new(1, 1, 1))
I[138] = Instance.new("SpecialMesh")
I[138].Name = "SpecialMesh"
set(I[138], "MeshType", Enum.MeshType.FileMesh)
set(I[138], "MeshContent", Content.fromUri("rbxassetid://137884267747685"))
set(I[138], "MeshId", "rbxassetid://137884267747685")
set(I[138], "TextureContent", Content.fromUri("rbxassetid://84885344849597"))
set(I[138], "TextureId", "rbxassetid://84885344849597")
I[139] = Instance.new("Humanoid")
I[139].Name = "Humanoid"
set(I[139], "DisplayDistanceType", Enum.HumanoidDisplayDistanceType.None)
set(I[139], "HealthDisplayDistance", 0)
set(I[139], "HealthDisplayType", Enum.HumanoidHealthDisplayType.AlwaysOff)
set(I[139], "NameDisplayDistance", 0)
I[140] = Instance.new("Animator")
I[140].Name = "Animator"
I[141] = Instance.new("HumanoidDescription")
I[141].Name = "HumanoidDescription"
set(I[141], "BodyTypeScale", 0)
set(I[141], "HeadColor", Color3.new(0.6392157, 0.63529414, 0.64705884))
set(I[141], "LeftArmColor", Color3.new(0.6392157, 0.63529414, 0.64705884))
set(I[141], "LeftLegColor", Color3.new(0.6392157, 0.63529414, 0.64705884))
set(I[141], "ProportionScale", 0)
set(I[141], "RightArmColor", Color3.new(0.6392157, 0.63529414, 0.64705884))
set(I[141], "RightLegColor", Color3.new(0.6392157, 0.63529414, 0.64705884))
set(I[141], "TorsoColor", Color3.new(0.3882353, 0.37254903, 0.38431373))
I[142] = Instance.new("BodyPartDescription")
I[142].Name = "BodyPartDescription"
set(I[142], "BodyPart", Enum.BodyPart.Torso)
set(I[142], "Color", Color3.new(0.3882353, 0.37254903, 0.38431373))
I[143] = Instance.new("BodyPartDescription")
I[143].Name = "BodyPartDescription"
set(I[143], "Color", Color3.new(0.6392157, 0.63529414, 0.64705884))
I[144] = Instance.new("BodyPartDescription")
I[144].Name = "BodyPartDescription"
set(I[144], "BodyPart", Enum.BodyPart.LeftArm)
set(I[144], "Color", Color3.new(0.6392157, 0.63529414, 0.64705884))
I[145] = Instance.new("BodyPartDescription")
I[145].Name = "BodyPartDescription"
set(I[145], "BodyPart", Enum.BodyPart.RightLeg)
set(I[145], "Color", Color3.new(0.6392157, 0.63529414, 0.64705884))
I[146] = Instance.new("BodyPartDescription")
I[146].Name = "BodyPartDescription"
set(I[146], "BodyPart", Enum.BodyPart.LeftLeg)
set(I[146], "Color", Color3.new(0.6392157, 0.63529414, 0.64705884))
I[147] = Instance.new("BodyPartDescription")
I[147].Name = "BodyPartDescription"
set(I[147], "BodyPart", Enum.BodyPart.RightArm)
set(I[147], "Color", Color3.new(0.6392157, 0.63529414, 0.64705884))
I[148] = Instance.new("Part")
I[148].Name = "Head"
set(I[148], "CFrame", CFrame.new(-84.09099, 5.046466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[148], "EnableFluidForces", false)
set(I[148], "Size", Vector3.new(2, 1, 1))
set(I[148], "TopSurface", Enum.SurfaceType.Smooth)
I[149] = Instance.new("Attachment")
I[149].Name = "HairAttachment"
set(I[149], "CFrame", CFrame.new(0, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[149], "Position", Vector3.new(0, 0.6, 0))
set(I[149], "WorldCFrame", CFrame.new(-84.09099, 5.646466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[149], "WorldPosition", Vector3.new(-84.09099, 5.646466, -22.171576))
I[150] = Instance.new("Attachment")
I[150].Name = "HatAttachment"
set(I[150], "CFrame", CFrame.new(0, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[150], "Position", Vector3.new(0, 0.6, 0))
set(I[150], "WorldCFrame", CFrame.new(-84.09099, 5.646466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[150], "WorldPosition", Vector3.new(-84.09099, 5.646466, -22.171576))
I[151] = Instance.new("Attachment")
I[151].Name = "FaceFrontAttachment"
set(I[151], "CFrame", CFrame.new(0, 0, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[151], "Position", Vector3.new(0, 0, -0.6))
set(I[151], "WorldCFrame", CFrame.new(-84.09099, 5.046466, -22.771576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[151], "WorldPosition", Vector3.new(-84.09099, 5.046466, -22.771576))
I[152] = Instance.new("Decal")
I[152].Name = "face"
set(I[152], "ColorMap", "rbxasset://textures/face.png")
set(I[152], "ColorMapContent", Content.fromUri("rbxasset://textures/face.png"))
set(I[152], "Texture", "rbxasset://textures/face.png")
set(I[152], "TextureContent", Content.fromUri("rbxasset://textures/face.png"))
I[153] = Instance.new("SpecialMesh")
I[153].Name = "Mesh"
set(I[153], "Scale", Vector3.new(1.25, 1.25, 1.25))
I[154] = Instance.new("Attachment")
I[154].Name = "FaceCenterAttachment"
set(I[154], "WorldCFrame", CFrame.new(-84.09099, 5.046466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[154], "WorldPosition", Vector3.new(-84.09099, 5.046466, -22.171576))
I[155] = Instance.new("Accessory")
I[155].Name = "Meshes/PASGTFinalFitNoClipAccessory"
set(I[155], "AccessoryType", Enum.AccessoryType.Hat)
set(I[155], "AttachmentForward", Vector3.new(-1.509958e-07, 0, 1))
set(I[155], "AttachmentPoint", CFrame.new(-4.7998907e-05, 0.31269455, -0.00457998, -1, 3.2922834e-25, 1.509958e-07, -3.2922834e-25, 1, 0, -1.509958e-07, 4.9712097e-32, -1))
set(I[155], "AttachmentPos", Vector3.new(-4.7998907e-05, 0.31269455, -0.00457998))
set(I[155], "AttachmentRight", Vector3.new(-1, -3.2922834e-25, -1.509958e-07))
set(I[155], "AttachmentUp", Vector3.new(3.2922834e-25, 1, 4.9712097e-32))
I[156] = Instance.new("Part")
I[156].Name = "Handle"
set(I[156], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[156], "CFrame", CFrame.new(-84.091034, 5.333771, -22.176155, -1, -3.2922831e-25, -3.8941437e-07, -3.2922831e-25, 1, -1.2820623e-31, 3.8941437e-07, 0, -1))
set(I[156], "CanCollide", false)
set(I[156], "CanQuery", false)
set(I[156], "Size", Vector3.new(1.649, 1.772, 1.767))
set(I[156], "TopSurface", Enum.SurfaceType.Smooth)
I[156]:SetAttribute("RBXRefinementScale", Vector3.new(1, 1, 1))
I[157] = Instance.new("Vector3Value")
I[157].Name = "OriginalSize"
set(I[157], "Value", Vector3.new(1.649, 1.772, 1.767))
I[158] = Instance.new("SpecialMesh")
I[158].Name = "SpecialMesh"
set(I[158], "MeshType", Enum.MeshType.FileMesh)
set(I[158], "MeshContent", Content.fromUri("rbxassetid://12739137283"))
set(I[158], "MeshId", "rbxassetid://12739137283")
set(I[158], "TextureContent", Content.fromUri("http://www.roblox.com/asset/?id=12738393699"))
set(I[158], "TextureId", "http://www.roblox.com/asset/?id=12738393699")
I[159] = Instance.new("Attachment")
I[159].Name = "HatAttachment"
set(I[159], "Axis", Vector3.new(-1, -3.2922831e-25, -3.8941437e-07))
set(I[159], "CFrame", CFrame.new(-4.7998907e-05, 0.31269455, -0.00457998, -1, -3.2922831e-25, 3.8941437e-07, -3.2922831e-25, 1, 0, -3.8941437e-07, -1.2820623e-31, -1))
set(I[159], "Orientation", Vector3.new(0, 179.99998, -1.8863393e-23))
set(I[159], "Position", Vector3.new(-4.7998907e-05, 0.31269455, -0.00457998))
set(I[159], "SecondaryAxis", Vector3.new(-3.2922831e-25, 1, -1.2820623e-31))
set(I[159], "WorldAxis", Vector3.new(1, 4.992535e-38, 0))
set(I[159], "WorldCFrame", CFrame.new(-84.09099, 5.646466, -22.171576, 1, 4.992535e-38, 0, 4.992535e-38, 1, 0, 0, 0, 1))
set(I[159], "WorldOrientation", Vector3.new(0, 0, 2.8605118e-36))
set(I[159], "WorldPosition", Vector3.new(-84.09099, 5.646466, -22.171576))
set(I[159], "WorldSecondaryAxis", Vector3.new(4.992535e-38, 1, 0))
I[160] = Instance.new("Vector3Value")
I[160].Name = "OriginalPosition"
set(I[160], "Value", Vector3.new(-4.7998907e-05, 0.31269455, -0.00457998))
I[161] = Instance.new("Weld")
I[161].Name = "AccessoryWeld"
set(I[161], "C0", CFrame.new(-4.7998907e-05, 0.31269455, -0.00457998, -1, -3.2922831e-25, 3.8941437e-07, -3.2922831e-25, 1, 0, -3.8941437e-07, -1.2820623e-31, -1))
set(I[161], "C1", CFrame.new(0, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[162] = Instance.new("StringValue")
I[162].Name = "AvatarPartScaleType"
set(I[162], "Value", "Classic")
I[163] = Instance.new("Accessory")
I[163].Name = "Meshes/M1Scrim1Accessory"
set(I[163], "AttachmentPoint", CFrame.new(-0.0258408, -0.076345444, 0.017458215, 1, -3.2922834e-25, 0, -3.2922834e-25, 1, 0, 0, 0, 1))
set(I[163], "AttachmentPos", Vector3.new(-0.0258408, -0.076345444, 0.017458215))
set(I[163], "AttachmentRight", Vector3.new(1, -3.2922834e-25, 0))
set(I[163], "AttachmentUp", Vector3.new(-3.2922834e-25, 1, 0))
I[164] = Instance.new("Part")
I[164].Name = "Handle"
set(I[164], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[164], "CFrame", CFrame.new(-84.061325, 5.734106, -22.191616, 1, -3.2922834e-25, 0, 3.2922834e-25, 1, 0, 0, 0, 1))
set(I[164], "CanCollide", false)
set(I[164], "Locked", true)
set(I[164], "Size", Vector3.new(2.0594053, 1.2879893, 2.0926955))
set(I[164], "TopSurface", Enum.SurfaceType.Smooth)
I[165] = Instance.new("SpecialMesh")
I[165].Name = "SpecialMesh"
set(I[165], "MeshType", Enum.MeshType.FileMesh)
set(I[165], "MeshContent", Content.fromUri("rbxassetid://9675245803"))
set(I[165], "MeshId", "rbxassetid://9675245803")
set(I[165], "TextureContent", Content.fromUri("http://www.roblox.com/asset/?id=9674236268"))
set(I[165], "TextureId", "http://www.roblox.com/asset/?id=9674236268")
set(I[165], "Scale", Vector3.new(1.1479405, 1.1479405, 1.1479405))
I[166] = Instance.new("Attachment")
I[166].Name = "HatAttachment"
set(I[166], "Axis", Vector3.new(1, -3.2922834e-25, 0))
set(I[166], "CFrame", CFrame.new(-0.029663702, -0.087640025, 0.020040993, 1, 3.2922834e-25, 0, -3.2922834e-25, 1, 0, 0, 0, 1))
set(I[166], "Orientation", Vector3.new(0, 0, -1.8863393e-23))
set(I[166], "Position", Vector3.new(-0.029663702, -0.087640025, 0.020040993))
set(I[166], "SecondaryAxis", Vector3.new(3.2922834e-25, 1, 0))
set(I[166], "WorldCFrame", CFrame.new(-84.09099, 5.6464663, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[166], "WorldPosition", Vector3.new(-84.09099, 5.6464663, -22.171576))
I[167] = Instance.new("StringValue")
I[167].Name = "AvatarPartScaleType"
set(I[167], "Value", "Classic")
I[168] = Instance.new("Weld")
I[168].Name = "AccessoryWeld"
set(I[168], "C0", CFrame.new(-0.029663702, -0.087640025, 0.020040993, 1, 3.2922834e-25, 0, -3.2922834e-25, 1, 0, 0, 0, 1))
set(I[168], "C1", CFrame.new(0, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[169] = Instance.new("Configuration")
I[169].Name = "ThumbnailConfiguration"
I[170] = Instance.new("CFrameValue")
I[170].Name = "ThumbnailCameraValue"
set(I[170], "Value", CFrame.new(-1.1378717, 1.920568, -2.688694, -0.9220865, 0.20979987, -0.3251779, 1.4901163e-08, 0.8402878, 0.5421408, 0.38698408, 0.49990067, -0.7748179))
I[171] = Instance.new("ObjectValue")
I[171].Name = "ThumbnailCameraTarget"
I[172] = Instance.new("Part")
I[172].Name = "Right Leg"
set(I[172], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[172], "CFrame", CFrame.new(-83.59099, 1.5464661, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[172], "CanCollide", false)
set(I[172], "EnableFluidForces", false)
set(I[172], "Size", Vector3.new(1, 2, 1))
I[173] = Instance.new("Attachment")
I[173].Name = "RightFootAttachment"
set(I[173], "CFrame", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[173], "Position", Vector3.new(0, -1, 0))
set(I[173], "WorldCFrame", CFrame.new(-83.59099, 0.5464661, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[173], "WorldPosition", Vector3.new(-83.59099, 0.5464661, -22.171576))
I[174] = Instance.new("Accessory")
I[174].Name = "Accessory (jayjaybeltAccessory)"
set(I[174], "AccessoryType", Enum.AccessoryType.Waist)
set(I[174], "AttachmentForward", Vector3.new(0, 0, 1))
set(I[174], "AttachmentPoint", CFrame.new(0.110087514, -0.30315328, 0.19949211, -1, 0, 0, 0, 1, 0, 0, 0, -1))
set(I[174], "AttachmentPos", Vector3.new(0.110087514, -0.30315328, 0.19949211))
set(I[174], "AttachmentRight", Vector3.new(-1, 0, 0))
I[175] = Instance.new("Part")
I[175].Name = "Handle"
set(I[175], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[175], "CFrame", CFrame.new(-83.9809, 2.8496194, -21.972084, -1, 0, 8.742278e-08, 0, 1, 0, -8.742278e-08, 0, -1))
set(I[175], "CanCollide", false)
set(I[175], "CanQuery", false)
set(I[175], "Size", Vector3.new(1, 1, 1))
set(I[175], "TopSurface", Enum.SurfaceType.Smooth)
I[175]:SetAttribute("RBXRefinementScale", Vector3.new(1, 1, 1))
I[176] = Instance.new("SpecialMesh")
I[176].Name = "SpecialMesh"
set(I[176], "MeshType", Enum.MeshType.FileMesh)
set(I[176], "MeshContent", Content.fromUri("rbxassetid://94338024599805"))
set(I[176], "MeshId", "rbxassetid://94338024599805")
set(I[176], "TextureContent", Content.fromUri("rbxassetid://134544800759055"))
set(I[176], "TextureId", "rbxassetid://134544800759055")
I[177] = Instance.new("Vector3Value")
I[177].Name = "OriginalSize"
set(I[177], "Value", Vector3.new(1, 1, 1))
I[178] = Instance.new("Attachment")
I[178].Name = "WaistCenterAttachment"
set(I[178], "Axis", Vector3.new(-1, 0, 8.742278e-08))
set(I[178], "CFrame", CFrame.new(0.110087514, -0.30315328, 0.19949211, -1, 0, -8.742278e-08, 0, 1, 0, 8.742278e-08, 0, -1))
set(I[178], "Orientation", Vector3.new(0, -179.99998, 0))
set(I[178], "Position", Vector3.new(0.110087514, -0.30315328, 0.19949211))
set(I[178], "WorldCFrame", CFrame.new(-84.09099, 2.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[178], "WorldPosition", Vector3.new(-84.09099, 2.546466, -22.171576))
I[179] = Instance.new("Vector3Value")
I[179].Name = "OriginalPosition"
set(I[179], "Value", Vector3.new(0.110087514, -0.30315328, 0.19949211))
I[180] = Instance.new("StringValue")
I[180].Name = "AvatarPartScaleType"
set(I[180], "Value", "Classic")
I[181] = Instance.new("Weld")
I[181].Name = "AccessoryWeld"
set(I[181], "C0", CFrame.new(0.110087514, -0.30315328, 0.19949211, -1, 0, -8.742278e-08, 0, 1, 0, 8.742278e-08, 0, -1))
set(I[181], "C1", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[182] = Instance.new("Accessory")
I[182].Name = "M/75"
I[183] = Instance.new("MeshPart")
I[183].Name = "Handle"
set(I[183], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[183], "CFrame", CFrame.new(-82.91384, 2.8041997, -22.258606, -0.1971367, 0.0915662, -0.9760906, 0.42125678, 0.90694153, 1.5266165e-08, 0.8852571, -0.4111848, -0.21736434))
set(I[183], "CanCollide", false)
set(I[183], "CanQuery", false)
set(I[183], "CanTouch", false)
set(I[183], "PivotOffset", CFrame.new(0, 7.450581e-09, 1.10428005e-08, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[183], "Size", Vector3.new(0.3095574, 0.55903053, 0.10662849))
I[184] = Instance.new("Weld")
I[184].Name = "Stock"
set(I[184], "C0", CFrame.new(1.3056641, 0.18279266, -3.0517578e-05, 1, -1.7881388e-07, 4.4703473e-08, 1.7881388e-07, 1, -2.2351726e-08, -4.470347e-08, 2.2351735e-08, 1))
I[185] = Instance.new("Weld")
I[185].Name = "Selector"
set(I[185], "C0", CFrame.new(0.4781952, 0.20457458, 0.012145996, 1, -2.0861619e-07, 5.960463e-08, 2.0861619e-07, 1, -2.2351726e-08, -5.9604623e-08, 2.2351738e-08, 1))
I[186] = Instance.new("Weld")
I[186].Name = "Charging Tube"
set(I[186], "C0", CFrame.new(-0.85539246, 0.39963531, -0.00012207031, 1, -6.2584854e-07, 1.4901161e-07, 6.2584854e-07, 1, -8.195626e-08, -1.4901156e-07, 8.195635e-08, 1))
I[187] = Instance.new("Weld")
I[187].Name = "Charging Handle"
set(I[187], "C0", CFrame.new(-0.9795227, 0.4122467, 0.02178955, 1, -6.8545324e-07, 1.7881395e-07, 6.8545324e-07, 1, -8.9406825e-08, -1.7881389e-07, 8.9406946e-08, 1))
I[188] = Instance.new("Weld")
I[188].Name = "Pistol Grip"
set(I[188], "C0", CFrame.new(0.6064606, -0.022491455, -3.0517578e-05, 1, -2.980231e-07, 7.4505785e-08, 2.980231e-07, 1, -2.9802294e-08, -7.450578e-08, 2.9802315e-08, 1))
I[189] = Instance.new("Attachment")
I[189].Name = "WaistFrontAttachment"
set(I[189], "Axis", Vector3.new(-0.1971367, 0.0915662, -0.9760906))
set(I[189], "CFrame", CFrame.new(-0.24209595, -0.17173004, 1.2387695, -0.1971367, 0.42125678, 0.8852571, 0.0915662, 0.90694153, -0.4111848, -0.9760906, 1.5266165e-08, -0.21736434))
set(I[189], "Orientation", Vector3.new(24.279284, 103.79537, 5.765133))
set(I[189], "Position", Vector3.new(-0.24209595, -0.17173004, 1.2387695))
set(I[189], "SecondaryAxis", Vector3.new(0.42125678, 0.90694153, 1.5266165e-08))
set(I[189], "WorldAxis", Vector3.new(1.0000001, 8.881784e-16, 0))
set(I[189], "WorldCFrame", CFrame.new(-84.09099, 2.546466, -22.671576, 1.0000001, 8.881784e-16, 0, 8.881784e-16, 1.0000002, -3.3183198e-09, 0, -3.3183198e-09, 1.0000004))
set(I[189], "WorldOrientation", Vector3.new(-1.9012573e-07, -1.688655e-22, 5.0888862e-14))
set(I[189], "WorldPosition", Vector3.new(-84.09099, 2.546466, -22.671576))
set(I[189], "WorldSecondaryAxis", Vector3.new(8.881784e-16, 1.0000002, -3.3183198e-09))
I[190] = Instance.new("SurfaceAppearance")
I[190].Name = "SurfaceAppearance"
set(I[190], "ColorMap", "rbxassetid://130629730646280")
set(I[190], "ColorMapContent", Content.fromUri("rbxassetid://130629730646280"))
set(I[190], "EmissiveStrength", 0)
set(I[190], "MetalnessMap", "rbxassetid://93096942691490")
set(I[190], "MetalnessMapContent", Content.fromUri("rbxassetid://93096942691490"))
set(I[190], "NormalMap", "rbxassetid://132611990823308")
set(I[190], "NormalMapContent", Content.fromUri("rbxassetid://132611990823308"))
set(I[190], "RoughnessMap", "rbxassetid://138758693503979")
set(I[190], "RoughnessMapContent", Content.fromUri("rbxassetid://138758693503979"))
I[191] = Instance.new("Weld")
I[191].Name = "Magazine Cartridges"
set(I[191], "C0", CFrame.new(0.008605957, 0.22673035, 0.0010681152, 1, -4.76837e-07, 7.45058e-08, 4.76837e-07, 1, -3.7252853e-08, -7.450578e-08, 3.725289e-08, 1))
I[192] = Instance.new("Weld")
I[192].Name = "Lower Receiver"
set(I[192], "C0", CFrame.new(0.5249176, 0.107803345, -0.0013427734, 1, -5.0663937e-07, 7.450581e-08, 5.0663937e-07, 1, -3.725285e-08, -7.450579e-08, 3.725289e-08, 1))
I[193] = Instance.new("Weld")
I[193].Name = "Barrel"
set(I[193], "C0", CFrame.new(-0.99746704, 0.30459595, -9.1552734e-05, 1, -7.748601e-07, 2.384186e-07, 7.748602e-07, 1, -1.19209076e-07, -2.3841852e-07, 1.1920926e-07, 1))
I[194] = Instance.new("Weld")
I[194].Name = "Trigger"
set(I[194], "C0", CFrame.new(0.39562988, 0.072402954, -3.0517578e-05, 1, -1.4901156e-07, 2.9802315e-08, 1.4901156e-07, 1, -1.4901153e-08, -2.9802312e-08, 1.4901158e-08, 1))
I[195] = Instance.new("Weld")
I[195].Name = "Handguard"
set(I[195], "C0", CFrame.new(-0.8489075, 0.30567932, 0.00015258789, 1, -5.66244e-07, 7.450582e-08, 5.66244e-07, 1, -4.4703423e-08, -7.450579e-08, 4.4703466e-08, 1))
I[196] = Instance.new("Weld")
I[196].Name = "Gas Tube"
set(I[196], "C0", CFrame.new(-0.82125854, 0.40325928, 0.01449585, 1, -5.960462e-07, 1.1920929e-07, 5.960462e-07, 1, -6.7055126e-08, -1.1920925e-07, 6.70552e-08, 1))
I[197] = Instance.new("Weld")
I[197].Name = "Rear Sight"
set(I[197], "C0", CFrame.new(0.6479187, 0.48246002, 0.0008544922, 1, -2.384185e-07, 7.4505785e-08, 2.384185e-07, 1, -2.235172e-08, -7.450578e-08, 2.2351738e-08, 1))
I[198] = Instance.new("Weld")
I[198].Name = "Magazine Release"
set(I[198], "C0", CFrame.new(0.17877197, 0.09257507, -9.1552734e-05, 1, -4.1723237e-07, 7.450579e-08, 4.1723237e-07, 1, -3.7252864e-08, -7.450578e-08, 3.7252896e-08, 1))
I[199] = Instance.new("Weld")
I[199].Name = "AccessoryWeld"
set(I[199], "C0", CFrame.new(-0.24209595, -0.17173004, 1.2387695, -0.1971367, 0.42125678, 0.8852571, 0.0915662, 0.90694153, -0.4111848, -0.9760906, 1.5266165e-08, -0.21736434))
set(I[199], "C1", CFrame.new(0, -1, -0.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[200] = Instance.new("Weld")
I[200].Name = "Magazine Catch"
set(I[200], "C0", CFrame.new(0.15463257, 0.17245483, -0.0018920898, 1, -4.4703464e-07, 7.450579e-08, 4.4703467e-07, 1, -3.7252857e-08, -7.450578e-08, 3.725289e-08, 1))
I[201] = Instance.new("Weld")
I[201].Name = "Muzzle Device"
set(I[201], "C0", CFrame.new(-1.8373718, 0.30519867, 3.0517578e-05, 1, -3.5762775e-07, 7.450579e-08, 3.5762775e-07, 1, -3.7252864e-08, -7.450578e-08, 3.7252892e-08, 1))
I[202] = Instance.new("Weld")
I[202].Name = "Upper Receiver"
set(I[202], "C0", CFrame.new(0.25816345, 0.2779541, -3.0517578e-05, 1, -8.940694e-08, 1.4901158e-08, 8.940694e-08, 1, -7.450577e-09, -1.4901156e-08, 7.4505797e-09, 1))
I[203] = Instance.new("Weld")
I[203].Name = "Bolt"
set(I[203], "C0", CFrame.new(-0.27555847, 0.35144043, -0.00033569336, 1, -7.450577e-07, 2.0861626e-07, 7.450578e-07, 1, -1.04307944e-07, -2.0861619e-07, 1.043081e-07, 1))
I[204] = Instance.new("Model")
I[204].Name = "G3A3"
set(I[204], "WorldPivot", CFrame.new(382.15265, 5.6089573, -194.26886, 0.976505, -0.20995757, -0.048538826, 0.007636995, 0.2588191, -0.9658959, 0.21535987, 0.9428313, 0.2543415))
I[205] = Instance.new("MeshPart")
I[205].Name = "Magazine Cartridges"
set(I[205], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[205], "CFrame", CFrame.new(-82.89582, 3.013456, -22.344448, -0.19713658, 0.09156626, -0.9760906, 0.42125723, 0.90694135, 1.2866076e-08, 0.88525695, -0.4111852, -0.21736427))
set(I[205], "CanCollide", false)
set(I[205], "CanQuery", false)
set(I[205], "CanTouch", false)
set(I[205], "PivotOffset", CFrame.new(0.60148996, -0.2908805, -0.0011034999, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[205], "Size", Vector3.new(0.25758573, 0.088581786, 0.08287704))
I[206] = Instance.new("SurfaceAppearance")
I[206].Name = "SurfaceAppearance"
set(I[206], "ColorMap", "rbxassetid://130071444913992")
set(I[206], "ColorMapContent", Content.fromUri("rbxassetid://130071444913992"))
set(I[206], "EmissiveStrength", 0)
set(I[206], "MetalnessMap", "rbxassetid://95216213326080")
set(I[206], "MetalnessMapContent", Content.fromUri("rbxassetid://95216213326080"))
set(I[206], "NormalMap", "rbxassetid://97350451941123")
set(I[206], "NormalMapContent", Content.fromUri("rbxassetid://97350451941123"))
set(I[206], "RoughnessMap", "rbxassetid://72972689996713")
set(I[206], "RoughnessMapContent", Content.fromUri("rbxassetid://72972689996713"))
I[207] = Instance.new("MeshPart")
I[207].Name = "Pistol Grip"
set(I[207], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[207], "CFrame", CFrame.new(-83.03542, 3.0392768, -21.712479, -0.1971366, 0.09156623, -0.9760906, 0.42125705, 0.9069414, 1.9623293e-08, 0.885257, -0.41118506, -0.21736427))
set(I[207], "CanCollide", false)
set(I[207], "CanQuery", false)
set(I[207], "CanTouch", false)
set(I[207], "PivotOffset", CFrame.new(-4.656613e-10, 3.7252903e-09, 3.7252903e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[207], "Size", Vector3.new(0.30616975, 0.42246914, 0.11614785))
I[208] = Instance.new("SurfaceAppearance")
I[208].Name = "SurfaceAppearance"
set(I[208], "ColorMap", "rbxassetid://97246646777757")
set(I[208], "ColorMapContent", Content.fromUri("rbxassetid://97246646777757"))
set(I[208], "EmissiveStrength", 0)
set(I[208], "MetalnessMap", "rbxassetid://104657583073722")
set(I[208], "MetalnessMapContent", Content.fromUri("rbxassetid://104657583073722"))
set(I[208], "NormalMap", "rbxassetid://92325772565400")
set(I[208], "NormalMapContent", Content.fromUri("rbxassetid://92325772565400"))
set(I[208], "RoughnessMap", "rbxassetid://102739082435503")
set(I[208], "RoughnessMapContent", Content.fromUri("rbxassetid://102739082435503"))
I[209] = Instance.new("MeshPart")
I[209].Name = "Muzzle Device"
set(I[209], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[209], "CFrame", CFrame.new(-82.52371, 2.3069916, -24.010653, -0.1971366, 0.09156623, -0.9760906, 0.4212571, 0.90694135, 1.28660655e-08, 0.885257, -0.41118512, -0.21736427))
set(I[209], "CanCollide", false)
set(I[209], "CanQuery", false)
set(I[209], "CanTouch", false)
set(I[209], "PivotOffset", CFrame.new(2.3841858e-07, -2.9802322e-08, -1.5279511e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[209], "Size", Vector3.new(0.19265532, 0.07666311, 0.076663285))
I[210] = Instance.new("SurfaceAppearance")
I[210].Name = "SurfaceAppearance"
set(I[210], "ColorMap", "rbxassetid://131529180475257")
set(I[210], "ColorMapContent", Content.fromUri("rbxassetid://131529180475257"))
set(I[210], "EmissiveStrength", 0)
set(I[210], "MetalnessMap", "rbxassetid://140299995298567")
set(I[210], "MetalnessMapContent", Content.fromUri("rbxassetid://140299995298567"))
set(I[210], "NormalMap", "rbxassetid://106230169387871")
set(I[210], "NormalMapContent", Content.fromUri("rbxassetid://106230169387871"))
set(I[210], "RoughnessMap", "rbxassetid://102069171701044")
set(I[210], "RoughnessMapContent", Content.fromUri("rbxassetid://102069171701044"))
I[211] = Instance.new("MeshPart")
I[211].Name = "Lower Receiver"
set(I[211], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[211], "CFrame", CFrame.new(-83.00614, 3.123096, -21.837954, -0.19713658, 0.09156626, -0.9760906, 0.42125723, 0.9069413, 1.2866087e-08, 0.88525695, -0.41118523, -0.21736427))
set(I[211], "CanCollide", false)
set(I[211], "CanQuery", false)
set(I[211], "CanTouch", false)
set(I[211], "PivotOffset", CFrame.new(-7.450581e-09, -1.4901161e-08, 1.4086254e-08, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[211], "Size", Vector3.new(0.7459208, 0.6737708, 0.16133913))
I[212] = Instance.new("SurfaceAppearance")
I[212].Name = "SurfaceAppearance"
set(I[212], "ColorMap", "rbxassetid://111700867168722")
set(I[212], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[212], "EmissiveStrength", 0)
set(I[212], "MetalnessMap", "rbxassetid://75251796769347")
set(I[212], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[212], "NormalMap", "rbxassetid://82872282587648")
set(I[212], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[212], "RoughnessMap", "rbxassetid://89660087789216")
set(I[212], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[213] = Instance.new("MeshPart")
I[213].Name = "Selector"
set(I[213], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[213], "CFrame", CFrame.new(-83.001236, 3.1911798, -21.922039, -0.19713663, 0.09156622, -0.9760906, 0.42125696, 0.9069415, 2.0103313e-08, 0.88525707, -0.41118497, -0.21736428))
set(I[213], "CanCollide", false)
set(I[213], "CanQuery", false)
set(I[213], "CanTouch", false)
set(I[213], "PivotOffset", CFrame.new(-0.0315589, -0.02330175, 2.7939677e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[213], "Size", Vector3.new(0.12028556, 0.10340345, 0.124707036))
I[214] = Instance.new("SurfaceAppearance")
I[214].Name = "SurfaceAppearance"
set(I[214], "ColorMap", "rbxassetid://111700867168722")
set(I[214], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[214], "EmissiveStrength", 0)
set(I[214], "MetalnessMap", "rbxassetid://75251796769347")
set(I[214], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[214], "NormalMap", "rbxassetid://82872282587648")
set(I[214], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[214], "RoughnessMap", "rbxassetid://89660087789216")
set(I[214], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[215] = Instance.new("MeshPart")
I[215].Name = "Stock"
set(I[215], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[215], "CFrame", CFrame.new(-83.154465, 3.520002, -21.177912, -0.19713664, 0.09156621, -0.9760906, 0.42125693, 0.9069415, 1.3826098e-08, 0.88525707, -0.41118494, -0.2173643))
set(I[215], "CanCollide", false)
set(I[215], "CanQuery", false)
set(I[215], "CanTouch", false)
set(I[215], "PivotOffset", CFrame.new(0, 0, 7.982763e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[215], "Size", Vector3.new(0.9203501, 0.4830534, 0.1581816))
I[216] = Instance.new("SurfaceAppearance")
I[216].Name = "SurfaceAppearance"
set(I[216], "ColorMap", "rbxassetid://128695545321608")
set(I[216], "ColorMapContent", Content.fromUri("rbxassetid://128695545321608"))
set(I[216], "EmissiveStrength", 0)
set(I[216], "MetalnessMap", "rbxassetid://81257500839957")
set(I[216], "MetalnessMapContent", Content.fromUri("rbxassetid://81257500839957"))
set(I[216], "NormalMap", "rbxassetid://74130706964242")
set(I[216], "NormalMapContent", Content.fromUri("rbxassetid://74130706964242"))
set(I[216], "RoughnessMap", "rbxassetid://139539806290118")
set(I[216], "RoughnessMapContent", Content.fromUri("rbxassetid://139539806290118"))
I[217] = Instance.new("MeshPart")
I[217].Name = "Gas Tube"
set(I[217], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[217], "CFrame", CFrame.new(-82.729164, 2.8239715, -23.154596, -0.19713652, 0.09156625, -0.9760906, 0.42125732, 0.9069413, 4.668811e-09, 0.8852569, -0.41118532, -0.2173642))
set(I[217], "CanCollide", false)
set(I[217], "CanQuery", false)
set(I[217], "CanTouch", false)
set(I[217], "PivotOffset", CFrame.new(0, 0, -2.7939677e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[217], "Size", Vector3.new(1.2366827, 0.26833972, 0.114373654))
I[218] = Instance.new("SurfaceAppearance")
I[218].Name = "SurfaceAppearance"
set(I[218], "ColorMap", "rbxassetid://98087903449230")
set(I[218], "ColorMapContent", Content.fromUri("rbxassetid://98087903449230"))
set(I[218], "EmissiveStrength", 0)
set(I[218], "MetalnessMap", "rbxassetid://110614119355324")
set(I[218], "MetalnessMapContent", Content.fromUri("rbxassetid://110614119355324"))
set(I[218], "NormalMap", "rbxassetid://83505547825402")
set(I[218], "NormalMapContent", Content.fromUri("rbxassetid://83505547825402"))
set(I[218], "RoughnessMap", "rbxassetid://133644870159876")
set(I[218], "RoughnessMapContent", Content.fromUri("rbxassetid://133644870159876"))
I[219] = Instance.new("MeshPart")
I[219].Name = "Magazine Catch"
set(I[219], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[219], "CFrame", CFrame.new(-82.92669, 3.025746, -22.192215, -0.19713658, 0.09156625, -0.9760906, 0.4212572, 0.90694135, 1.2866073e-08, 0.88525695, -0.41118518, -0.21736427))
set(I[219], "CanCollide", false)
set(I[219], "CanQuery", false)
set(I[219], "CanTouch", false)
set(I[219], "PivotOffset", CFrame.new(0, 1.4901161e-08, 3.4924597e-10, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[219], "Size", Vector3.new(0.101103485, 0.046428606, 0.124874905))
I[220] = Instance.new("SurfaceAppearance")
I[220].Name = "SurfaceAppearance"
set(I[220], "ColorMap", "rbxassetid://126963265421529")
set(I[220], "ColorMapContent", Content.fromUri("rbxassetid://126963265421529"))
set(I[220], "EmissiveStrength", 0)
set(I[220], "MetalnessMap", "rbxassetid://74223483341131")
set(I[220], "MetalnessMapContent", Content.fromUri("rbxassetid://74223483341131"))
set(I[220], "NormalMap", "rbxassetid://128749582438733")
set(I[220], "NormalMapContent", Content.fromUri("rbxassetid://128749582438733"))
set(I[220], "RoughnessMap", "rbxassetid://110257155592637")
set(I[220], "RoughnessMapContent", Content.fromUri("rbxassetid://110257155592637"))
I[221] = Instance.new("MeshPart")
I[221].Name = "Barrel"
set(I[221], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[221], "CFrame", CFrame.new(-82.689224, 2.6602607, -23.266846, -0.19713639, 0.091566235, -0.97609067, 0.4212575, 0.90694124, 7.5859585e-09, 0.8852569, -0.4111855, -0.21736409))
set(I[221], "CanCollide", false)
set(I[221], "CanQuery", false)
set(I[221], "CanTouch", false)
set(I[221], "PivotOffset", CFrame.new(0, 0, 2.6609293e-10, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[221], "Size", Vector3.new(1.5643837, 0.08732408, 0.08732408))
I[222] = Instance.new("SurfaceAppearance")
I[222].Name = "SurfaceAppearance"
set(I[222], "ColorMap", "rbxassetid://102063125253366")
set(I[222], "ColorMapContent", Content.fromUri("rbxassetid://102063125253366"))
set(I[222], "EmissiveStrength", 0)
set(I[222], "MetalnessMap", "rbxassetid://100425469537263")
set(I[222], "MetalnessMapContent", Content.fromUri("rbxassetid://100425469537263"))
set(I[222], "NormalMap", "rbxassetid://107607722016874")
set(I[222], "NormalMapContent", Content.fromUri("rbxassetid://107607722016874"))
set(I[222], "RoughnessMap", "rbxassetid://76972318897759")
set(I[222], "RoughnessMapContent", Content.fromUri("rbxassetid://76972318897759"))
I[223] = Instance.new("MeshPart")
I[223].Name = "Rear Sight"
set(I[223], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[223], "CFrame", CFrame.new(-82.99823, 3.5147028, -21.883596, -0.19713661, 0.09156622, -0.9760906, 0.421257, 0.9069414, 2.6380526e-08, 0.885257, -0.411185, -0.21736427))
set(I[223], "CanCollide", false)
set(I[223], "CanQuery", false)
set(I[223], "CanTouch", false)
set(I[223], "PivotOffset", CFrame.new(-3.7252903e-09, 0, -2.0372681e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[223], "Size", Vector3.new(0.1342445, 0.08266276, 0.0804508))
I[224] = Instance.new("SurfaceAppearance")
I[224].Name = "SurfaceAppearance"
set(I[224], "ColorMap", "rbxassetid://77840702516807")
set(I[224], "ColorMapContent", Content.fromUri("rbxassetid://77840702516807"))
set(I[224], "EmissiveStrength", 0)
set(I[224], "MetalnessMap", "rbxassetid://75924154501334")
set(I[224], "MetalnessMapContent", Content.fromUri("rbxassetid://75924154501334"))
set(I[224], "NormalMap", "rbxassetid://89050464398842")
set(I[224], "NormalMapContent", Content.fromUri("rbxassetid://89050464398842"))
set(I[224], "RoughnessMap", "rbxassetid://129553326163042")
set(I[224], "RoughnessMapContent", Content.fromUri("rbxassetid://129553326163042"))
I[225] = Instance.new("MeshPart")
I[225].Name = "Charging Handle"
set(I[225], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[225], "CFrame", CFrame.new(-82.70426, 2.7654529, -23.299982, -0.19713646, 0.09156624, -0.97609067, 0.4212574, 0.90694124, 9.505994e-09, 0.8852569, -0.4111854, -0.21736415))
set(I[225], "CanCollide", false)
set(I[225], "CanQuery", false)
set(I[225], "CanTouch", false)
set(I[225], "PivotOffset", CFrame.new(0.06785989, -0.012500346, -0.021645011, 0.99999994, -4.742885e-16, -9.6494873e-17, -9.6494907e-17, -0.39073035, 0.92050517, -4.742885e-16, -0.9205051, -0.39073038))
set(I[225], "Size", Vector3.new(0.1714282, 0.052776963, 0.0803294))
I[226] = Instance.new("SurfaceAppearance")
I[226].Name = "SurfaceAppearance"
set(I[226], "ColorMap", "rbxassetid://98087903449230")
set(I[226], "ColorMapContent", Content.fromUri("rbxassetid://98087903449230"))
set(I[226], "EmissiveStrength", 0)
set(I[226], "MetalnessMap", "rbxassetid://110614119355324")
set(I[226], "MetalnessMapContent", Content.fromUri("rbxassetid://110614119355324"))
set(I[226], "NormalMap", "rbxassetid://83505547825402")
set(I[226], "NormalMapContent", Content.fromUri("rbxassetid://83505547825402"))
set(I[226], "RoughnessMap", "rbxassetid://133644870159876")
set(I[226], "RoughnessMapContent", Content.fromUri("rbxassetid://133644870159876"))
I[227] = Instance.new("MeshPart")
I[227].Name = "Bolt"
set(I[227], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[227], "CFrame", CFrame.new(-82.82701, 3.0068548, -22.64698, -0.19713642, 0.09156624, -0.97609067, 0.42125747, 0.90694124, 8.545973e-09, 0.8852569, -0.41118547, -0.21736412))
set(I[227], "CanCollide", false)
set(I[227], "CanQuery", false)
set(I[227], "CanTouch", false)
set(I[227], "PivotOffset", CFrame.new(0, 2.9802322e-08, -5.0640665e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[227], "Size", Vector3.new(0.9969635, 0.16899985, 0.13149633))
I[228] = Instance.new("SurfaceAppearance")
I[228].Name = "SurfaceAppearance"
set(I[228], "ColorMap", "rbxassetid://111700867168722")
set(I[228], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[228], "EmissiveStrength", 0)
set(I[228], "MetalnessMap", "rbxassetid://75251796769347")
set(I[228], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[228], "NormalMap", "rbxassetid://82872282587648")
set(I[228], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[228], "RoughnessMap", "rbxassetid://89660087789216")
set(I[228], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[229] = Instance.new("MeshPart")
I[229].Name = "Magazine Release"
set(I[229], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[229], "CFrame", CFrame.new(-82.94052, 2.9634688, -22.138391, -0.19713658, 0.09156624, -0.9760906, 0.42125717, 0.90694135, 1.28660655e-08, 0.88525695, -0.41118515, -0.21736427))
set(I[229], "CanCollide", false)
set(I[229], "CanQuery", false)
set(I[229], "CanTouch", false)
set(I[229], "PivotOffset", CFrame.new(-0.00025701523, 0.020808533, 0.018543951, -0.17429525, 4.304232e-08, 0.9846934, 0.9846934, 7.618688e-09, 0.17429525, 1.2059016e-16, 0.99999994, -4.3711395e-08))
set(I[229], "Size", Vector3.new(0.039424986, 0.11419273, 0.050310694))
I[230] = Instance.new("SurfaceAppearance")
I[230].Name = "SurfaceAppearance"
set(I[230], "ColorMap", "rbxassetid://111700867168722")
set(I[230], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[230], "EmissiveStrength", 0)
set(I[230], "MetalnessMap", "rbxassetid://75251796769347")
set(I[230], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[230], "NormalMap", "rbxassetid://82872282587648")
set(I[230], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[230], "RoughnessMap", "rbxassetid://89660087789216")
set(I[230], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[231] = Instance.new("MeshPart")
I[231].Name = "Charging Tube"
set(I[231], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[231], "CFrame", CFrame.new(-82.708496, 2.8063056, -23.180145, -0.19713649, 0.09156624, -0.97609067, 0.42125735, 0.9069413, 3.7087826e-09, 0.88525695, -0.41118538, -0.21736418))
set(I[231], "CanCollide", false)
set(I[231], "CanQuery", false)
set(I[231], "CanTouch", false)
set(I[231], "PivotOffset", CFrame.new(0, 2.9802322e-08, 8.62201e-10, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[231], "Size", Vector3.new(0.16250014, 0.07263693, 0.07263695))
I[232] = Instance.new("SurfaceAppearance")
I[232].Name = "SurfaceAppearance"
set(I[232], "ColorMap", "rbxassetid://98087903449230")
set(I[232], "ColorMapContent", Content.fromUri("rbxassetid://98087903449230"))
set(I[232], "EmissiveStrength", 0)
set(I[232], "MetalnessMap", "rbxassetid://110614119355324")
set(I[232], "MetalnessMapContent", Content.fromUri("rbxassetid://110614119355324"))
set(I[232], "NormalMap", "rbxassetid://83505547825402")
set(I[232], "NormalMapContent", Content.fromUri("rbxassetid://83505547825402"))
set(I[232], "RoughnessMap", "rbxassetid://133644870159876")
set(I[232], "RoughnessMapContent", Content.fromUri("rbxassetid://133644870159876"))
I[233] = Instance.new("MeshPart")
I[233].Name = "Trigger"
set(I[233], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[233], "CFrame", CFrame.new(-82.985176, 3.0365267, -21.938137, -0.19713666, 0.09156621, -0.9760906, 0.42125693, 0.9069415, 1.4306118e-08, 0.88525707, -0.4111849, -0.21736431))
set(I[233], "CanCollide", false)
set(I[233], "CanQuery", false)
set(I[233], "CanTouch", false)
set(I[233], "PivotOffset", CFrame.new(-0.0048285574, 0.07148567, -1.198714e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[233], "Size", Vector3.new(0.05853571, 0.17917842, 0.067717806))
I[234] = Instance.new("SurfaceAppearance")
I[234].Name = "SurfaceAppearance"
set(I[234], "ColorMap", "rbxassetid://111700867168722")
set(I[234], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[234], "EmissiveStrength", 0)
set(I[234], "MetalnessMap", "rbxassetid://75251796769347")
set(I[234], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[234], "NormalMap", "rbxassetid://82872282587648")
set(I[234], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[234], "RoughnessMap", "rbxassetid://89660087789216")
set(I[234], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[235] = Instance.new("MeshPart")
I[235].Name = "Upper Receiver"
set(I[235], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[235], "CFrame", CFrame.new(-82.939255, 3.165041, -22.144348, -0.19713667, 0.091566205, -0.9760906, 0.42125687, 0.9069415, 1.4786141e-08, 0.88525707, -0.41118488, -0.21736433))
set(I[235], "CanCollide", false)
set(I[235], "CanQuery", false)
set(I[235], "CanTouch", false)
set(I[235], "PivotOffset", CFrame.new(0, 0, 3.7252903e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[235], "Size", Vector3.new(1.166121, 0.37661457, 0.15125701))
I[236] = Instance.new("SurfaceAppearance")
I[236].Name = "SurfaceAppearance"
set(I[236], "ColorMap", "rbxassetid://126963265421529")
set(I[236], "ColorMapContent", Content.fromUri("rbxassetid://126963265421529"))
set(I[236], "EmissiveStrength", 0)
set(I[236], "MetalnessMap", "rbxassetid://74223483341131")
set(I[236], "MetalnessMapContent", Content.fromUri("rbxassetid://74223483341131"))
set(I[236], "NormalMap", "rbxassetid://128749582438733")
set(I[236], "NormalMapContent", Content.fromUri("rbxassetid://128749582438733"))
set(I[236], "RoughnessMap", "rbxassetid://110257155592637")
set(I[236], "RoughnessMapContent", Content.fromUri("rbxassetid://110257155592637"))
I[237] = Instance.new("MeshPart")
I[237].Name = "Handguard"
set(I[237], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[237], "CFrame", CFrame.new(-82.71865, 2.723825, -23.135832, -0.19713658, 0.091566265, -0.9760906, 0.4212573, 0.9069413, 6.1088574e-09, 0.8852569, -0.4111853, -0.21736425))
set(I[237], "CanCollide", false)
set(I[237], "CanQuery", false)
set(I[237], "CanTouch", false)
set(I[237], "PivotOffset", CFrame.new(0, 0, -1.1787051e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[237], "Size", Vector3.new(1.060327, 0.1452961, 0.15031347))
end
return function(I, set, CS, ROOT_PARENT)
I[238] = Instance.new("SurfaceAppearance")
I[238].Name = "SurfaceAppearance"
set(I[238], "ColorMap", "rbxassetid://102384732829032")
set(I[238], "ColorMapContent", Content.fromUri("rbxassetid://102384732829032"))
set(I[238], "EmissiveStrength", 0)
set(I[238], "NormalMap", "rbxassetid://84301546582675")
set(I[238], "NormalMapContent", Content.fromUri("rbxassetid://84301546582675"))
set(I[238], "RoughnessMap", "rbxassetid://130618407127564")
set(I[238], "RoughnessMapContent", Content.fromUri("rbxassetid://130618407127564"))
I[239] = Instance.new("Pants")
I[239].Name = "Clothing"
set(I[239], "PantsTemplate", "rbxassetid://4166393448")
set(I[239], "PantsTemplateContent", Content.fromUri("rbxassetid://4166393448"))
I[240] = Instance.new("LocalScript")
I[240].Name = "jump"
set(I[240], "Source", "")
pcall(function() I[240].Source ..= "local inCooldown = false\
local cooldown = 1.2\
local humanoid = script.Parent:WaitForChild(\"Humanoid\")\
\
humanoid.StateChanged:Connect(function(old,new)\
	if new == Enum.HumanoidStateType.Jumping then\
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,false)\
		wait(cooldown )\
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,true)\
	end\
end)" end)
I[241] = Instance.new("ModuleScript")
I[241].Name = "PlayerModule"
set(I[241], "Source", "")
pcall(function() I[241].Source ..= "--[[\r\
	PlayerModule - This module requires and instantiates the camera and control modules,\r\
	and provides getters for developers to access methods on these singletons without\r\
	having to modify Roblox-supplied scripts.\r\
\r\
	2018 PlayerScripts Update - AllYourBlox\r\
--]]\r\
\r\
local PlayerModule = {}\r\
PlayerModule.__index = PlayerModule\r\
\r\
function PlayerModule.new()\r\
	local self = setmetatable({},PlayerModule)\r\
	self.cameras = require(script:WaitForChild(\"CameraModule\"))\r\
	self.controls = require(script:WaitForChild(\"ControlModule\"))\r\
	return self\r\
end\r\
\r\
function PlayerModule:GetCameras()\r\
	return self.cameras\r\
end\r\
\r\
function PlayerModule:GetControls()\r\
	return self.controls\r\
end\r\
\r\
function PlayerModule:GetClickToMoveController()\r\
	return self.controls:GetClickToMoveController()\r\
end\r\
\r\
return PlayerModule.new()\r\
" end)
I[242] = Instance.new("ModuleScript")
I[242].Name = "ControlModule"
set(I[242], "Source", "")
pcall(function() I[242].Source ..= "--!nonstrict\r\
--[[\r\
	ControlModule - This ModuleScript implements a singleton class to manage the\r\
	selection, activation, and deactivation of the current character movement controller.\r\
	This script binds to RenderStepped at Input priority and calls the Update() methods\r\
	on the active controller instances.\r\
\r\
	The character controller ModuleScripts implement classes which are instantiated and\r\
	activated as-needed, they are no longer all instantiated up front as they were in\r\
	the previous generation of PlayerScripts.\r\
\r\
	2018 PlayerScripts Update - AllYourBlox\r\
--]]\r\
local ControlModule = {}\r\
ControlModule.__index = ControlModule\r\
\r\
--[[ Roblox Services ]]--\r\
local Players = game:GetService(\"Players\")\r\
local RunService = game:GetService(\"RunService\")\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local GuiService = game:GetService(\"GuiService\")\r\
local Workspace = game:GetService(\"Workspace\")\r\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\r\
local VRService = game:GetService(\"VRService\")\r\
\r\
-- Roblox User Input Control Modules - each returns a new() constructor function used to create controllers as needed\r\
local Keyboard = require(script:WaitForChild(\"Keyboard\"))\r\
local Gamepad = require(script:WaitForChild(\"Gamepad\"))\r\
local DynamicThumbstick = require(script:WaitForChild(\"DynamicThumbstick\"))\r\
\r\
local FFlagUserDynamicThumbstickSafeAreaUpdate do\r\
	local success, result = pcall(function()\r\
		return UserSettings():IsUserFeatureEnabled(\"UserDynamicThumbstickSafeAreaUpdate\")\r\
	end)\r\
	FFlagUserDynamicThumbstickSafeAreaUpdate = success and result\r\
end\r\
\r\
local TouchThumbstick = require(script:WaitForChild(\"TouchThumbstick\"))\r\
\r\
-- These controllers handle only walk/run movement, jumping is handled by the\r\
-- TouchJump controller if any of these are active\r\
local ClickToMove = require(script:WaitForChild(\"ClickToMoveController\"))\r\
local TouchJump = require(script:WaitForChild(\"TouchJump\"))\r\
\r\
local VehicleController = require(script:WaitForChild(\"VehicleController\"))\r\
\r\
local CONTROL_ACTION_PRIORITY = Enum.ContextActionPriority.Medium.Value\r\
\r\
-- Mapping from movement mode and lastInputType enum values to control modules to avoid huge if elseif switching\r\
local movementEnumToModuleMap = {\r\
	[Enum.TouchMovementMode.DPad] = DynamicThumbstick,\r\
	[Enum.DevTouchMovementMode.DPad] = DynamicThumbstick,\r\
	[Enum.TouchMovementMode.Thumbpad] = DynamicThumbstick,\r\
	[Enum.DevTouchMovementMode.Thumbpad] = DynamicThumbstick,\r\
	[Enum.TouchMovementMode.Thumbstick] = TouchThumbstick,\r\
	[Enum.DevTouchMovementMode.Thumbstick] = TouchThumbstick,\r\
	[Enum.TouchMovementMode.DynamicThumbstick] = DynamicThumbstick,\r\
	[Enum.DevTouchMovementMode.DynamicThumbstick] = DynamicThumbstick,\r\
	[Enum.TouchMovementMode.ClickToMove] = ClickToMove,\r\
	[Enum.DevTouchMovementMode.ClickToMove] = ClickToMove,\r\
\r\
	-- Current default\r\
	[Enum.TouchMovementMode.Default] = DynamicThumbstick,\r\
\r\
	[Enum.ComputerMovementMode.Default] = Keyboard,\r\
	[Enum.ComputerMovementMode.KeyboardMouse] = Keyboard,\r\
	[Enum.DevComputerMovementMode.KeyboardMouse] = Keyboard,\r\
	[Enum.DevComputerMovementMode.Scriptable] = nil,\r\
	[Enum.ComputerMovementMode.ClickToMove] = ClickToMove,\r\
	[Enum.DevComputerMovementMode.ClickToMove] = ClickToMove,\r\
}\r\
\r\
-- Keyboard controller is really keyboard and mouse controller\r\
local computerInputTypeToModuleMap = {\r\
	[Enum.UserInputType.Keyboard] = Keyboard,\r\
	[Enum.UserInputType.MouseButton1] = Keyboard,\r\
	[Enum.UserInputType.MouseButton2] = Keyboard,\r\
	[Enum.UserInputType.MouseButton3] = Keyboard,\r\
	[Enum.UserInputType.MouseWheel] = Keyboard,\r\
	[Enum.UserInputType.MouseMovement] = Keyboard,\r\
	[Enum.UserInputType.Gamepad1] = Gamepad,\r\
	[Enum.UserInputType.Gamepad2] = Gamepad,\r\
	[Enum.UserInputType.Gamepad3] = Gamepad,\r\
	[Enum.UserInputType.Gamepad4] = Gamepad,\r\
}\r\
\r\
local lastInputType\r\
\r\
function ControlModule.new()\r\
	local self = setmetatable({},ControlModule)\r\
\r\
	-- The Modules above are used to construct controller instances as-needed, and this\r\
	-- table is a map from Module to the instance created from it\r\
	self.controllers = {}\r\
\r\
	self.activeControlModule = nil	-- Used to prevent unnecessarily expensive checks on each input event\r\
	self.activeController = nil\r\
	self.touchJumpController = nil\r\
	self.moveFunction = Players.LocalPlayer.Move\r\
	self.humanoid = nil\r\
	self.lastInputType = Enum.UserInputType.None\r\
	self.controlsEnabled = true\r\
\r\
	-- For Roblox self.vehicleController\r\
	self.humanoidSeatedConn = nil\r\
	self.vehicleController = nil\r\
\r\
	self.touchControlFrame = nil\r\
	self.currentTorsoAngle = 0\r\
\r\
	self.vehicleController = VehicleController.new(CONTROL_ACTION_PRIORITY)\r\
\r\
	Players.LocalPlayer.CharacterAdded:Connect(function(char) self:OnCharacterAdded(char) end)\r\
	Players.LocalPlayer.CharacterRemoving:Connect(function(char) self:OnCharacterRemoving(char) end)\r\
	if Players.LocalPlayer.Character then\r\
		self:OnCharacterAdded(Players.LocalPlayer.Character)\r\
	end\r\
\r\
	RunService:BindToRenderStep(\"ControlScriptRenderstep\", Enum.RenderPriority.Input.Value, function(dt)\r\
		self:OnRenderStepped(dt)\r\
	end)\r\
\r\
	UserInputService.LastInputTypeChanged:Connect(function(newLastInputType)\r\
		self:OnLastInputTypeChanged(newLastInputType)\r\
	end)\r\
\r\
\r\
	UserGameSettings:GetPropertyChangedSignal(\"TouchMovementMode\"):Connect(function()\r\
		self:OnTouchMovementModeChange()\r\
	end)\r\
	Players.LocalPlayer:GetPropertyChangedSignal(\"DevTouchMovementMode\"):Connect(function()\r\
		self:OnTouchMovementModeChange()\r\
	end)\r\
\r\
	UserGameSettings:GetPropertyChangedSignal(\"ComputerMovementMode\"):Connect(function()\r\
		self:OnComputerMovementModeChange()\r\
	end)\r\
	Players.LocalPlayer:GetPropertyChangedSignal(\"DevComputerMovementMode\"):Connect(function()\r\
		self:OnComputerMovementModeChange()\r\
	end)\r\
\r\
	--[[ Touch Device UI ]]--\r\
	self.playerGui = nil\r\
	self.touchGui = nil\r\
	self.playerGuiAddedConn = nil\r\
\r\
	GuiService:GetPropertyChangedSignal(\"TouchControlsEnabled\"):Connect(function()\r\
		self:UpdateTouchGuiVisibility()\r\
		self:UpdateActiveControlModuleEnabled()\r\
	end)\r\
\r\
	if UserInputService.TouchEnabled then\r\
		self.playerGui = Players.LocalPlayer:FindFirstChildOfClass(\"PlayerGui\")\r\
		if self.playerGui then\r\
			self:CreateTouchGuiContainer()\r\
			self:OnLastInputTypeChanged(UserInputService:GetLastInputType())\r\
		else\r\
			self.playerGuiAddedConn = Players.LocalPlayer.ChildAdded:Connect(function(child)\r\
				if child:IsA(\"PlayerGui\") then\r\
					self.playerGui = child\r\
					self:CreateTouchGuiContainer()\r\
					self.playerGuiAddedConn:Disconnect()\r\
					self.playerGuiAddedConn = nil\r\
					self:OnLastInputTypeChanged(UserInputService:GetLastInputType())\r\
				end\r\
			end)\r\
		end\r\
	else\r\
		self:OnLastInputTypeChanged(UserInputService:GetLastInputType())\r\
	end\r\
\r\
	return self\r\
end\r\
\r\
-- Convenience function so that calling code does not have to first get the activeController\r\
-- and then call GetMoveVector on it. When there is no active controller, this function returns the\r\
-- zero vector\r\
function ControlModule:GetMoveVector(): Vector3\r\
	if self.activeController then\r\
		return self.activeController:GetMoveVector()\r\
	end\r\
	return Vector3.new(0,0,0)\r\
end\r\
\r\
local function NormalizeAngle(angle): number\r\
	angle = (angle + math.pi*4) % (math.pi*2)\r\
	if angle > math.pi then\r\
		angle = angle - math.pi*2\r\
	end\r\
	return angle\r\
end\r\
\r\
local function AverageAngle(angleA, angleB): number\r\
	local difference = NormalizeAngle(angleB - angleA)\r\
	return NormalizeAngle(angleA + difference/2)\r\
end\r\
\r\
function ControlModule:GetEstimatedVRTorsoFrame(): CFrame\r\
	local headFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)\r\
	local _, headAngle, _ = headFrame:ToEulerAnglesYXZ()\r\
	headAngle = -headAngle\r\
	if not VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or \r\
		not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then\r\
		self.currentTorsoAngle = headAngle;\r\
	else	\r\
		local leftHandPos = VRService:GetUserCFrame(Enum.UserCFrame.LeftHand)\r\
		local rightHandPos = VRService:GetUserCFrame(Enum.UserCFrame.RightHand)\r\
\r\
		local leftHandToHead = headFrame.Position - leftHandPos.Position\r\
		local rightHandToHead = headFrame.Position - rightHandPos.Position\r\
		local leftHandAngle = -math.atan2(leftHandToHead.X, leftHandToHead.Z)\r\
		local rightHandAngle = -math.atan2(rightHandToHead.X, rightHandToHead.Z)\r\
		local averageHandAngle = AverageAngle(leftHandAngle, rightHandAngle)\r\
\r\
		local headAngleRelativeToCurrentAngle = NormalizeAngle(headAngle - self.currentTorsoAngle)\r\
		local averageHandAngleRelativeToCurrentAngle = NormalizeAngle(averageHandAngle - self.currentTorsoAngle)\r\
\r\
		local averageHandAngleValid =\r\
			averageHandAngleRelativeToCurrentAngle > -math.pi/2 and\r\
			averageHandAngleRelativeToCurrentAngle < math.pi/2\r\
		\r\
		if not averageHandAngleValid then\r\
			averageHandAngleRelativeToCurrentAngle = headAngleRelativeToCurrentAngle\r\
		end\r\
		\r\
		local minimumValidAngle = math.min(averageHandAngleRelativeToCurrentAngle, headAngleRelativeToCurrentAngle)\r\
		local maximumValidAngle = math.max(averageHandAngleRelativeToCurrentAngle, headAngleRelativeToCurrentAngle)\r\
\r\
		local relativeAngleToUse = 0\r\
		if minimumValidAngle > 0 then\r\
			relativeAngleToUse = minimumValidAngle\r\
		elseif maximumValidAngle < 0 then\r\
			relativeAngleToUse = maximumValidAngle\r\
		end\r\
\r\
		self.currentTorsoAngle = relativeAngleToUse + self.currentTorsoAngle\r\
	end\r\
\r\
	return CFrame.new(headFrame.Position) * CFrame.fromEulerAnglesYXZ(0, -self.currentTorsoAngle, 0)\r\
end\r\
\r\
function ControlModule:GetActiveController()\r\
	return self.activeController\r\
end\r\
\r\
-- Checks for conditions for enabling/disabling the active controller and updates whether the active controller is enabled/disabled\r\
function ControlModule:UpdateActiveControlModuleEnabled()\r\
	-- helpers for disable/enable\r\
	local disable = function()\r\
		self.activeController:Enable(false)\r\
\r\
		if self.moveFunction then\r\
			self.moveFunction(Players.LocalPlayer, Vector3.new(0,0,0), true)\r\
		end\r\
	end\r\
\r\
	local enable = function()\r\
		if self.activeControlModule == ClickToMove then\r\
			-- For ClickToMove, when it is the player's choice, we also enable the full keyboard controls.\r\
			-- When the developer is forcing click to move, the most keyboard controls (WASD) are not available, only jump.\r\
			self.activeController:Enable(\r\
				true,\r\
				Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice,\r\
				self.touchJumpController\r\
			)\r\
		elseif self.touchControlFrame then\r\
			self.activeController:Enable(true, self.touchControlFrame)\r\
		else\r\
			self.activeController:Enable(true)\r\
		end\r\
	end\r\
\r\
	-- there is no active controller\r\
	if not self.activeController then\r\
		return\r\
	end\r\
\r\
	-- developer called ControlModule:Disable(), don't turn back on\r\
	if not self.controlsEnabled then\r\
		disable()\r\
		return\r\
	end\r\
\r\
	-- GuiService.TouchControlsEnabled == false and the active controller is a touch controller,\r\
	-- disable controls\r\
	if not GuiService.TouchControlsEnabled and UserInputService.TouchEnabled and\r\
		(self.activeControlModule == ClickToMove or self.activeControlModule == TouchThumbstick or\r\
			self.activeControlModule == DynamicThumbstick) then\r\
		disable()\r\
		return\r\
	end\r\
\r\
	-- no settings prevent enabling controls\r\
	enable()\r\
end\r\
\r\
function ControlModule:Enable(enable: boolean?)\r\
	if enable == nil then\r\
		enable = true\r\
	end\r\
	self.controlsEnabled = enable\r\
\r\
	if not self.activeController then\r\
		return\r\
	end\r\
\r\
	self:UpdateActiveControlModuleEnabled()\r\
end\r\
\r\
-- For those who prefer distinct functions\r\
function ControlModule:Disable()\r\
	self.controlsEnabled = false\r\
\r\
	self:UpdateActiveControlModuleEnabled()\r\
end\r\
\r\
\r\
-- Returns module (possibly nil) and success code to differentiate returning nil due to error vs Scriptable\r\
function ControlModule:SelectComputerMovementModule(): ({}?, boolean)\r\
	if not (UserInputService.KeyboardEnabled or UserInputService.GamepadEnabled) then\r\
		return nil, false\r\
	end\r\
\r\
	local computerModule\r\
	local DevMovementMode = Players.LocalPlayer.DevComputerMovementMode\r\
\r\
	if DevMovementMode == Enum.DevComputerMovementMode.UserChoice then\r\
		computerModule = computerInputTypeToModuleMap[lastInputType]\r\
		if UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove and computerModule == Keyboard then\r\
			-- User has ClickToMove set in Settings, prefer ClickToMove controller for keyboard and mouse lastInputTypes\r\
			computerModule = ClickToMove\r\
		end\r\
	else\r\
		-- Developer has selected a mode that must be used.\r\
		computerModule = movementEnumToModuleMap[DevMovementMode]\r\
\r\
		-- computerModule is expected to be nil here only when developer has selected Scriptable\r\
		if (not computerModule) and DevMovementMode ~= Enum.DevComputerMovementMode.Scriptable then\r\
			warn(\"No character control module is associated with DevComputerMovementMode \", DevMovementMode)\r\
		end\r\
	end\r\
\r\
	if computerModule then\r\
		return computerModule, true\r\
	elseif DevMovementMode == Enum.DevComputerMovementMode.Scriptable then\r\
		-- Special case where nil is returned and we actually want to set self.activeController to nil for Scriptable\r\
		return nil, true\r\
	else\r\
		-- This case is for when computerModule is nil because of an error and no suitable control module could\r\
		-- be found.\r\
		return nil, false\r\
	end\r\
end\r\
\r\
-- Choose current Touch control module based on settings (user, dev)\r\
-- Returns module (possibly nil) and success code to differentiate returning nil due to error vs Scriptable\r\
function ControlModule:SelectTouchModule(): ({}?, boolean)\r\
	if not UserInputService.TouchEnabled then\r\
		return nil, false\r\
	end\r\
	local touchModule\r\
	local DevMovementMode = Players.LocalPlayer.DevTouchMovementMode\r\
	if DevMovementMode == Enum.DevTouchMovementMode.UserChoice then\r\
		touchModule = movementEnumToModuleMap[UserGameSettings.TouchMovementMode]\r\
	elseif DevMovementMode == Enum.DevTouchMovementMode.Scriptable then\r\
		return nil, true\r\
	else\r\
		touchModule = movementEnumToModuleMap[DevMovementMode]\r\
	end\r\
	return touchModule, true\r\
end\r\
\r\
local function getGamepadRightThumbstickPosition(): Vector3\r\
	local state = UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)\r\
	for _, input in pairs(state) do\r\
		if input.KeyCode == Enum.KeyCode.Thumbstick2 then\r\
			return input.Position\r\
		end\r\
	end\r\
	return Vector3.new(0,0,0)\r\
end\r\
\r\
function ControlModule:calculateRawMoveVector(humanoid: Humanoid, cameraRelativeMoveVector: Vector3): Vector3\r\
	local camera = Workspace.CurrentCamera\r\
	if not camera then\r\
		return cameraRelativeMoveVector\r\
	end\r\
	local cameraCFrame = camera.CFrame\r\
\r\
	if VRService.VREnabled and humanoid.RootPart then\r\
		local vrFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)\r\
		\r\
		vrFrame = self:GetEstimatedVRTorsoFrame()\r\
					\r\
		-- movement relative to VR frustum\r\
		local cameraDelta = camera.Focus.Position - cameraCFrame.Position\r\
		if cameraDelta.Magnitude < 3 then -- \"nearly\" first person\r\
			cameraCFrame = cameraCFrame * vrFrame\r\
		else\r\
			cameraCFrame = camera.CFrame * (vrFrame.Rotation + vrFrame.Position * camera.HeadScale)\r\
		end\r\
	end\r\
\r\
	if humanoid:GetState() == Enum.HumanoidStateType.Swimming then	\r\
		if VRService.VREnabled then\r\
			cameraRelativeMoveVector = Vector3.new(cameraRelativeMoveVector.X, 0, cameraRelativeMoveVector.Z)\r\
			if cameraRelativeMoveVector.Magnitude < 0.01 then\r\
				return Vector3.zero\r\
			end\r\
\r\
			local pitch = -getGamepadRightThumbstickPosition().Y * math.rad(80)\r\
			local yawAngle = math.atan2(-cameraRelativeMoveVector.X, -cameraRelativeMoveVector.Z)\r\
			local _, cameraYaw, _ = cameraCFrame:ToEulerAnglesYXZ()\r\
			yawAngle += cameraYaw\r\
			local movementCFrame = CFrame.fromEulerAnglesYXZ(pitch, yawAngle, 0)\r\
			return movementCFrame.LookVector\r\
		else\r\
			return cameraCFrame:VectorToWorldSpace(cameraRelativeMoveVector)\r\
		end\r\
	end\r\
\r\
	local c, s\r\
	local _, _, _, R00, R01, R02, _, _, R12, _, _, R22 = cameraCFrame:GetComponents()\r\
	if R12 < 1 and R12 > -1 then\r\
		-- X and Z components from back vector.\r\
		c = R22\r\
		s = R02\r\
	else\r\
		-- In this case the camera is looking straight up or straight down.\r\
		-- Use X components from right and up vectors.\r\
		c = R00\r\
		s = -R01*math.sign(R12)\r\
	end\r\
	local norm = math.sqrt(c*c + s*s)\r\
	return Vector3.new(\r\
		(c*cameraRelativeMoveVector.X + s*cameraRelativeMoveVector.Z)/norm,\r\
		0,\r\
		(c*cameraRelativeMoveVector.Z - s*cameraRelativeMoveVector.X)/norm\r\
	)\r\
end\r\
\r\
function ControlModule:OnRenderStepped(dt)\r\
	if self.activeController and self.activeController.enabled and self.humanoid then\r\
		-- Give the controller a chance to adjust its state\r\
		self.activeController:OnRenderStepped(dt)\r\
\r\
		-- Now retrieve info from the controller\r\
		local moveVector = self.activeController:GetMoveVector()\r\
		local cameraRelative = self.activeController:IsMoveVectorCameraRelative()\r\
\r\
		local clickToMoveController = self:GetClickToMoveController()\r\
		if self.activeController ~= clickToMoveController then\r\
			if moveVector.magnitude > 0 then\r\
				-- Clean up any developer started MoveTo path\r\
				clickToMoveController:CleanupPath()\r\
			else\r\
				-- Get move vector for developer started MoveTo\r\
				clickToMoveController:OnRenderStepped(dt)\r\
				moveVector = clickToMoveController:GetMoveVector()\r\
				cameraRelative = clickToMoveController:IsMoveVectorCameraRelative()\r\
			end\r\
		end\r\
\r\
		-- Are we driving a vehicle ?\r\
		local vehicleConsumedInput = false\r\
		if self.vehicleController then\r\
			moveVector, vehicleConsumedInput = self.vehicleController:Update(moveVector, cameraRelative, self.activeControlModule==Gamepad)\r\
		end\r\
\r\
		-- If not, move the player\r\
		-- Verification of vehicleConsumedInput is commented out to preserve legacy behavior,\r\
		-- in case some game relies on Humanoid.MoveDirection still being set while in a VehicleSeat\r\
		--if not vehicleConsumedInput then\r\
		if cameraRelative then\r\
			moveVector = self:calculateRawMoveVector(self.humanoid, moveVector)\r\
		end\r\
		self.moveFunction(Players.LocalPlayer, moveVector, false)\r\
		--end\r\
\r\
		-- And make them jump if needed\r\
		self.humanoid.Jump = self.activeController:GetIsJumping() or (self.touchJumpController and self.touchJumpController:GetIsJumping())\r\
	end\r\
end\r\
\r\
function ControlModule:OnHumanoidSeated(active: boolean, currentSeatPart: BasePart)\r\
	if active then\r\
		if currentSeatPart and currentSeatPart:IsA(\"VehicleSeat\") then\r\
			if not self.vehicleController then\r\
				self.vehicleController = self.vehicleController.new(CONTROL_ACTION_PRIORITY)\r\
			end\r\
			self.vehicleController:Enable(true, currentSeatPart)\r\
		end\r\
	else\r\
		if self.vehicleController then\r\
			self.vehicleController:Enable(false, currentSeatPart)\r\
		end\r\
	end\r\
end\r\
\r\
function ControlModule:OnCharacterAdded(char)\r\
	self.humanoid = char:FindFirstChildOfClass(\"Humanoid\")\r\
	while not self.humanoid do\r\
		char.ChildAdded:wait()\r\
		self.humanoid = char:FindFirstChildOfClass(\"Humanoid\")\r\
	end\r\
\r\
	self:UpdateTouchGuiVisibility()\r\
\r\
	if self.humanoidSeatedConn then\r\
		self.humanoidSeatedConn:Disconnect()\r\
		self.humanoidSeatedConn = nil\r\
	end\r\
	self.humanoidSeatedConn = self.humanoid.Seated:Connect(function(active, currentSeatPart)\r\
		self:OnHumanoidSeated(active, currentSeatPart)\r\
	end)\r\
end\r\
\r\
function ControlModule:OnCharacterRemoving(char)\r\
	self.humanoid = nil\r\
\r\
	self:UpdateTouchGuiVisibility()\r\
end\r\
\r\
function ControlModule:UpdateTouchGuiVisibility()\r\
	if self.touchGui then\r\
		local doShow = self.humanoid and GuiService.TouchControlsEnabled\r\
		self.touchGui.Enabled = not not doShow -- convert to bool\r\
	end\r\
end\r\
\r\
-- Helper function to lazily instantiate a controller if it does not yet exist,\r\
-- disable the active controller if it is different from the on being switched to,\r\
-- and then enable the requested controller. The argument to this function must be\r\
-- a reference to one of the control modules, i.e. Keyboard, Gamepad, etc.\r\
\r\
-- This function should handle all controller enabling and disabling without relying on\r\
-- ControlModule:Enable() and Disable()\r\
function ControlModule:SwitchToController(controlModule)\r\
	-- controlModule is invalid, just disable current controller\r\
	if not controlModule then\r\
		if self.activeController then\r\
			self.activeController:Enable(false)\r\
		end\r\
		self.activeController = nil\r\
		self.activeControlModule = nil\r\
		return\r\
	end\r\
\r\
	-- first time switching to this control module, should instantiate it\r\
	if not self.controllers[controlModule] then\r\
		self.controllers[controlModule] = controlModule.new(CONTROL_ACTION_PRIORITY)\r\
	end\r\
\r\
	-- switch to the new controlModule\r\
	if self.activeController ~= self.controllers[controlModule] then\r\
		if self.activeController then\r\
			self.activeController:Enable(false)\r\
		end\r\
		self.activeController = self.controllers[controlModule]\r\
		self.activeControlModule = controlModule -- Only used to check if controller switch is necessary\r\
\r\
		if self.touchControlFrame and (self.activeControlModule == ClickToMove\r\
			or self.activeControlModule == TouchThumbstick\r\
			or self.activeControlModule == DynamicThumbstick) then\r\
			if not self.controllers[TouchJump] then\r\
				self.controllers[TouchJump] = TouchJump.new()\r\
			end\r\
			self.touchJumpController = self.controllers[TouchJump]\r\
			self.touchJumpController:Enable(true, self.touchControlFrame)\r\
		else\r\
			if self.touchJumpController then\r\
				self.touchJumpController:Enable(false)\r\
			end\r\
		end\r\
\r\
		self:UpdateActiveControlModuleEnabled()\r\
	end\r\
end\r\
\r\
function ControlModule:OnLastInputTypeChanged(newLastInputType)\r\
	if lastInputType == newLastInputType then\r\
		warn(\"LastInputType Change listener called with current type.\")\r\
	end\r\
	lastInputType = newLastInputType\r\
\r\
	if lastInputType == Enum.UserInputType.Touch then\r\
		-- TODO: Check if touch module already active\r\
		local touchModule, success = self:SelectTouchModule()\r\
		if success then\r\
			while not self.touchControlFrame do\r\
				wait()\r\
			end\r\
			self:SwitchToController(touchModule)\r\
		end\r\
	elseif computerInputTypeToModuleMap[lastInputType] ~= nil then\r\
		local computerModule = self:SelectComputerMovementModule()\r\
		if computerModule then\r\
			self:SwitchToController(computerModule)\r\
		end\r\
	end\r\
\r\
	self:UpdateTouchGuiVisibility()\r\
end\r\
\r\
-- Called when any relevant values of GameSettings or LocalPlayer change, forcing re-evalulation of\r\
-- current control scheme\r\
function ControlModule:OnComputerMovementModeChange()\r\
	local controlModule, success =  self:SelectComputerMovementModule()\r\
	if success then\r\
		self:SwitchToController(controlModule)\r\
	end\r\
end\r\
\r\
function ControlModule:OnTouchMovementModeChange()\r\
	local touchModule, success = self:SelectTouchModule()\r\
	if success then\r\
		while not self.touchControlFrame do\r\
			wait()\r\
		end\r\
		self:SwitchToController(touchModule)\r\
	end\r\
end\r\
\r\
function ControlModule:CreateTouchGuiContainer()\r\
	if self.touchGui then self.touchGui:Destroy() end\r\
\r\
	-- Container for all touch device guis\r\
	self.touchGui = Instance.new(\"ScreenGui\")\r\
	self.touchGui.Name = \"TouchGui\"\r\
	self.touchGui.ResetOnSpawn = false\r\
	self.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling\r\
	self:UpdateTouchGuiVisibility()\r\
\r\
	if FFlagUserDynamicThumbstickSafeAreaUpdate then\r\
		self.touchGui.ClipToDeviceSafeArea = false;\r\
	end\r\
\r\
	self.touchControlFrame = Instance.new(\"Frame\")\r\
	self.touchControlFrame.Name = \"TouchControlFrame\"\r\
	self.touchControlFrame.Size = UDim2.new(1, 0, 1, 0)\r\
	self.touchControlFrame.BackgroundTransparency = 1\r\
	self.touchControlFrame.Parent = self.touchGui\r\
\r\
	self.touchGui.Parent = self.playerGui\r\
end\r\
\r\
function ControlModule:GetClickToMoveController()\r\
	if not self.controllers[ClickToMove] then\r\
		self.controllers[ClickToMove] = ClickToMove.new(CONTROL_ACTION_PRIORITY)\r\
	end\r\
	return self.controllers[ClickToMove]\r\
end\r\
\r\
return ControlModule.new()\r\
" end)
I[243] = Instance.new("ModuleScript")
I[243].Name = "VehicleController"
set(I[243], "Source", "")
pcall(function() I[243].Source ..= "--!nonstrict\r\
--[[\r\
	// FileName: VehicleControl\r\
	// Version 1.0\r\
	// Written by: jmargh\r\
	// Description: Implements in-game vehicle controls for all input devices\r\
\r\
	// NOTE: This works for basic vehicles (single vehicle seat). If you use custom VehicleSeat code,\r\
	// multiple VehicleSeats or your own implementation of a VehicleSeat this will not work.\r\
--]]\r\
local ContextActionService = game:GetService(\"ContextActionService\")\r\
\r\
--[[ Constants ]]--\r\
-- Set this to true if you want to instead use the triggers for the throttle\r\
local useTriggersForThrottle = true\r\
-- Also set this to true if you want the thumbstick to not affect throttle, only triggers when a gamepad is conected\r\
local onlyTriggersForThrottle = false\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
\r\
local AUTO_PILOT_DEFAULT_MAX_STEERING_ANGLE = 35\r\
\r\
\r\
-- Note that VehicleController does not derive from BaseCharacterController, it is a special case\r\
local VehicleController = {}\r\
VehicleController.__index = VehicleController\r\
\r\
function VehicleController.new(CONTROL_ACTION_PRIORITY)\r\
	local self = setmetatable({}, VehicleController)\r\
\r\
	self.CONTROL_ACTION_PRIORITY = CONTROL_ACTION_PRIORITY\r\
\r\
	self.enabled = false\r\
	self.vehicleSeat = nil\r\
	self.throttle = 0\r\
	self.steer = 0\r\
\r\
	self.acceleration = 0\r\
	self.decceleration = 0\r\
	self.turningRight = 0\r\
	self.turningLeft = 0\r\
\r\
	self.vehicleMoveVector = ZERO_VECTOR3\r\
\r\
	self.autoPilot = {}\r\
	self.autoPilot.MaxSpeed = 0\r\
	self.autoPilot.MaxSteeringAngle = 0\r\
\r\
	return self\r\
end\r\
\r\
function VehicleController:BindContextActions()\r\
	if useTriggersForThrottle then\r\
		ContextActionService:BindActionAtPriority(\"throttleAccel\", (function(actionName, inputState, inputObject)\r\
			self:OnThrottleAccel(actionName, inputState, inputObject)\r\
			return Enum.ContextActionResult.Pass\r\
		end), false, self.CONTROL_ACTION_PRIORITY, Enum.KeyCode.ButtonR2)\r\
		ContextActionService:BindActionAtPriority(\"throttleDeccel\", (function(actionName, inputState, inputObject)\r\
			self:OnThrottleDeccel(actionName, inputState, inputObject)\r\
			return Enum.ContextActionResult.Pass\r\
		end), false, self.CONTROL_ACTION_PRIORITY, Enum.KeyCode.ButtonL2)\r\
	end\r\
	ContextActionService:BindActionAtPriority(\"arrowSteerRight\", (function(actionName, inputState, inputObject)\r\
		self:OnSteerRight(actionName, inputState, inputObject)\r\
		return Enum.ContextActionResult.Pass\r\
	end), false, self.CONTROL_ACTION_PRIORITY, Enum.KeyCode.Right)\r\
	ContextActionService:BindActionAtPriority(\"arrowSteerLeft\", (function(actionName, inputState, inputObject)\r\
		self:OnSteerLeft(actionName, inputState, inputObject)\r\
		return Enum.ContextActionResult.Pass\r\
	end), false, self.CONTROL_ACTION_PRIORITY, Enum.KeyCode.Left)\r\
end\r\
\r\
function VehicleController:Enable(enable: boolean, vehicleSeat: VehicleSeat)\r\
	if enable == self.enabled and vehicleSeat == self.vehicleSeat then\r\
		return\r\
	end\r\
\r\
	self.enabled = enable\r\
	self.vehicleMoveVector = ZERO_VECTOR3\r\
\r\
	if enable then\r\
		if vehicleSeat then\r\
			self.vehicleSeat = vehicleSeat\r\
\r\
			self:SetupAutoPilot()\r\
			self:BindContextActions()\r\
		end\r\
	else\r\
		if useTriggersForThrottle then\r\
			ContextActionService:UnbindAction(\"throttleAccel\")\r\
			ContextActionService:UnbindAction(\"throttleDeccel\")\r\
		end\r\
		ContextActionService:UnbindAction(\"arrowSteerRight\")\r\
		ContextActionService:UnbindAction(\"arrowSteerLeft\")\r\
		self.vehicleSeat = nil\r\
	end\r\
end\r\
\r\
function VehicleController:OnThrottleAccel(actionName, inputState, inputObject)\r\
	if inputState == Enum.UserInputState.End or inputState == Enum.UserInputState.Cancel then\r\
		self.acceleration = 0\r\
	else\r\
		self.acceleration = -1\r\
	end\r\
	self.throttle = self.acceleration + self.decceleration\r\
end\r\
\r\
function VehicleController:OnThrottleDeccel(actionName, inputState, inputObject)\r\
	if inputState == Enum.UserInputState.End or inputState == Enum.UserInputState.Cancel then\r\
		self.decceleration = 0\r\
	else\r\
		self.decceleration = 1\r\
	end\r\
	self.throttle = self.acceleration + self.decceleration\r\
end\r\
\r\
function VehicleController:OnSteerRight(actionName, inputState, inputObject)\r\
	if inputState == Enum.UserInputState.End or inputState == Enum.UserInputState.Cancel then\r\
		self.turningRight = 0\r\
	else\r\
		self.turningRight = 1\r\
	end\r\
	self.steer = self.turningRight + self.turningLeft\r\
end\r\
\r\
function VehicleController:OnSteerLeft(actionName, inputState, inputObject)\r\
	if inputState == Enum.UserInputState.End or inputState == Enum.UserInputState.Cancel then\r\
		self.turningLeft = 0\r\
	else\r\
		self.turningLeft = -1\r\
	end\r\
	self.steer = self.turningRight + self.turningLeft\r\
end\r\
\r\
-- Call this from a function bound to Renderstep with Input Priority\r\
function VehicleController:Update(moveVector: Vector3, cameraRelative: boolean, usingGamepad: boolean)\r\
	if self.vehicleSeat then\r\
		if cameraRelative then\r\
			-- This is the default steering mode\r\
			moveVector = moveVector + Vector3.new(self.steer, 0, self.throttle)\r\
			if usingGamepad and onlyTriggersForThrottle and useTriggersForThrottle then\r\
				self.vehicleSeat.ThrottleFloat = -self.throttle\r\
			else\r\
				self.vehicleSeat.ThrottleFloat = -moveVector.Z\r\
			end\r\
			self.vehicleSeat.SteerFloat = moveVector.X\r\
\r\
			return moveVector, true\r\
		else\r\
			-- This is the path following mode\r\
			local localMoveVector = self.vehicleSeat.Occupant.RootPart.CFrame:VectorToObjectSpace(moveVector)\r\
\r\
			self.vehicleSeat.ThrottleFloat = self:ComputeThrottle(localMoveVector)\r\
			self.vehicleSeat.SteerFloat = self:ComputeSteer(localMoveVector)\r\
\r\
			return ZERO_VECTOR3, true\r\
		end\r\
	end\r\
	return moveVector, false\r\
end\r\
\r\
function VehicleController:ComputeThrottle(localMoveVector)\r\
	if localMoveVector ~= ZERO_VECTOR3 then\r\
		local throttle = -localMoveVector.Z\r\
		return throttle\r\
	else\r\
		return 0.0\r\
	end\r\
end\r\
\r\
function VehicleController:ComputeSteer(localMoveVector)\r\
	if localMoveVector ~= ZERO_VECTOR3 then\r\
		local steerAngle = -math.atan2(-localMoveVector.x, -localMoveVector.z) * (180 / math.pi)\r\
		return steerAngle / self.autoPilot.MaxSteeringAngle\r\
	else\r\
		return 0.0\r\
	end\r\
end\r\
\r\
function VehicleController:SetupAutoPilot()\r\
	-- Setup default\r\
	self.autoPilot.MaxSpeed = self.vehicleSeat.MaxSpeed\r\
	self.autoPilot.MaxSteeringAngle = AUTO_PILOT_DEFAULT_MAX_STEERING_ANGLE\r\
\r\
	-- VehicleSeat should have a MaxSteeringAngle as well.\r\
	-- Or we could look for a child \"AutoPilotConfigModule\" to find these values\r\
	-- Or allow developer to set them through the API as like the CLickToMove customization API\r\
end\r\
\r\
return VehicleController\r\
" end)
I[244] = Instance.new("ModuleScript")
I[244].Name = "PathDisplay"
set(I[244], "Source", "")
pcall(function() I[244].Source ..= "--!nonstrict\r\
\r\
\r\
local PathDisplay = {}\r\
PathDisplay.spacing = 8\r\
PathDisplay.image = \"rbxasset://textures/Cursors/Gamepad/Pointer.png\"\r\
PathDisplay.imageSize = Vector2.new(2, 2)\r\
\r\
local currentPoints = {}\r\
local renderedPoints = {}\r\
\r\
local pointModel = Instance.new(\"Model\")\r\
pointModel.Name = \"PathDisplayPoints\"\r\
\r\
local adorneePart = Instance.new(\"Part\")\r\
adorneePart.Anchored = true\r\
adorneePart.CanCollide = false\r\
adorneePart.Transparency = 1\r\
adorneePart.Name = \"PathDisplayAdornee\"\r\
adorneePart.CFrame = CFrame.new(0, 0, 0)\r\
adorneePart.Parent = pointModel\r\
\r\
local pointPool = {}\r\
local poolTop = 30\r\
for i = 1, poolTop do\r\
	local point = Instance.new(\"ImageHandleAdornment\")\r\
	point.Archivable = false\r\
	point.Adornee = adorneePart\r\
	point.Image = PathDisplay.image\r\
	point.Size = PathDisplay.imageSize\r\
	pointPool[i] = point\r\
end\r\
\r\
local function retrieveFromPool(): ImageHandleAdornment?\r\
	local point = pointPool[1]\r\
	if not point then\r\
		return nil\r\
	end\r\
\r\
	pointPool[1], pointPool[poolTop] = pointPool[poolTop], nil\r\
	poolTop = poolTop - 1\r\
	return point\r\
end\r\
\r\
local function returnToPool(point: ImageHandleAdornment)\r\
	poolTop = poolTop + 1\r\
	pointPool[poolTop] = point\r\
end\r\
\r\
local function renderPoint(point: Vector3, isLast): ImageHandleAdornment?\r\
	if poolTop == 0 then\r\
		return nil\r\
	end\r\
\r\
	local rayDown = Ray.new(point + Vector3.new(0, 2, 0), Vector3.new(0, -8, 0))\r\
	local hitPart, hitPoint, hitNormal = workspace:FindPartOnRayWithIgnoreList(rayDown, { (game.Players.LocalPlayer :: Player).Character :: Model, workspace.CurrentCamera :: Camera })\r\
	if not hitPart then\r\
		return nil\r\
	end\r\
\r\
	local pointCFrame = CFrame.new(hitPoint, hitPoint + hitNormal)\r\
\r\
	local point = retrieveFromPool()\r\
	point.CFrame = pointCFrame\r\
	point.Parent = pointModel\r\
	return point\r\
end\r\
\r\
function PathDisplay.setCurrentPoints(points)\r\
	if typeof(points) == 'table' then\r\
		currentPoints = points\r\
	else\r\
		currentPoints = {}\r\
	end\r\
end\r\
\r\
function PathDisplay.clearRenderedPath()\r\
	for _, oldPoint in ipairs(renderedPoints) do\r\
		oldPoint.Parent = nil\r\
		returnToPool(oldPoint)\r\
	end\r\
	renderedPoints = {}\r\
	pointModel.Parent = nil\r\
end\r\
\r\
function PathDisplay.renderPath()\r\
	PathDisplay.clearRenderedPath()\r\
	if not currentPoints or #currentPoints == 0 then\r\
		return\r\
	end\r\
\r\
	local currentIdx = #currentPoints\r\
	local lastPos = currentPoints[currentIdx]\r\
	local distanceBudget = 0\r\
\r\
	renderedPoints[1] = renderPoint(lastPos, true)\r\
	if not renderedPoints[1] then\r\
		return\r\
	end\r\
\r\
	while true do\r\
		local currentPoint = currentPoints[currentIdx]\r\
		local nextPoint = currentPoints[currentIdx - 1]\r\
\r\
		if currentIdx < 2 then\r\
			break\r\
		else\r\
\r\
			local toNextPoint = nextPoint - currentPoint\r\
			local distToNextPoint = toNextPoint.magnitude\r\
\r\
			if distanceBudget > distToNextPoint then\r\
				distanceBudget = distanceBudget - distToNextPoint\r\
				currentIdx = currentIdx - 1\r\
			else\r\
				local dirToNextPoint = toNextPoint.unit\r\
				local pointPos = currentPoint + (dirToNextPoint * distanceBudget)\r\
				local point = renderPoint(pointPos, false)\r\
\r\
				if point then\r\
					renderedPoints[#renderedPoints + 1] = point\r\
				end\r\
\r\
				distanceBudget = distanceBudget + PathDisplay.spacing\r\
			end\r\
		end\r\
	end\r\
\r\
	pointModel.Parent = workspace.CurrentCamera\r\
end\r\
\r\
return PathDisplay\r\
" end)
I[245] = Instance.new("ModuleScript")
I[245].Name = "BaseCharacterController"
set(I[245], "Source", "")
pcall(function() I[245].Source ..= "--[[\r\
	BaseCharacterController - Abstract base class for character controllers, not intended to be\r\
	directly instantiated.\r\
\r\
	2018 PlayerScripts Update - AllYourBlox\r\
--]]\r\
\r\
local ZERO_VECTOR3: Vector3 = Vector3.new(0,0,0)\r\
\r\
--[[ The Module ]]--\r\
local BaseCharacterController = {}\r\
BaseCharacterController.__index = BaseCharacterController\r\
\r\
function BaseCharacterController.new()\r\
	local self = setmetatable({}, BaseCharacterController)\r\
	self.enabled = false\r\
	self.moveVector = ZERO_VECTOR3\r\
	self.moveVectorIsCameraRelative = true\r\
	self.isJumping = false\r\
	return self\r\
end\r\
\r\
function BaseCharacterController:OnRenderStepped(dt: number)\r\
	-- By default, nothing to do\r\
end\r\
\r\
function BaseCharacterController:GetMoveVector(): Vector3\r\
	return self.moveVector\r\
end\r\
\r\
function BaseCharacterController:IsMoveVectorCameraRelative(): boolean\r\
	return self.moveVectorIsCameraRelative\r\
end\r\
\r\
function BaseCharacterController:GetIsJumping(): boolean\r\
	return self.isJumping\r\
end\r\
\r\
-- Override in derived classes to set self.enabled and return boolean indicating\r\
-- whether Enable/Disable was successful. Return true if controller is already in the requested state.\r\
function BaseCharacterController:Enable(enable: boolean): boolean\r\
	error(\"BaseCharacterController:Enable must be overridden in derived classes and should not be called.\")\r\
	return false\r\
end\r\
\r\
return BaseCharacterController\r\
" end)
I[246] = Instance.new("ModuleScript")
I[246].Name = "Gamepad"
set(I[246], "Source", "")
pcall(function() I[246].Source ..= "--!nonstrict\r\
--[[\r\
	Gamepad Character Control - This module handles controlling your avatar using a game console-style controller\r\
\r\
	2018 PlayerScripts Update - AllYourBlox\r\
--]]\r\
\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local ContextActionService = game:GetService(\"ContextActionService\")\r\
\r\
--[[ Constants ]]--\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
local NONE = Enum.UserInputType.None\r\
local thumbstickDeadzone = 0.2\r\
\r\
--[[ The Module ]]--\r\
local BaseCharacterController = require(script.Parent:WaitForChild(\"BaseCharacterController\"))\r\
local Gamepad = setmetatable({}, BaseCharacterController)\r\
Gamepad.__index = Gamepad\r\
\r\
function Gamepad.new(CONTROL_ACTION_PRIORITY)\r\
	local self = setmetatable(BaseCharacterController.new() :: any, Gamepad)\r\
\r\
	self.CONTROL_ACTION_PRIORITY = CONTROL_ACTION_PRIORITY\r\
\r\
	self.forwardValue  = 0\r\
	self.backwardValue = 0\r\
	self.leftValue = 0\r\
	self.rightValue = 0\r\
\r\
	self.activeGamepad = NONE	-- Enum.UserInputType.Gamepad1, 2, 3...\r\
	self.gamepadConnectedConn = nil\r\
	self.gamepadDisconnectedConn = nil\r\
	return self\r\
end\r\
\r\
function Gamepad:Enable(enable: boolean): boolean\r\
	if not UserInputService.GamepadEnabled then\r\
		return false\r\
	end\r\
\r\
	if enable == self.enabled then\r\
		-- Module is already in the state being requested. True is returned here since the module will be in the state\r\
		-- expected by the code that follows the Enable() call. This makes more sense than returning false to indicate\r\
		-- no action was necessary. False indicates failure to be in requested/expected state.\r\
		return true\r\
	end\r\
\r\
	self.forwardValue  = 0\r\
	self.backwardValue = 0\r\
	self.leftValue = 0\r\
	self.rightValue = 0\r\
	self.moveVector = ZERO_VECTOR3\r\
	self.isJumping = false\r\
\r\
	if enable then\r\
		self.activeGamepad = self:GetHighestPriorityGamepad()\r\
		if self.activeGamepad ~= NONE then\r\
			self:BindContextActions()\r\
			self:ConnectGamepadConnectionListeners()\r\
		else\r\
			-- No connected gamepads, failure to enable\r\
			return false\r\
		end\r\
	else\r\
		self:UnbindContextActions()\r\
		self:DisconnectGamepadConnectionListeners()\r\
		self.activeGamepad = NONE\r\
	end\r\
\r\
	self.enabled = enable\r\
	return true\r\
end\r\
\r\
-- This function selects the lowest number gamepad from the currently-connected gamepad\r\
-- and sets it as the active gamepad\r\
function Gamepad:GetHighestPriorityGamepad()\r\
	local connectedGamepads = UserInputService:GetConnectedGamepads()\r\
	local bestGamepad = NONE -- Note that this value is higher than all valid gamepad values\r\
	for _, gamepad in pairs(connectedGamepads) do\r\
		if gamepad.Value < bestGamepad.Value then\r\
			bestGamepad = gamepad\r\
		end\r\
	end\r\
	return bestGamepad\r\
end\r\
\r\
function Gamepad:BindContextActions()\r\
\r\
	if self.activeGamepad == NONE then\r\
		-- There must be an active gamepad to set up bindings\r\
		return false\r\
	end\r\
\r\
	local handleJumpAction = function(actionName, inputState, inputObject)\r\
		self.isJumping = (inputState == Enum.UserInputState.Begin)\r\
		return Enum.ContextActionResult.Sink\r\
	end\r\
\r\
	local handleThumbstickInput = function(actionName, inputState, inputObject)\r\
\r\
		if inputState == Enum.UserInputState.Cancel then\r\
			self.moveVector = ZERO_VECTOR3\r\
			return Enum.ContextActionResult.Sink\r\
		end\r\
\r\
		if self.activeGamepad ~= inputObject.UserInputType then\r\
			return Enum.ContextActionResult.Pass\r\
		end\r\
		if inputObject.KeyCode ~= Enum.KeyCode.Thumbstick1 then return end\r\
\r\
		if inputObject.Position.magnitude > thumbstickDeadzone then\r\
			self.moveVector  =  Vector3.new(inputObject.Position.X, 0, -inputObject.Position.Y)\r\
		else\r\
			self.moveVector = ZERO_VECTOR3\r\
		end\r\
		return Enum.ContextActionResult.Sink\r\
	end\r\
\r\
	ContextActionService:BindActivate(self.activeGamepad, Enum.KeyCode.ButtonR2)\r\
	ContextActionService:BindActionAtPriority(\"jumpAction\", handleJumpAction, false,\r\
		self.CONTROL_ACTION_PRIORITY, Enum.KeyCode.ButtonA)\r\
	ContextActionService:BindActionAtPriority(\"moveThumbstick\", handleThumbstickInput, false,\r\
		self.CONTROL_ACTION_PRIORITY, Enum.KeyCode.Thumbstick1)\r\
\r\
	return true\r\
end\r\
\r\
function Gamepad:UnbindContextActions()\r\
	if self.activeGamepad ~= NONE then\r\
		ContextActionService:UnbindActivate(self.activeGamepad, Enum.KeyCode.ButtonR2)\r\
	end\r\
	ContextActionService:UnbindAction(\"moveThumbstick\")\r\
	ContextActionService:UnbindAction(\"jumpAction\")\r\
end\r\
\r\
function Gamepad:OnNewGamepadConnected()\r\
	-- A new gamepad has been connected.\r\
	local bestGamepad: Enum.UserInputType = self:GetHighestPriorityGamepad()\r\
\r\
	if bestGamepad == self.activeGamepad then\r\
		-- A new gamepad was connected, but our active gamepad is not changing\r\
		return\r\
	end\r\
\r\
	if bestGamepad == NONE then\r\
		-- There should be an active gamepad when GamepadConnected fires, so this should not\r\
		-- normally be hit. If there is no active gamepad, unbind actions but leave\r\
		-- the module enabled and continue to listen for a new gamepad connection.\r\
		warn(\"Gamepad:OnNewGamepadConnected found no connected gamepads\")\r\
		self:UnbindContextActions()\r\
		return\r\
	end\r\
\r\
	if self.activeGamepad ~= NONE then\r\
		-- Switching from one active gamepad to another\r\
		self:UnbindContextActions()\r\
	end\r\
\r\
	self.activeGamepad = bestGamepad\r\
	self:BindContextActions()\r\
end\r\
\r\
function Gamepad:OnCurrentGamepadDisconnected()\r\
	if self.activeGamepad ~= NONE then\r\
		ContextActionService:UnbindActivate(self.activeGamepad, Enum.KeyCode.ButtonR2)\r\
	end\r\
\r\
	local bestGamepad = self:GetHighestPriorityGamepad()\r\
\r\
	if self.activeGamepad ~= NONE and bestGamepad == self.activeGamepad then\r\
		warn(\"Gamepad:OnCurrentGamepadDisconnected found the supposedly disconnected gamepad in connectedGamepads.\")\r\
		self:UnbindContextActions()\r\
		self.activeGamepad = NONE\r\
		return\r\
	end\r\
\r\
	if bestGamepad == NONE then\r\
		-- No active gamepad, unbinding actions but leaving gamepad connection listener active\r\
		self:UnbindContextActions()\r\
		self.activeGamepad = NONE\r\
	else\r\
		-- Set new gamepad as active and bind to tool activation\r\
		self.activeGamepad = bestGamepad\r\
		ContextActionService:BindActivate(self.activeGamepad, Enum.KeyCode.ButtonR2)\r\
	end\r\
end\r\
\r\
function Gamepad:ConnectGamepadConnectionListeners()\r\
	self.gamepadConnectedConn = UserInputService.GamepadConnected:Connect(function(gamepadEnum)\r\
		self:OnNewGamepadConnected()\r\
	end)\r\
\r\
	self.gamepadDisconnectedConn = UserInputService.GamepadDisconnected:Connect(function(gamepadEnum)\r\
		if self.activeGamepad == gamepadEnum then\r\
			self:OnCurrentGamepadDisconnected()\r\
		end\r\
	end)\r\
\r\
end\r\
\r\
function Gamepad:DisconnectGamepadConnectionListeners()\r\
	if self.gamepadConnectedConn then\r\
		self.gamepadConnectedConn:Disconnect()\r\
		self.gamepadConnectedConn = nil\r\
	end\r\
\r\
	if self.gamepadDisconnectedConn then\r\
		self.gamepadDisconnectedConn:Disconnect()\r\
		self.gamepadDisconnectedConn = nil\r\
	end\r\
end\r\
\r\
return Gamepad\r\
" end)
I[247] = Instance.new("ModuleScript")
I[247].Name = "DynamicThumbstick"
set(I[247], "Source", "")
pcall(function() I[247].Source ..= "--!nonstrict\r\
--[[ Constants ]]--\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
local TOUCH_CONTROLS_SHEET = \"rbxasset://textures/ui/Input/TouchControlsSheetV2.png\"\r\
\r\
local DYNAMIC_THUMBSTICK_ACTION_NAME = \"DynamicThumbstickAction\"\r\
local DYNAMIC_THUMBSTICK_ACTION_PRIORITY = Enum.ContextActionPriority.High.Value\r\
\r\
local MIDDLE_TRANSPARENCIES = {\r\
	1 - 0.89,\r\
	1 - 0.70,\r\
	1 - 0.60,\r\
	1 - 0.50,\r\
	1 - 0.40,\r\
	1 - 0.30,\r\
	1 - 0.25\r\
}\r\
local NUM_MIDDLE_IMAGES = #MIDDLE_TRANSPARENCIES\r\
\r\
local FADE_IN_OUT_BACKGROUND = true\r\
local FADE_IN_OUT_MAX_ALPHA = 0.35\r\
\r\
local SAFE_AREA_INSET_MAX = 100\r\
\r\
local FADE_IN_OUT_HALF_DURATION_DEFAULT = 0.3\r\
local FADE_IN_OUT_BALANCE_DEFAULT = 0.5\r\
local ThumbstickFadeTweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)\r\
\r\
local Players = game:GetService(\"Players\")\r\
local GuiService = game:GetService(\"GuiService\")\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local ContextActionService = game:GetService(\"ContextActionService\")\r\
local RunService = game:GetService(\"RunService\")\r\
local TweenService = game:GetService(\"TweenService\")\r\
\r\
local FFlagUserDynamicThumbstickMoveOverButtons do\r\
	local success, result = pcall(function()\r\
		return UserSettings():IsUserFeatureEnabled(\"UserDynamicThumbstickMoveOverButtons2\")\r\
	end)\r\
	FFlagUserDynamicThumbstickMoveOverButtons = success and result\r\
end\r\
\r\
local FFlagUserDynamicThumbstickSafeAreaUpdate do\r\
	local success, result = pcall(function()\r\
		return UserSettings():IsUserFeatureEnabled(\"UserDynamicThumbstickSafeAreaUpdate\")\r\
	end)\r\
	FFlagUserDynamicThumbstickSafeAreaUpdate = success and result\r\
end\r\
\r\
local LocalPlayer = Players.LocalPlayer\r\
if not LocalPlayer then\r\
	Players:GetPropertyChangedSignal(\"LocalPlayer\"):Wait()\r\
	LocalPlayer = Players.LocalPlayer\r\
end\r\
\r\
--[[ The Module ]]--\r\
local BaseCharacterController = require(script.Parent:WaitForChild(\"BaseCharacterController\"))\r\
local DynamicThumbstick = setmetatable({}, BaseCharacterController)\r\
DynamicThumbstick.__index = DynamicThumbstick\r\
\r\
function DynamicThumbstick.new()\r\
	local self = setmetatable(BaseCharacterController.new() :: any, DynamicThumbstick)\r\
\r\
	self.moveTouchObject = nil\r\
	self.moveTouchLockedIn = false\r\
	self.moveTouchFirstChanged = false\r\
	self.moveTouchStartPosition = nil\r\
\r\
	self.startImage = nil\r\
	self.endImage = nil\r\
	self.middleImages = {}\r\
\r\
	self.startImageFadeTween = nil\r\
	self.endImageFadeTween = nil\r\
	self.middleImageFadeTweens = {}\r\
\r\
	self.isFirstTouch = true\r\
\r\
	self.thumbstickFrame = nil\r\
\r\
	self.onRenderSteppedConn = nil\r\
\r\
	self.fadeInAndOutBalance = FADE_IN_OUT_BALANCE_DEFAULT\r\
	self.fadeInAndOutHalfDuration = FADE_IN_OUT_HALF_DURATION_DEFAULT\r\
	self.hasFadedBackgroundInPortrait = false\r\
	self.hasFadedBackgroundInLandscape = false\r\
\r\
	self.tweenInAlphaStart = nil\r\
	self.tweenOutAlphaStart = nil\r\
\r\
	return self\r\
end\r\
\r\
-- Note: Overrides base class GetIsJumping with get-and-clear behavior to do a single jump\r\
-- rather than sustained jumping. This is only to preserve the current behavior through the refactor.\r\
function DynamicThumbstick:GetIsJumping()\r\
	local wasJumping = self.isJumping\r\
	self.isJumping = false\r\
	return wasJumping\r\
end\r\
\r\
function DynamicThumbstick:Enable(enable: boolean?, uiParentFrame): boolean?\r\
	if enable == nil then return false end			-- If nil, return false (invalid argument)\r\
	enable = enable and true or false				-- Force anything non-nil to boolean before comparison\r\
	if self.enabled == enable then return true end	-- If no state change, return true indicating already in requested state\r\
\r\
	if enable then\r\
		-- Enable\r\
		if not self.thumbstickFrame then\r\
			self:Create(uiParentFrame)\r\
		end\r\
\r\
		self:BindContextActions()\r\
	else\r\
		if FFlagUserDynamicThumbstickMoveOverButtons then\r\
			self:UnbindContextActions()\r\
		else\r\
			ContextActionService:UnbindAction(DYNAMIC_THUMBSTICK_ACTION_NAME)\r\
		end\r\
\r\
		-- Disable\r\
		self:OnInputEnded() -- Cleanup\r\
	end\r\
\r\
	self.enabled = enable\r\
	self.thumbstickFrame.Visible = enable\r\
	return nil\r\
end\r\
\r\
-- Was called OnMoveTouchEnded in previous version\r\
function DynamicThumbstick:OnInputEnded()\r\
	self.moveTouchObject = nil\r\
	self.moveVector = ZERO_VECTOR3\r\
	self:FadeThumbstick(false)\r\
end\r\
\r\
function DynamicThumbstick:FadeThumbstick(visible: boolean?)\r\
	if not visible and self.moveTouchObject then\r\
		return\r\
	end\r\
	if self.isFirstTouch then return end\r\
\r\
	if self.startImageFadeTween then\r\
		self.startImageFadeTween:Cancel()\r\
	end\r\
	if self.endImageFadeTween then\r\
		self.endImageFadeTween:Cancel()\r\
	end\r\
	for i = 1, #self.middleImages do\r\
		if self.middleImageFadeTweens[i] then\r\
			self.middleImageFadeTweens[i]:Cancel()\r\
		end\r\
	end\r\
\r\
	if visible then\r\
		self.startImageFadeTween = TweenService:Create(self.startImage, ThumbstickFadeTweenInfo, { ImageTransparency = 0 })\r\
		self.startImageFadeTween:Play()\r\
\r\
		self.endImageFadeTween = TweenService:Create(self.endImage, ThumbstickFadeTweenInfo, { ImageTransparency = 0.2 })\r\
		self.endImageFadeTween:Play()\r\
\r\
		for i = 1, #self.middleImages do\r\
			self.middleImageFadeTweens[i] = TweenService:Create(self.middleImages[i], ThumbstickFadeTweenInfo, { ImageTransparency = MIDDLE_TRANSPARENCIES[i] })\r\
			self.middleImageFadeTweens[i]:Play()\r\
		end\r\
	else\r\
		self.startImageFadeTween = TweenService:Create(self.startImage, ThumbstickFadeTweenInfo, { ImageTransparency = 1 })\r\
		self.startImageFadeTween:Play()\r\
\r\
		self.endImageFadeTween = TweenService:Create(self.endImage, ThumbstickFadeTweenInfo, { ImageTransparency = 1 })\r\
		self.endImageFadeTween:Play()\r\
\r\
		for i = 1, #self.middleImages do\r\
			self.middleImageFadeTweens[i] = TweenService:Create(self.middleImages[i], ThumbstickFadeTweenInfo, { ImageTransparency = 1 })\r\
			self.middleImageFadeTweens[i]:Play()\r\
		end\r\
	end\r\
end\r\
\r\
function DynamicThumbstick:FadeThumbstickFrame(fadeDuration: number, fadeRatio: number)\r\
	self.fadeInAndOutHalfDuration = fadeDuration * 0.5\r\
	self.fadeInAndOutBalance = fadeRatio\r\
	self.tweenInAlphaStart = tick()\r\
end\r\
\r\
function DynamicThumbstick:InputInFrame(inputObject: InputObject)\r\
	local frameCornerTopLeft: Vector2 = self.thumbstickFrame.AbsolutePosition\r\
	local frameCornerBottomRight = frameCornerTopLeft + self.thumbstickFrame.AbsoluteSize\r\
	local inputPosition = inputObject.Position\r\
	if inputPosition.X >= frameCornerTopLeft.X and inputPosition.Y >= frameCornerTopLeft.Y then\r\
		if inputPosition.X <= frameCornerBottomRight.X and inputPosition.Y <= frameCornerBottomRight.Y then\r\
			return true\r\
		end\r\
	end\r\
	return false\r\
end\r\
\r\
function DynamicThumbstick:DoFadeInBackground()\r\
	local playerGui = LocalPlayer:FindFirstChildOfClass(\"PlayerGui\")\r\
	local hasFadedBackgroundInOrientation = false\r\
\r\
	-- only fade in/out the background once per orientation\r\
	if playerGui then\r\
		if playerGui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft or\r\
			playerGui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight then\r\
				hasFadedBackgroundInOrientation = self.hasFadedBackgroundInLandscape\r\
				self.hasFadedBackgroundInLandscape = true\r\
		elseif playerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait then\r\
				hasFadedBackgroundInOrientation = self.hasFadedBackgroundInPortrait\r\
				self.hasFadedBackgroundInPortrait = true\r\
		end\r\
	end\r\
\r\
	if not hasFadedBackgroundInOrientation then\r\
		self.fadeInAndOutHalfDuration = FADE_IN_OUT_HALF_DURATION_DEFAULT\r\
		self.fadeInAndOutBalance = FADE_IN_OUT_BALANCE_DEFAULT\r\
		self.tweenInAlphaStart = tick()\r\
	end\r\
end\r\
\r\
function DynamicThumbstick:DoMove(direction: Vector3)\r\
	local currentMoveVector: Vector3 = direction\r\
\r\
	-- Scaled Radial Dead Zone\r\
	local inputAxisMagnitude: number = currentMoveVector.Magnitude\r\
	if inputAxisMagnitude < self.radiusOfDeadZone then\r\
		currentMoveVector = ZERO_VECTOR3\r\
	else\r\
		currentMoveVector = currentMoveVector.Unit*(\r\
			1 - math.max(0, (self.radiusOfMaxSpeed - currentMoveVector.Magnitude)/self.radiusOfMaxSpeed)\r\
		)\r\
		currentMoveVector = Vector3.new(currentMoveVector.X, 0, currentMoveVector.Y)\r\
	end\r\
\r\
	self.moveVector = currentMoveVector\r\
end\r\
\r\
\r\
function DynamicThumbstick:LayoutMiddleImages(startPos: Vector3, endPos: Vector3)\r\
	local startDist = (self.thumbstickSize / 2) + self.middleSize\r\
	local vector = endPos - startPos\r\
	local distAvailable = vector.Magnitude - (self.thumbstickRingSize / 2) - self.middleSize\r\
	local direction = vector.Unit\r\
\r\
	local distNeeded = self.middleSpacing * NUM_MIDDLE_IMAGES\r\
	local spacing = self.middleSpacing\r\
\r\
	if distNeeded < distAvailable then\r\
		spacing = distAvailable / NUM_MIDDLE_IMAGES\r\
	end\r\
\r\
	for i = 1, NUM_MIDDLE_IMAGES do\r\
		local image = self.middleImages[i]\r\
		local distWithout = startDist + (spacing * (i - 2))\r\
		local currentDist = startDist + (spacing * (i - 1))\r\
\r\
		if distWithout < distAvailable then\r\
			local pos = endPos - direction * currentDist\r\
			local exposedFraction = math.clamp(1 - ((currentDist - distAvailable) / spacing), 0, 1)\r\
\r\
			image.Visible = true\r\
			image.Position = UDim2.new(0, pos.X, 0, pos.Y)\r\
			image.Size = UDim2.new(0, self.middleSize * exposedFraction, 0, self.middleSize * exposedFraction)\r\
		else\r\
			image.Visible = false\r\
		end\r\
	end\r\
end\r\
\r\
function DynamicThumbstick:MoveStick(pos)\r\
	local vector2StartPosition = Vector2.new(self.moveTouchStartPosition.X, self.moveTouchStartPosition.Y)\r\
	local startPos = vector2StartPosition - self.thumbstickFrame.AbsolutePosition\r\
	local endPos = Vector2.new(pos.X, pos.Y) - self.thumbstickFrame.AbsolutePosition\r\
	self.endImage.Position = UDim2.new(0, endPos.X, 0, endPos.Y)\r\
	self:LayoutMiddleImages(startPos, endPos)\r\
end\r\
\r\
function DynamicThumbstick:BindContextActions()\r\
	local function inputBegan(inputObject)\r\
		if self.moveTouchObject then\r\
			return Enum.ContextActionResult.Pass\r\
		end\r\
\r\
		if not self:InputInFrame(inputObject) then\r\
			return Enum.ContextActionResult.Pass\r\
		end\r\
\r\
		if self.isFirstTouch then\r\
			self.isFirstTouch = false\r\
			local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out,0,false,0)\r\
			TweenService:Create(self.startImage, tweenInfo, {Size = UDim2.new(0, 0, 0, 0)}):Play()\r\
			TweenService:Create(\r\
				self.endImage,\r\
				tweenInfo,\r\
				{Size = UDim2.new(0, self.thumbstickSize, 0, self.thumbstickSize), ImageColor3 = Color3.new(0,0,0)}\r\
			):Play()\r\
		end\r\
\r\
		self.moveTouchLockedIn = false\r\
		self.moveTouchObject = inputObject\r\
		self.moveTouchStartPosition = inputObject.Position\r\
		self.moveTouchFirstChanged = true\r\
\r\
		if FADE_IN_OUT_BACKGROUND then\r\
			self:DoFadeInBackground()\r\
		end\r\
\r\
		return Enum.ContextActionResult.Pass\r\
	end\r\
\r\
	local function inputChanged(inputObject: InputObject)\r\
		if inputObject == self.moveTouchObject then\r\
			if self.moveTouchFirstChanged then\r\
				self.moveTouchFirstChanged = false\r\
\r\
				local startPosVec2 = Vector2.new(\r\
					inputObject.Position.X - self.thumbstickFrame.AbsolutePosition.X,\r\
					inputObject.Position.Y - self.thumbstickFrame.AbsolutePosition.Y\r\
				)\r\
				self.startImage.Visible = true\r\
				self.startImage.Position = UDim2.new(0, startPosVec2.X, 0, startPosVec2.Y)\r\
				self.endImage.Visible = true\r\
				self.endImage.Position = self.startImage.Position\r\
\r\
				self:FadeThumbstick(true)\r\
				self:MoveStick(inputObject.Position)\r\
			end\r\
\r\
			self.moveTouchLockedIn = true\r\
\r\
			local direction = Vector2.new(\r\
				inputObject.Position.X - self.moveTouchStartPosition.X,\r\
				inputObject.Position.Y - self.moveTouchStartPosition.Y\r\
			)\r\
			if math.abs(direction.X) > 0 or math.abs(direction.Y) > 0 then\r\
				self:DoMove(direction)\r\
				self:MoveStick(inputObject.Position)\r\
			end\r\
			return Enum.ContextActionResult.Sink\r\
		end\r\
		return Enum.ContextActionResult.Pass\r\
	end\r\
\r\
	local function inputEnded(inputObject)\r\
		if inputObject == self.moveTouchObject then\r\
			self:OnInputEnded()\r\
			if self.moveTouchLockedIn then\r\
				return Enum.ContextActionResult.Sink\r\
			end\r\
		end\r\
		return Enum.ContextActionResult.Pass\r\
	end\r\
\r\
	local function handleInput(actionName, inputState, inputObject)\r\
		if inputState == Enum.UserInputState.Begin then\r\
			return inputBegan(inputObject)\r\
		elseif inputState == Enum.UserInputState.Change then\r\
			if FFlagUserDynamicThumbstickMoveOverButtons then\r\
				if inputObject == self.moveTouchObject then\r\
					return Enum.ContextActionResult.Sink\r\
				else\r\
					return Enum.ContextActionResult.Pass\r\
				end\r\
			else\r\
				return inputChanged(inputObject)\r\
			end\r\
		elseif inputState == Enum.UserInputState.End then\r\
			return inputEnded(inputObject)\r\
		elseif inputState == Enum.UserInputState.Cancel then\r\
			self:OnInputEnded()\r\
		end\r\
	end\r\
\r\
	ContextActionService:BindActionAtPriority(\r\
		DYNAMIC_THUMBSTICK_ACTION_NAME,\r\
		handleInput,\r\
		false,\r\
		DYNAMIC_THUMBSTICK_ACTION_PRIORITY,\r\
		Enum.UserInputType.Touch)\r\
\r\
	if FFlagUserDynamicThumbstickMoveOverButtons then\r\
		self.TouchMovedCon = UserInputService.TouchMoved:Connect(function(inputObject: InputObject, _gameProcessedEvent: boolean)\r\
			inputChanged(inputObject)\r\
		end)\r\
	end\r\
end\r\
\r\
function DynamicThumbstick:UnbindContextActions()\r\
	ContextActionService:UnbindAction(DYNAMIC_THUMBSTICK_ACTION_NAME)\r\
\r\
	if self.TouchMovedCon then\r\
		self.TouchMovedCon:Disconnect()\r\
	end\r\
end\r\
\r\
function DynamicThumbstick:Create(parentFrame: GuiBase2d)\r\
	if self.thumbstickFrame then\r\
		self.thumbstickFrame:Destroy()\r\
		self.thumbstickFrame = nil\r\
		if self.onRenderSteppedConn then\r\
			self.onRenderSteppedConn:Disconnect()\r\
			self.onRenderSteppedConn = nil\r\
		end\r\
	end\r\
\r\
	self.thumbstickSize = 45\r\
	self.thumbstickRingSize = 20\r\
	self.middleSize = 10\r\
	self.middleSpacing = self.middleSize + 4\r\
	self.radiusOfDeadZone = 2\r\
	self.radiusOfMaxSpeed = 20\r\
\r\
	local screenSize = parentFrame.AbsoluteSize\r\
	local isBigScreen = math.min(screenSize.X, screenSize.Y) > 500\r\
	if isBigScreen then\r\
		self.thumbstickSize = self.thumbstickSize * 2\r\
		self.thumbstickRingSize = self.thumbstickRingSize * 2\r\
		self.middleSize = self.middleSize * 2\r\
		self.middleSpacing = self.middleSpacing * 2\r\
		self.radiusOfDeadZone = self.radiusOfDeadZone * 2\r\
		self.radiusOfMaxSpeed = self.radiusOfMaxSpeed * 2\r\
	end\r\
\r\
	local safeInset: number = if FFlagUserDynamicThumbstickSafeAreaUpdate then SAFE_AREA_INSET_MAX else 0\r\
	local function layoutThumbstickFrame(portraitMode: boolean)\r\
		if portraitMode then\r\
			self.thumbstickFrame.Size = UDim2.new(1, safeInset, 0.4, safeInset)\r\
			self.thumbstickFrame.Position = UDim2.new(0, -safeInset, 0.6, 0)\r\
		else\r\
			self.thumbstickFrame.Size = UDim2.new(0.4, safeInset, 2/3, safeInset)\r\
			self.thumbstickFrame.Position = UDim2.new(0, -safeInset, 1/3, 0)\r\
		end\r\
	end\r\
\r\
	self.thumbstickFrame = Instance.new(\"Frame\")\r\
	self.thumbstickFrame.BorderSizePixel = 0\r\
	self.thumbstickFrame.Name = \"DynamicThumbstickFrame\"\r\
	self.thumbstickFrame.Visible = false\r\
	self.thumbstickFrame.BackgroundTransparency = 1.0\r\
	self.thumbstickFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)\r\
	self.thumbstickFrame.Active = false\r\
	layoutThumbstickFrame(false)\r\
\r\
	self.startImage = Instance.new(\"ImageLabel\")\r\
	self.startImage.Name = \"ThumbstickStart\"\r\
	self.startImage.Visible = true\r\
	self.startImage.BackgroundTransparency = 1\r\
	self.startImage.Image = TOUCH_CONTROLS_SHEET\r\
	self.startImage.ImageRectOffset = Vector2.new(1,1)\r\
	self.startImage.ImageRectSize = Vector2.new(144, 144)\r\
	self.startImage.ImageColor3 = Color3.new(0, 0, 0)\r\
	self.startImage.AnchorPoint = Vector2.new(0.5, 0.5)\r\
	self.startImage.Position = UDim2.new(0, self.thumbstickRingSize * 3.3 + safeInset, 1, -self.thumbstickRingSize * 2.8 - safeInset)\r\
	self.startImage.Size = UDim2.new(0, self.thumbstickRingSize  * 3.7, 0, self.thumbstickRingSize  * 3.7)\r\
	self.startImage.ZIndex = 10\r\
	self.startImage.Parent = self.thumbstickFrame\r\
\r\
	self.endImage = Instance.new(\"ImageLabel\")\r\
	self.endImage.Name = \"ThumbstickEnd\"\r\
	self.endImage.Visible = true\r\
	self.endImage.BackgroundTransparency = 1\r\
	self.endImage.Image = TOUCH_CONTROLS_SHEET\r\
	self.endImage.ImageRectOffset = Vector2.new(1,1)\r\
	self.endImage.ImageRectSize =  Vector2.new(144, 144)\r\
	self.endImage.AnchorPoint = Vector2.new(0.5, 0.5)\r\
	self.endImage.Position = self.startImage.Position\r\
	self.endImage.Size = UDim2.new(0, self.thumbstickSize * 0.8, 0, self.thumbstickSize * 0.8)\r\
	self.endImage.ZIndex = 10\r\
	self.endImage.Parent = self.thumbstickFrame\r\
\r\
	for i = 1, NUM_MIDDLE_IMAGES do\r\
		self.middleImages[i] = Instance.new(\"ImageLabel\")\r\
		self.middleImages[i].Name = \"ThumbstickMiddle\"\r\
		self.middleImages[i].Visible = false\r\
		self.middleImages[i].BackgroundTransparency = 1\r\
		self.middleImages[i].Image = TOUCH_CONTROLS_SHEET\r\
		self.middleImages[i].ImageRectOffset = Vector2.new(1,1)\r\
		self.middleImages[i].ImageRectSize = Vector2.new(144, 144)\r\
		self.middleImages[i].ImageTransparency = MIDDLE_TRANSPARENCIES[i]\r\
		self.middleImages[i].AnchorPoint = Vector2.new(0.5, 0.5)\r\
		self.middleImages[i].ZIndex = 9\r\
		self.middleImages[i].Parent = self.thumbstickFrame\r\
	end\r\
\r\
	local CameraChangedConn: RBXScriptConnection? = nil\r\
	local function onCurrentCameraChanged()\r\
		if CameraChangedConn then\r\
			CameraChangedConn:Disconnect()\r\
			CameraChangedConn = nil\r\
		end\r\
		local newCamera = workspace.CurrentCamera\r\
		if newCamera then\r\
			local function onViewportSizeChanged()\r\
				local size = newCamera.ViewportSize\r\
				local portraitMode = size.X < size.Y\r\
				layoutThumbstickFrame(portraitMode)\r\
			end\r\
			CameraChangedConn = newCamera:GetPropertyChangedSignal(\"ViewportSize\"):Connect(onViewportSizeChanged)\r\
			onViewportSizeChanged()\r\
		end\r\
	end\r\
	workspace:GetPropertyChangedSignal(\"CurrentCamera\"):Connect(onCurrentCameraChanged)\r\
	if workspace.CurrentCamera then\r\
		onCurrentCameraChanged()\r\
	end\r\
\r\
	self.moveTouchStartPosition = nil\r\
\r\
	self.startImageFadeTween = nil\r\
	self.endImageFadeTween = nil\r\
	self.middleImageFadeTweens = {}\r\
\r\
	self.onRenderSteppedConn = RunService.RenderStepped:Connect(function()\r\
		if self.tweenInAlphaStart ~= nil then\r\
			local delta = tick() - self.tweenInAlphaStart\r\
			local fadeInTime = (self.fadeInAndOutHalfDuration * 2 * self.fadeInAndOutBalance)\r\
			self.thumbstickFrame.BackgroundTransparency = 1 - FADE_IN_OUT_MAX_ALPHA*math.min(delta/fadeInTime, 1)\r\
			if delta > fadeInTime then\r\
				self.tweenOutAlphaStart = tick()\r\
				self.tweenInAlphaStart = nil\r\
			end\r\
		elseif self.tweenOutAlphaStart ~= nil then\r\
			local delta = tick() - self.tweenOutAlphaStart\r\
			local fadeOutTime = (self.fadeInAndOutHalfDuration * 2) - (self.fadeInAndOutHalfDuration * 2 * self.fadeInAndOutBalance)\r\
			self.thumbstickFrame.BackgroundTransparency = 1 - FADE_IN_OUT_MAX_ALPHA + FADE_IN_OUT_MAX_ALPHA*math.min(delta/fadeOutTime, 1)\r\
			if delta > fadeOutTime  then\r\
				self.tweenOutAlphaStart = nil\r\
			end\r\
		end\r\
	end)\r\
\r\
	self.onTouchEndedConn = UserInputService.TouchEnded:connect(function(inputObject: InputObject)\r\
		if inputObject == self.moveTouchObject then\r\
			self:OnInputEnded()\r\
		end\r\
	end)\r\
\r\
	GuiService.MenuOpened:connect(function()\r\
		if self.moveTouchObject then\r\
			self:OnInputEnded()\r\
		end\r\
	end)\r\
\r\
	local playerGui = LocalPlayer:FindFirstChildOfClass(\"PlayerGui\")\r\
	while not playerGui do\r\
		LocalPlayer.ChildAdded:wait()\r\
		playerGui = LocalPlayer:FindFirstChildOfClass(\"PlayerGui\")\r\
	end\r\
\r\
	local playerGuiChangedConn = nil\r\
	local originalScreenOrientationWasLandscape =	playerGui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft or\r\
													playerGui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight\r\
\r\
	local function longShowBackground()\r\
		self.fadeInAndOutHalfDuration = 2.5\r\
		self.fadeInAndOutBalance = 0.05\r\
		self.tweenInAlphaStart = tick()\r\
	end\r\
\r\
	playerGuiChangedConn = playerGui:GetPropertyChangedSignal(\"CurrentScreenOrientation\"):Connect(function()\r\
		if (originalScreenOrientationWasLandscape and playerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait) or\r\
			(not originalScreenOrientationWasLandscape and playerGui.CurrentScreenOrientation ~= Enum.ScreenOrientation.Portrait) then\r\
\r\
			playerGuiChangedConn:disconnect()\r\
			longShowBackground()\r\
\r\
			if originalScreenOrientationWasLandscape then\r\
				self.hasFadedBackgroundInPortrait = true\r\
			else\r\
				self.hasFadedBackgroundInLandscape = true\r\
			end\r\
		end\r\
	end)\r\
\r\
	self.thumbstickFrame.Parent = parentFrame\r\
\r\
	if game:IsLoaded() then\r\
		longShowBackground()\r\
	else\r\
		coroutine.wrap(function()\r\
			game.Loaded:Wait()\r\
			longShowBackground()\r\
		end)()\r\
	end\r\
end\r\
\r\
return DynamicThumbstick\r\
" end)
I[248] = Instance.new("ModuleScript")
I[248].Name = "Keyboard"
set(I[248], "Source", "")
pcall(function() I[248].Source ..= "--!nonstrict\r\
--[[\r\
	Keyboard Character Control - This module handles controlling your avatar from a keyboard\r\
\r\
	2018 PlayerScripts Update - AllYourBlox\r\
--]]\r\
\r\
--[[ Roblox Services ]]--\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local ContextActionService = game:GetService(\"ContextActionService\")\r\
\r\
--[[ Constants ]]--\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
\r\
--[[ The Module ]]--\r\
local BaseCharacterController = require(script.Parent:WaitForChild(\"BaseCharacterController\"))\r\
local Keyboard = setmetatable({}, BaseCharacterController)\r\
Keyboard.__index = Keyboard\r\
\r\
function Keyboard.new(CONTROL_ACTION_PRIORITY)\r\
	local self = setmetatable(BaseCharacterController.new() :: any, Keyboard)\r\
\r\
	self.CONTROL_ACTION_PRIORITY = CONTROL_ACTION_PRIORITY\r\
\r\
	self.textFocusReleasedConn = nil\r\
	self.textFocusGainedConn = nil\r\
	self.windowFocusReleasedConn = nil\r\
\r\
	self.forwardValue  = 0\r\
	self.backwardValue = 0\r\
	self.leftValue = 0\r\
	self.rightValue = 0\r\
\r\
	self.jumpEnabled = true\r\
\r\
	return self\r\
end\r\
\r\
function Keyboard:Enable(enable: boolean)\r\
	if not UserInputService.KeyboardEnabled then\r\
		return false\r\
	end\r\
\r\
	if enable == self.enabled then\r\
		-- Module is already in the state being requested. True is returned here since the module will be in the state\r\
		-- expected by the code that follows the Enable() call. This makes more sense than returning false to indicate\r\
		-- no action was necessary. False indicates failure to be in requested/expected state.\r\
		return true\r\
	end\r\
\r\
	self.forwardValue  = 0\r\
	self.backwardValue = 0\r\
	self.leftValue = 0\r\
	self.rightValue = 0\r\
	self.moveVector = ZERO_VECTOR3\r\
	self.jumpRequested = false\r\
	self:UpdateJump()\r\
\r\
	if enable then\r\
		self:BindContextActions()\r\
		self:ConnectFocusEventListeners()\r\
	else\r\
		self:UnbindContextActions()\r\
		self:DisconnectFocusEventListeners()\r\
	end\r\
\r\
	self.enabled = enable\r\
	return true\r\
end\r\
\r\
function Keyboard:UpdateMovement(inputState)\r\
	if inputState == Enum.UserInputState.Cancel then\r\
		self.moveVector = ZERO_VECTOR3\r\
	else\r\
		self.moveVector = Vector3.new(self.leftValue + self.rightValue, 0, self.forwardValue + self.backwardValue)\r\
	end\r\
end\r\
\r\
function Keyboard:UpdateJump()\r\
	self.isJumping = self.jumpRequested\r\
end\r\
\r\
function Keyboard:BindContextActions()\r\
\r\
	-- Note: In the previous version of this code, the movement values were not zeroed-out on UserInputState. Cancel, now they are,\r\
	-- which fixes them from getting stuck on.\r\
	-- We return ContextActionResult.Pass here for legacy reasons.\r\
	-- Many games rely on gameProcessedEvent being false on UserInputService.InputBegan for these control actions.\r\
	local handleMoveForward = function(actionName, inputState, inputObject)\r\
		self.forwardValue = (inputState == Enum.UserInputState.Begin) and -1 or 0\r\
		self:UpdateMovement(inputState)\r\
		return Enum.ContextActionResult.Pass\r\
	end\r\
\r\
	local handleMoveBackward = function(actionName, inputState, inputObject)\r\
		self.backwardValue = (inputState == Enum.UserInputState.Begin) and 1 or 0\r\
		self:UpdateMovement(inputState)\r\
		return Enum.ContextActionResult.Pass\r\
	end\r\
\r\
	local handleMoveLeft = function(actionName, inputState, inputObject)\r\
		self.leftValue = (inputState == Enum.UserInputState.Begin) and -1 or 0\r\
		self:UpdateMovement(inputState)\r\
		return Enum.ContextActionResult.Pass\r\
	end\r\
\r\
	local handleMoveRight = function(actionName, inputState, inputObject)\r\
		self.rightValue = (inputState == Enum.UserInputState.Begin) and 1 or 0\r\
		self:UpdateMovement(inputState)\r\
		return Enum.ContextActionResult.Pass\r\
	end\r\
\r\
	local handleJumpAction = function(actionName, inputState, inputObject)\r\
		self.jumpRequested = self.jumpEnabled and (inputState == Enum.UserInputState.Begin)\r\
		self:UpdateJump()\r\
		return Enum.ContextActionResult.Pass\r\
	end\r\
\r\
	-- TODO: Revert to KeyCode bindings so that in the future the abstraction layer from actual keys to\r\
	-- movement direction is done in Lua\r\
	ContextActionService:BindActionAtPriority(\"moveForwardAction\", handleMoveForward, false,\r\
		self.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterForward)\r\
	ContextActionService:BindActionAtPriority(\"moveBackwardAction\", handleMoveBackward, false,\r\
		self.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterBackward)\r\
	ContextActionService:BindActionAtPriority(\"moveLeftAction\", handleMoveLeft, false,\r\
		self.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterLeft)\r\
	ContextActionService:BindActionAtPriority(\"moveRightAction\", handleMoveRight, false,\r\
		self.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterRight)\r\
	ContextActionService:BindActionAtPriority(\"jumpAction\", handleJumpAction, false,\r\
		self.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterJump)\r\
end\r\
\r\
function Keyboard:UnbindContextActions()\r\
	ContextActionService:UnbindAction(\"moveForwardAction\")\r\
	ContextActionService:UnbindAction(\"moveBackwardAction\")\r\
	ContextActionService:UnbindAction(\"moveLeftAction\")\r\
	ContextActionService:UnbindAction(\"moveRightAction\")\r\
	ContextActionService:UnbindAction(\"jumpAction\")\r\
end\r\
\r\
function Keyboard:ConnectFocusEventListeners()\r\
	local function onFocusReleased()\r\
		self.moveVector = ZERO_VECTOR3\r\
		self.forwardValue  = 0\r\
		self.backwardValue = 0\r\
		self.leftValue = 0\r\
		self.rightValue = 0\r\
		self.jumpRequested = false\r\
		self:UpdateJump()\r\
	end\r\
\r\
	local function onTextFocusGained(textboxFocused)\r\
		self.jumpRequested = false\r\
		self:UpdateJump()\r\
	end\r\
\r\
	self.textFocusReleasedConn = UserInputService.TextBoxFocusReleased:Connect(onFocusReleased)\r\
	self.textFocusGainedConn = UserInputService.TextBoxFocused:Connect(onTextFocusGained)\r\
	self.windowFocusReleasedConn = UserInputService.WindowFocused:Connect(onFocusReleased)\r\
end\r\
\r\
function Keyboard:DisconnectFocusEventListeners()\r\
	if self.textFocusReleasedConn then\r\
		self.textFocusReleasedConn:Disconnect()\r\
		self.textFocusReleasedConn = nil\r\
	end\r\
	if self.textFocusGainedConn then\r\
		self.textFocusGainedConn:Disconnect()\r\
		self.textFocusGainedConn = nil\r\
	end\r\
	if self.windowFocusReleasedConn then\r\
		self.windowFocusReleasedConn:Disconnect()\r\
		self.windowFocusReleasedConn = nil\r\
	end\r\
end\r\
\r\
return Keyboard\r\
" end)
I[249] = Instance.new("ModuleScript")
I[249].Name = "ClickToMoveController"
set(I[249], "Source", "")
pcall(function() I[249].Source ..= "--!nonstrict\r\
--[[\r\
	-- Original By Kip Turner, Copyright Roblox 2014\r\
	-- Updated by Garnold to utilize the new PathfindingService API, 2017\r\
	-- 2018 PlayerScripts Update - AllYourBlox\r\
--]]\r\
\r\
--[[ Flags ]]\r\
local FFlagUserExcludeNonCollidableForPathfindingSuccess, FFlagUserExcludeNonCollidableForPathfindingResult =\r\
    pcall(function() return UserSettings():IsUserFeatureEnabled(\"UserExcludeNonCollidableForPathfinding\") end)\r\
local FFlagUserExcludeNonCollidableForPathfinding = FFlagUserExcludeNonCollidableForPathfindingSuccess and FFlagUserExcludeNonCollidableForPathfindingResult\r\
\r\
local FFlagUserClickToMoveSupportAgentCanClimbSuccess, FFlagUserClickToMoveSupportAgentCanClimbResult =\r\
    pcall(function() return UserSettings():IsUserFeatureEnabled(\"UserClickToMoveSupportAgentCanClimb2\") end)\r\
local FFlagUserClickToMoveSupportAgentCanClimb = FFlagUserClickToMoveSupportAgentCanClimbSuccess and FFlagUserClickToMoveSupportAgentCanClimbResult\r\
\r\
--[[ Roblox Services ]]--\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local PathfindingService = game:GetService(\"PathfindingService\")\r\
local Players = game:GetService(\"Players\")\r\
local DebrisService = game:GetService('Debris')\r\
local StarterGui = game:GetService(\"StarterGui\")\r\
local Workspace = game:GetService(\"Workspace\")\r\
local CollectionService = game:GetService(\"CollectionService\")\r\
local GuiService = game:GetService(\"GuiService\")\r\
\r\
--[[ Configuration ]]\r\
local ShowPath = true\r\
local PlayFailureAnimation = true\r\
local UseDirectPath = false\r\
local UseDirectPathForVehicle = true\r\
local AgentSizeIncreaseFactor = 1.0\r\
local UnreachableWaypointTimeout = 8\r\
\r\
--[[ Constants ]]--\r\
local movementKeys = {\r\
	[Enum.KeyCode.W] = true;\r\
	[Enum.KeyCode.A] = true;\r\
	[Enum.KeyCode.S] = true;\r\
	[Enum.KeyCode.D] = true;\r\
	[Enum.KeyCode.Up] = true;\r\
	[Enum.KeyCode.Down] = true;\r\
}\r\
\r\
local Player = Players.LocalPlayer\r\
\r\
local ClickToMoveDisplay = require(script.Parent:WaitForChild(\"ClickToMoveDisplay\"))\r\
\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
local ALMOST_ZERO = 0.000001\r\
\r\
\r\
--------------------------UTIL LIBRARY-------------------------------\r\
local Utility = {}\r\
do\r\
	local function FindCharacterAncestor(part)\r\
		if part then\r\
			local humanoid = part:FindFirstChildOfClass(\"Humanoid\")\r\
			if humanoid then\r\
				return part, humanoid\r\
			else\r\
				return FindCharacterAncestor(part.Parent)\r\
			end\r\
		end\r\
	end\r\
	Utility.FindCharacterAncestor = FindCharacterAncestor\r\
\r\
	local function Raycast(ray, ignoreNonCollidable: boolean, ignoreList: {Model})\r\
		ignoreList = ignoreList or {}\r\
		local hitPart, hitPos, hitNorm, hitMat = Workspace:FindPartOnRayWithIgnoreList(ray, ignoreList)\r\
		if hitPart then\r\
			if ignoreNonCollidable and hitPart.CanCollide == false then\r\
				-- We always include character parts so a user can click on another character\r\
				-- to walk to them.\r\
				local _, humanoid = FindCharacterAncestor(hitPart)\r\
				if humanoid == nil then\r\
					table.insert(ignoreList, hitPart)\r\
					return Raycast(ray, ignoreNonCollidable, ignoreList)\r\
				end\r\
			end\r\
			return hitPart, hitPos, hitNorm, hitMat\r\
		end\r\
		return nil, nil\r\
	end\r\
	Utility.Raycast = Raycast\r\
end\r\
\r\
local humanoidCache = {}\r\
local function findPlayerHumanoid(player: Player)\r\
	local character = player and player.Character\r\
	if character then\r\
		local resultHumanoid = humanoidCache[player]\r\
		if resultHumanoid and resultHumanoid.Parent == character then\r\
			return resultHumanoid\r\
		else\r\
			humanoidCache[player] = nil -- Bust Old Cache\r\
			local humanoid = character:FindFirstChildOfClass(\"Humanoid\")\r\
			if humanoid then\r\
				humanoidCache[player] = humanoid\r\
			end\r\
			return humanoid\r\
		end\r\
	end\r\
end\r\
\r\
--------------------------CHARACTER CONTROL-------------------------------\r\
local CurrentIgnoreList: {Model}\r\
local CurrentIgnoreTag = nil\r\
\r\
local TaggedInstanceAddedConnection: RBXScriptConnection? = nil\r\
local TaggedInstanceRemovedConnection: RBXScriptConnection? = nil\r\
\r\
local function GetCharacter(): Model\r\
	return Player and Player.Character\r\
end\r\
\r\
local function UpdateIgnoreTag(newIgnoreTag)\r\
	if newIgnoreTag == CurrentIgnoreTag then\r\
		return\r\
	end\r\
	if TaggedInstanceAddedConnection then\r\
		TaggedInstanceAddedConnection:Disconnect()\r\
		TaggedInstanceAddedConnection = nil\r\
	end\r\
	if TaggedInstanceRemovedConnection then\r\
		TaggedInstanceRemovedConnection:Disconnect()\r\
		TaggedInstanceRemovedConnection = nil\r\
	end\r\
	CurrentIgnoreTag = newIgnoreTag\r\
	CurrentIgnoreList = {GetCharacter()}\r\
	if CurrentIgnoreTag ~= nil then\r\
		local ignoreParts = CollectionService:GetTagged(CurrentIgnoreTag)\r\
		for _, ignorePart in ipairs(ignoreParts) do\r\
			table.insert(CurrentIgnoreList, ignorePart)\r\
		end\r\
		TaggedInstanceAddedConnection = CollectionService:GetInstanceAddedSignal(\r\
			CurrentIgnoreTag):Connect(function(ignorePart)\r\
			table.insert(CurrentIgnoreList, ignorePart)\r\
		end)\r\
		TaggedInstanceRemovedConnection = CollectionService:GetInstanceRemovedSignal(\r\
			CurrentIgnoreTag):Connect(function(ignorePart)\r\
			for i = 1, #CurrentIgnoreList do\r\
				if CurrentIgnoreList[i] == ignorePart then\r\
					CurrentIgnoreList[i] = CurrentIgnoreList[#CurrentIgnoreList]\r\
					table.remove(CurrentIgnoreList)\r\
					break\r\
				end\r\
			end\r\
		end)\r\
	end\r\
end\r\
\r\
local function getIgnoreList(): {Model}\r\
	if CurrentIgnoreList then\r\
		return CurrentIgnoreList\r\
	end\r\
	CurrentIgnoreList = {}\r\
	assert(CurrentIgnoreList, \"\")\r\
	table.insert(CurrentIgnoreList, GetCharacter())\r\
	return CurrentIgnoreList\r\
end\r\
\r\
local function minV(a: Vector3, b: Vector3)\r\
	return Vector3.new(math.min(a.X, b.X), math.min(a.Y, b.Y), math.min(a.Z, b.Z))\r\
end\r\
local function maxV(a, b)\r\
	return Vector3.new(math.max(a.X, b.X), math.max(a.Y, b.Y), math.max(a.Z, b.Z))\r\
end\r\
local function getCollidableExtentsSize(character: Model?)\r\
	if character == nil or character.PrimaryPart == nil then return end\r\
	assert(character, \"\")\r\
	assert(character.PrimaryPart, \"\")\r\
	local toLocalCFrame = character.PrimaryPart.CFrame:Inverse()\r\
	local min = Vector3.new(math.huge, math.huge, math.huge)\r\
	local max = Vector3.new(-math.huge, -math.huge, -math.huge)\r\
	for _,descendant in pairs(character:GetDescendants()) do\r\
		if descendant:IsA('BasePart') and descendant.CanCollide then\r\
			local localCFrame = toLocalCFrame * descendant.CFrame\r\
			local size = Vector3.new(descendant.Size.X / 2, descendant.Size.Y / 2, descendant.Size.Z / 2)\r\
			local vertices = {\r\
				Vector3.new( size.X,  size.Y,  size.Z),\r\
				Vector3.new( size.X,  size.Y, -size.Z),\r\
				Vector3.new( size.X, -size.Y,  size.Z),\r\
				Vector3.new( size.X, -size.Y, -size.Z),\r\
				Vector3.new(-size.X,  size.Y,  size.Z),\r\
				Vector3.new(-size.X,  size.Y, -size.Z),\r\
				Vector3.new(-size.X, -size.Y,  size.Z),\r\
				Vector3.new(-size.X, -size.Y, -size.Z)\r\
			}\r\
			for _,vertex in ipairs(vertices) do\r\
				local v = localCFrame * vertex\r\
				min = minV(min, v)\r\
				max = maxV(max, v)\r\
			end\r\
		end\r\
	end\r\
	local r = max - min\r\
	if r.X < 0 or r.Y < 0 or r.Z < 0 then return nil end\r\
	return r\r\
end\r\
\r\
-----------------------------------PATHER--------------------------------------\r\
\r\
local function Pather(endPoint, surfaceNormal, overrideUseDirectPath: boolean?)\r\
	local this = {}\r\
\r\
	local directPathForHumanoid\r\
	local directPathForVehicle\r\
	if overrideUseDirectPath ~= nil then\r\
		directPathForHumanoid = overrideUseDirectPath\r\
		directPathForVehicle = overrideUseDirectPath\r\
	else\r\
		directPathForHumanoid = UseDirectPath\r\
		directPathForVehicle = UseDirectPathForVehicle\r\
	end\r\
\r\
	this.Cancelled = false\r\
	this.Started = false\r\
\r\
	this.Finished = Instance.new(\"BindableEvent\")\r\
	this.PathFailed = Instance.new(\"BindableEvent\")\r\
\r\
	this.PathComputing = false\r\
	this.PathComputed = false\r\
\r\
	this.OriginalTargetPoint = endPoint\r\
	this.TargetPoint = endPoint\r\
	this.TargetSurfaceNormal = surfaceNormal\r\
\r\
	this.DiedConn = nil\r\
	this.SeatedConn = nil\r\
	this.BlockedConn = nil\r\
	this.TeleportedConn = nil\r\
\r\
	this.CurrentPoint = 0\r\
\r\
	this.HumanoidOffsetFromPath = ZERO_VECTOR3\r\
\r\
	this.CurrentWaypointPosition = nil\r\
	this.CurrentWaypointPlaneNormal = ZERO_VECTOR3\r\
	this.CurrentWaypointPlaneDistance = 0\r\
	this.CurrentWaypointNeedsJump = false;\r\
\r\
	this.CurrentHumanoidPosition = ZERO_VECTOR3\r\
	this.CurrentHumanoidVelocity = 0 :: Vector3 | number\r\
\r\
	this.NextActionMoveDirection = ZERO_VECTOR3\r\
	this.NextActionJump = false\r\
\r\
	this.Timeout = 0\r\
\r\
	this.Humanoid = findPlayerHumanoid(Player)\r\
	this.OriginPoint = nil\r\
	this.AgentCanFollowPath = false\r\
	this.DirectPath = false\r\
	this.DirectPathRiseFirst = false\r\
\r\
	this.stopTraverseFunc = nil :: (() -> ())?\r\
	this.setPointFunc = nil :: ((number) -> ())?\r\
	this.pointList = nil :: {PathWaypoint}?\r\
\r\
	local rootPart: BasePart = this.Humanoid and this.Humanoid.RootPart\r\
	if rootPart then\r\
		-- Setup origin\r\
		this.OriginPoint = rootPart.CFrame.Position\r\
\r\
		-- Setup agent\r\
		local agentRadius = 2\r\
		local agentHeight = 5\r\
		local agentCanJump = true\r\
\r\
		local seat = this.Humanoid.SeatPart\r\
		if seat and seat:IsA(\"VehicleSeat\") then\r\
			-- Humanoid is seated on a vehicle\r\
			local vehicle = seat:FindFirstAncestorOfClass(\"Model\")\r\
			if vehicle then\r\
				-- Make sure the PrimaryPart is set to the vehicle seat while we compute the extends.\r\
				local tempPrimaryPart = vehicle.PrimaryPart\r\
				vehicle.PrimaryPart = seat\r\
\r\
				-- For now, only direct path\r\
				if directPathForVehicle then\r\
					local extents: Vector3 = vehicle:GetExtentsSize()\r\
					agentRadius = AgentSizeIncreaseFactor * 0.5 * math.sqrt(extents.X * extents.X + extents.Z * extents.Z)\r\
					agentHeight = AgentSizeIncreaseFactor * extents.Y\r\
					agentCanJump = false\r\
					this.AgentCanFollowPath = true\r\
					this.DirectPath = directPathForVehicle\r\
				end\r\
\r\
				-- Reset PrimaryPart\r\
				vehicle.PrimaryPart = tempPrimaryPart\r\
			end\r\
		else\r\
			local extents: Vector3?\r\
			if FFlagUserExcludeNonCollidableForPathfinding then\r\
				local character: Model? = GetCharacter()\r\
				if character ~= nil then\r\
					extents = getCollidableExtentsSize(character)\r\
				end\r\
			end\r\
			if extents == nil then\r\
				extents = GetCharacter():GetExtentsSize()\r\
			end\r\
			assert(extents, \"\")\r\
			agentRadius = AgentSizeIncreaseFactor * 0.5 * math.sqrt(extents.X * extents.X + extents.Z * extents.Z)\r\
			agentHeight = AgentSizeIncreaseFactor * extents.Y\r\
			agentCanJump = (this.Humanoid.JumpPower > 0)\r\
			this.AgentCanFollowPath = true\r\
			this.DirectPath = directPathForHumanoid :: boolean\r\
			this.DirectPathRiseFirst = this.Humanoid.Sit\r\
		end\r\
\r\
		-- Build path object\r\
		if FFlagUserClickToMoveSupportAgentCanClimb then\r\
			this.pathResult = PathfindingService:CreatePath({AgentRadius = agentRadius, AgentHeight = agentHeight, AgentCanJump = agentCanJump, AgentCanClimb = true})\r\
		else\r\
			this.pathResult = PathfindingService:CreatePath({AgentRadius = agentRadius, AgentHeight = agentHeight, AgentCanJump = agentCanJump})\r\
		end\r\
	end\r\
\r\
	function this:Cleanup()\r\
		if this.stopTraverseFunc then\r\
			this.stopTraverseFunc()\r\
			this.stopTraverseFunc = nil\r\
		end\r\
\r\
		if this.BlockedConn then\r\
			this.BlockedConn:Disconnect()\r\
			this.BlockedConn = nil\r\
		end\r\
\r\
		if this.DiedConn then\r\
			this.DiedConn:Disconnect()\r\
			this.DiedConn = nil\r\
		end\r\
\r\
		if this.SeatedConn then\r\
			this.SeatedConn:Disconnect()\r\
			this.SeatedConn = nil\r\
		end\r\
\r\
		if this.TeleportedConn then\r\
			this.TeleportedConn:Disconnect()\r\
			this.TeleportedConn = nil\r\
		end\r\
\r\
		this.Started = false\r\
	end\r\
\r\
	function this:Cancel()\r\
		this.Cancelled = true\r\
		this:Cleanup()\r\
	end\r\
\r\
	function this:IsActive()\r\
		return this.AgentCanFollowPath and this.Started and not this.Cancelled\r\
	end\r\
\r\
	function this:OnPathInterrupted()\r\
		-- Stop moving\r\
		this.Cancelled = true\r\
		this:OnPointReached(false)\r\
	end\r\
\r\
	function this:ComputePath()\r\
		if this.OriginPoint then\r\
			if this.PathComputed or this.PathComputing then return end\r\
			this.PathComputing = true\r\
			if this.AgentCanFollowPath then\r\
				if this.DirectPath then\r\
					this.pointList = {\r\
						PathWaypoint.new(this.OriginPoint, Enum.PathWaypointAction.Walk),\r\
						PathWaypoint.new(this.TargetPoint, this.DirectPathRiseFirst and Enum.PathWaypointAction.Jump or Enum.PathWaypointAction.Walk)\r\
					}\r\
					this.PathComputed = true\r\
				else\r\
					this.pathResult:ComputeAsync(this.OriginPoint, this.TargetPoint)\r\
					this.pointList = this.pathResult:GetWaypoints()\r\
					this.BlockedConn = this.pathResult.Blocked:Connect(function(blockedIdx) this:OnPathBlocked(blockedIdx) end)\r\
					this.PathComputed = this.pathResult.Status == Enum.PathStatus.Success\r\
				end\r\
			end\r\
			this.PathComputing = false\r\
		end\r\
	end\r\
\r\
	function this:IsValidPath()\r\
		this:ComputePath()\r\
		return this.PathComputed and this.AgentCanFollowPath\r\
	end\r\
\r\
	this.Recomputing = false\r\
	function this:OnPathBlocked(blockedWaypointIdx)\r\
		local pathBlocked = blockedWaypointIdx >= this.CurrentPoint\r\
		if not pathBlocked or this.Recomputing then\r\
			return\r\
		end\r\
\r\
		this.Recomputing = true\r\
\r\
		if this.stopTraverseFunc then\r\
			this.stopTraverseFunc()\r\
			this.stopTraverseFunc = nil\r\
		end\r\
\r\
		this.OriginPoint = this.Humanoid.RootPart.CFrame.p\r\
\r\
		this.pathResult:ComputeAsync(this.OriginPoint, this.TargetPoint)\r\
		this.pointList = this.pathResult:GetWaypoints()\r\
		if #this.pointList > 0 then\r\
			this.HumanoidOffsetFromPath = this.pointList[1].Position - this.OriginPoint\r\
		end\r\
		this.PathComputed = this.pathResult.Status == Enum.PathStatus.Success\r\
\r\
		if ShowPath then\r\
			this.stopTraverseFunc, this.setPointFunc = ClickToMoveDisplay.CreatePathDisplay(this.pointList)\r\
		end\r\
		if this.PathComputed then\r\
			this.CurrentPoint = 1 -- The first waypoint is always the start location. Skip it.\r\
			this:OnPointReached(true) -- Move to first point\r\
		else\r\
			this.PathFailed:Fire()\r\
			this:Cleanup()\r\
		end\r\
\r\
		this.Recomputing = false\r\
	end\r\
\r\
	function this:OnRenderStepped(dt: number)\r\
		if this.Started and not this.Cancelled then\r\
			-- Check for Timeout (if a waypoint is not reached within the delay, we fail)\r\
			this.Timeout = this.Timeout + dt\r\
			if this.Timeout > UnreachableWaypointTimeout then\r\
				this:OnPointReached(false)\r\
				return\r\
			end\r\
\r\
			-- Get Humanoid position and velocity\r\
			this.CurrentHumanoidPosition = this.Humanoid.RootPart.Position + this.HumanoidOffsetFromPath\r\
			this.CurrentHumanoidVelocity = this.Humanoid.RootPart.Velocity\r\
\r\
			-- Check if it has reached some waypoints\r\
			while this.Started and this:IsCurrentWaypointReached() do\r\
				this:OnPointReached(true)\r\
			end\r\
\r\
			-- If still started, update actions\r\
			if this.Started then\r\
				-- Move action\r\
				this.NextActionMoveDirection = this.CurrentWaypointPosition - this.CurrentHumanoidPosition\r\
				if this.NextActionMoveDirection.Magnitude > ALMOST_ZERO then\r\
					this.NextActionMoveDirection = this.NextActionMoveDirection.Unit\r\
				else\r\
					this.NextActionMoveDirection = ZERO_VECTOR3\r\
				end\r\
				-- Jump action\r\
				if this.CurrentWaypointNeedsJump then\r\
					this.NextActionJump = true\r\
					this.CurrentWaypointNeedsJump = false	-- Request jump only once\r\
				else\r\
					this.NextActionJump = false\r\
				end\r\
			end\r\
		end\r\
	end\r\
\r\
	function this:IsCurrentWaypointReached()\r\
		local reached = false\r\
\r\
		-- Check we do have a plane, if not, we consider the waypoint reached\r\
		if this.CurrentWaypointPlaneNormal ~= ZERO_VECTOR3 then\r\
			-- Compute distance of Humanoid from destination plane\r\
			local dist = this.CurrentWaypointPlaneNormal:Dot(this.CurrentHumanoidPosition) - this.CurrentWaypointPlaneDistance\r\
			-- Compute the component of the Humanoid velocity that is towards the plane\r\
			local velocity = -this.CurrentWaypointPlaneNormal:Dot(this.CurrentHumanoidVelocity)\r\
			-- Compute the threshold from the destination plane based on Humanoid velocity\r\
			local threshold = math.max(1.0, 0.0625 * velocity)\r\
			-- If we are less then threshold in front of the plane (between 0 and threshold) or if we are behing the plane (less then 0), we consider we reached it\r\
			reached = dist < threshold\r\
		else\r\
			reached = true\r\
		end\r\
\r\
		if reached then\r\
			this.CurrentWaypointPosition = nil\r\
			this.CurrentWaypointPlaneNormal	= ZERO_VECTOR3\r\
			this.CurrentWaypointPlaneDistance = 0\r\
		end\r\
\r\
		return reached\r\
	end\r\
\r\
	function this:OnPointReached(reached)\r\
\r\
		if reached and not this.Cancelled then\r\
			-- First, destroyed the current displayed waypoint\r\
			if this.setPointFunc then\r\
				this.setPointFunc(this.CurrentPoint)\r\
			end\r\
\r\
			local nextWaypointIdx = this.CurrentPoint + 1\r\
\r\
			if nextWaypointIdx > #this.pointList then\r\
				-- End of path reached\r\
				if this.stopTraverseFunc then\r\
					this.stopTraverseFunc()\r\
				end\r\
				this.Finished:Fire()\r\
				this:Cleanup()\r\
			else\r\
				local currentWaypoint = this.pointList[this.CurrentPoint]\r\
				local nextWaypoint = this.pointList[nextWaypointIdx]\r\
\r\
				-- If airborne, only allow to keep moving\r\
				-- if nextWaypoint.Action ~= Jump, or path mantains a direction\r\
				-- Otherwise, wait until the humanoid gets to the ground\r\
				local currentState = this.Humanoid:GetState()\r\
				local isInAir = currentState == Enum.HumanoidStateType.FallingDown\r\
					or currentState == Enum.HumanoidStateType.Freefall\r\
					or currentState == Enum.HumanoidStateType.Jumping\r\
\r\
				if isInAir then\r\
					local shouldWaitForGround = nextWaypoint.Action == Enum.PathWaypointAction.Jump\r\
					if not shouldWaitForGround and this.CurrentPoint > 1 then\r\
						local prevWaypoint = this.pointList[this.CurrentPoint - 1]\r\
\r\
						local prevDir = currentWaypoint.Position - prevWaypoint.Position\r\
						local currDir = nextWaypoint.Position - currentWaypoint.Position\r\
\r\
						local prevDirXZ = Vector2.new(prevDir.x, prevDir.z).Unit\r\
						local currDirXZ = Vector2.new(currDir.x, currDir.z).Unit\r\
\r\
						local THRESHOLD_COS = 0.996 -- ~cos(5 degrees)\r\
						shouldWaitForGround = prevDirXZ:Dot(currDirXZ) < THRESHOLD_COS\r\
					end\r\
\r\
					if shouldWaitForGround then\r\
						this.Humanoid.FreeFalling:Wait()\r\
\r\
						-- Give time to the humanoid's state to change\r\
						-- Otherwise, the jump flag in Humanoid\r\
						-- will be reset by the state change\r\
						wait(0.1)\r\
					end\r\
				end\r\
\r\
				-- Move to the next point\r\
				this:MoveToNextWayPoint(currentWaypoint, nextWaypoint, nextWaypointIdx)\r\
			end\r\
		else\r\
			this.PathFailed:Fire()\r\
			this:Cleanup()\r\
		end\r\
	end\r\
\r\
	function this:MoveToNextWayPoint(currentWaypoint: PathWaypoint, nextWaypoint: PathWaypoint, nextWaypointIdx: number)\r\
		-- Build next destination plane\r\
		-- (plane normal is perpendicular to the y plane and is from next waypoint towards current one (provided the two waypoints are not at the same location))\r\
		-- (plane location is at next waypoint)\r\
		this.CurrentWaypointPlaneNormal = currentWaypoint.Position - nextWaypoint.Position\r\
		\r\
		-- plane normal isn't perpendicular to the y plane when climbing up\r\
		if not FFlagUserClickToMoveSupportAgentCanClimb or (nextWaypoint.Label ~= \"Climb\") then\r\
			this.CurrentWaypointPlaneNormal = Vector3.new(this.CurrentWaypointPlaneNormal.X, 0, this.CurrentWaypointPlaneNormal.Z)\r\
		end\r\
		if this.CurrentWaypointPlaneNormal.Magnitude > ALMOST_ZERO then\r\
			this.CurrentWaypointPlaneNormal	= this.CurrentWaypointPlaneNormal.Unit\r\
			this.CurrentWaypointPlaneDistance = this.CurrentWaypointPlaneNormal:Dot(nextWaypoint.Position)\r\
		else\r\
			-- Next waypoint is the same as current waypoint so no plane\r\
			this.CurrentWaypointPlaneNormal	= ZERO_VECTOR3\r\
			this.CurrentWaypointPlaneDistance = 0\r\
		end\r\
\r\
		-- Should we jump\r\
		this.CurrentWaypointNeedsJump = nextWaypoint.Action == Enum.PathWaypointAction.Jump;\r\
\r\
		-- Remember next waypoint position\r\
		this.CurrentWaypointPosition = nextWaypoint.Position\r\
\r\
		-- Move to next point\r\
		this.CurrentPoint = nextWaypointIdx\r\
\r\
		-- Finally reset Timeout\r\
		this.Timeout = 0\r\
	end\r\
\r\
	function this:Start(overrideShowPath)\r\
		if not this.AgentCanFollowPath then\r\
			this.PathFailed:Fire()\r\
			return\r\
		end\r\
\r\
		if this.Started then return end\r\
		this.Started = true\r\
\r\
		ClickToMoveDisplay.CancelFailureAnimation()\r\
\r\
		if ShowPath then\r\
			if overrideShowPath == nil or overrideShowPath then\r\
				this.stopTraverseFunc, this.setPointFunc = ClickToMoveDisplay.CreatePathDisplay(this.pointList, this.OriginalTargetPoint)\r\
			end\r\
		end\r\
\r\
		if #this.pointList > 0 then\r\
			-- Determine the humanoid offset from the path's first point\r\
			-- Offset of the first waypoint from the path's origin point\r\
			this.HumanoidOffsetFromPath = Vector3.new(0, this.pointList[1].Position.Y - this.OriginPoint.Y, 0)\r\
\r\
			-- As well as its current position and velocity\r\
			this.CurrentHumanoidPosition = this.Humanoid.RootPart.Position + this.HumanoidOffsetFromPath\r\
			this.CurrentHumanoidVelocity = this.Humanoid.RootPart.Velocity\r\
\r\
			-- Connect to events\r\
			this.SeatedConn = this.Humanoid.Seated:Connect(function(isSeated, seat) this:OnPathInterrupted() end)\r\
			this.DiedConn = this.Humanoid.Died:Connect(function() this:OnPathInterrupted() end)\r\
			this.TeleportedConn = this.Humanoid.RootPart:GetPropertyChangedSignal(\"CFrame\"):Connect(function() this:OnPathInterrupted() end)\r\
\r\
			-- Actually start\r\
			this.CurrentPoint = 1 -- The first waypoint is always the start location. Skip it.\r\
			this:OnPointReached(true) -- Move to first point\r\
		else\r\
			this.PathFailed:Fire()\r\
			if this.stopTraverseFunc then\r\
				this.stopTraverseFunc()\r\
			end\r\
		end\r\
	end\r\
\r\
	--We always raycast to the ground in the case that the user clicked a wall.\r\
	local offsetPoint = this.TargetPoint + this.TargetSurfaceNormal*1.5\r\
	local ray = Ray.new(offsetPoint, Vector3.new(0,-1,0)*50)\r\
	local newHitPart, newHitPos = Workspace:FindPartOnRayWithIgnoreList(ray, getIgnoreList())\r\
	if newHitPart then\r\
		this.TargetPoint = newHitPos\r\
	end\r\
	this:ComputePath()\r\
\r\
	return this\r\
end\r\
\r\
-------------------------------------------------------------------------\r\
\r\
local function CheckAlive()\r\
	local humanoid = findPlayerHumanoid(Player)\r\
	return humanoid ~= nil and humanoid.Health > 0\r\
end\r\
\r\
local function GetEquippedTool(character: Model?)\r\
	if character ~= nil then\r\
		for _, child in pairs(character:GetChildren()) do\r\
			if child:IsA('Tool') then\r\
				return child\r\
			end\r\
		end\r\
	end\r\
end\r\
\r\
local ExistingPather = nil\r\
local ExistingIndicator = nil\r\
local PathCompleteListener = nil\r\
local PathFailedListener = nil\r\
\r\
local function CleanupPath()\r\
	if ExistingPather then\r\
		ExistingPather:Cancel()\r\
		ExistingPather = nil\r\
	end\r\
	if PathCompleteListener then\r\
		PathCompleteListener:Disconnect()\r\
		PathCompleteListener = nil\r\
	end\r\
	if PathFailedListener then\r\
		PathFailedListener:Disconnect()\r\
		PathFailedListener = nil\r\
	end\r\
	if ExistingIndicator then\r\
		ExistingIndicator:Destroy()\r\
	end\r\
end\r\
\r\
local function HandleMoveTo(thisPather, hitPt, hitChar, character, overrideShowPath)\r\
	if ExistingPather then\r\
		CleanupPath()\r\
	end\r\
	ExistingPather = thisPather\r\
	thisPather:Start(overrideShowPath)\r\
\r\
	PathCompleteListener = thisPather.Finished.Event:Connect(function()\r\
		CleanupPath()\r\
		if hitChar then\r\
			local currentWeapon = GetEquippedTool(character)\r\
			if currentWeapon then\r\
				currentWeapon:Activate()\r\
			end\r\
		end\r\
	end)\r\
	PathFailedListener = thisPather.PathFailed.Event:Connect(function()\r\
		CleanupPath()\r\
		if overrideShowPath == nil or overrideShowPath then\r\
			local shouldPlayFailureAnim = PlayFailureAnimation and not (ExistingPather and ExistingPather:IsActive())\r\
			if shouldPlayFailureAnim then\r\
				ClickToMoveDisplay.PlayFailureAnimation()\r\
			end\r\
			ClickToMoveDisplay.DisplayFailureWaypoint(hitPt)\r\
		end\r\
	end)\r\
end\r\
\r\
local function ShowPathFailedFeedback(hitPt)\r\
	if ExistingPather and ExistingPather:IsActive() then\r\
		ExistingPather:Cancel()\r\
	end\r\
	if PlayFailureAnimation then\r\
		ClickToMoveDisplay.PlayFailureAnimation()\r\
	end\r\
	ClickToMoveDisplay.DisplayFailureWaypoint(hitPt)\r\
end\r\
\r\
function OnTap(tapPositions: {Vector3}, goToPoint: Vector3?, wasTouchTap: boolean?)\r\
	-- Good to remember if this is the latest tap event\r\
	local camera = Workspace.CurrentCamera\r\
	local character = Player.Character\r\
\r\
	if not CheckAlive() then return end\r\
\r\
	-- This is a path tap position\r\
	if #tapPositions == 1 or goToPoint then\r\
		if camera then\r\
			local unitRay = camera:ScreenPointToRay(tapPositions[1].X, tapPositions[1].Y)\r\
			local ray = Ray.new(unitRay.Origin, unitRay.Direction*1000)\r\
\r\
			local myHumanoid = findPlayerHumanoid(Player)\r\
			local hitPart, hitPt, hitNormal = Utility.Raycast(ray, true, getIgnoreList())\r\
\r\
			local hitChar, hitHumanoid = Utility.FindCharacterAncestor(hitPart)\r\
			if wasTouchTap and hitHumanoid and StarterGui:GetCore(\"AvatarContextMenuEnabled\") then\r\
				local clickedPlayer = Players:GetPlayerFromCharacter(hitHumanoid.Parent)\r\
				if clickedPlayer then\r\
					CleanupPath()\r\
					return\r\
				end\r\
			end\r\
			if goToPoint then\r\
				hitPt = goToPoint\r\
				hitChar = nil\r\
			end\r\
			if hitPt and character then\r\
				-- Clean up current path\r\
				CleanupPath()\r\
				local thisPather = Pather(hitPt, hitNormal)\r\
				if thisPather:IsValidPath() then\r\
					HandleMoveTo(thisPather, hitPt, hitChar, character)\r\
				else\r\
					-- Clean up\r\
					thisPather:Cleanup()\r\
					-- Feedback here for when we don't have a good path\r\
					ShowPathFailedFeedback(hitPt)\r\
				end\r\
			end\r\
		end\r\
	elseif #tapPositions >= 2 then\r\
		if camera then\r\
			-- Do shoot\r\
			local currentWeapon = GetEquippedTool(character)\r\
			if currentWeapon then\r\
				currentWeapon:Activate()\r\
			end\r\
		end\r\
	end\r\
end\r\
\r\
local function DisconnectEvent(event)\r\
	if event then\r\
		event:Disconnect()\r\
	end\r\
end\r\
\r\
--[[ The ClickToMove Controller Class ]]--\r\
local KeyboardController = require(script.Parent:WaitForChild(\"Keyboard\"))\r\
local ClickToMove = setmetatable({}, KeyboardController)\r\
ClickToMove.__index = ClickToMove\r\
\r\
function ClickToMove.new(CONTROL_ACTION_PRIORITY)\r\
	local self = setmetatable(KeyboardController.new(CONTROL_ACTION_PRIORITY), ClickToMove)\r\
\r\
	self.fingerTouches = {}\r\
	self.numUnsunkTouches = 0\r\
	-- PC simulation\r\
	self.mouse1Down = tick()\r\
	self.mouse1DownPos = Vector2.new()\r\
	self.mouse2DownTime = tick()\r\
	self.mouse2DownPos = Vector2.new()\r\
	self.mouse2UpTime = tick()\r\
\r\
	self.keyboardMoveVector = ZERO_VECTOR3\r\
\r\
	self.tapConn = nil\r\
	self.inputBeganConn = nil\r\
	self.inputChangedConn = nil\r\
	self.inputEndedConn = nil\r\
	self.humanoidDiedConn = nil\r\
	self.characterChildAddedConn = nil\r\
	self.onCharacterAddedConn = nil\r\
	self.characterChildRemovedConn = nil\r\
	self.renderSteppedConn = nil\r\
	self.menuOpenedConnection = nil\r\
\r\
	self.running = false\r\
\r\
	self.wasdEnabled = false\r\
\r\
	return self\r\
end\r\
\r\
function ClickToMove:DisconnectEvents()\r\
	DisconnectEvent(self.tapConn)\r\
	DisconnectEvent(self.inputBeganConn)\r\
	DisconnectEvent(self.inputChangedConn)\r\
	DisconnectEvent(self.inputEndedConn)\r\
	DisconnectEvent(self.humanoidDiedConn)\r\
	DisconnectEvent(self.characterChildAddedConn)\r\
	DisconnectEvent(self.onCharacterAddedConn)\r\
	DisconnectEvent(self.renderSteppedConn)\r\
	DisconnectEvent(self.characterChildRemovedConn)\r\
	DisconnectEvent(self.menuOpenedConnection)\r\
end\r\
\r\
function ClickToMove:OnTouchBegan(input, processed)\r\
	if self.fingerTouches[input] == nil and not processed then\r\
		self.numUnsunkTouches = self.numUnsunkTouches + 1\r\
	end\r\
	self.fingerTouches[input] = processed\r\
end\r\
\r\
function ClickToMove:OnTouchChanged(input, processed)\r\
	if self.fingerTouches[input] == nil then\r\
		self.fingerTouches[input] = processed\r\
		if not processed then\r\
			self.numUnsunkTouches = self.numUnsunkTouches + 1\r\
		end\r\
	end\r\
end\r\
\r\
function ClickToMove:OnTouchEnded(input, processed)\r\
	if self.fingerTouches[input] ~= nil and self.fingerTouches[input] == false then\r\
		self.numUnsunkTouches = self.numUnsunkTouches - 1\r\
	end\r\
	self.fingerTouches[input] = nil\r\
end\r\
\r\
\r\
function ClickToMove:OnCharacterAdded(character)\r\
	self:DisconnectEvents()\r\
\r\
	self.inputBeganConn = UserInputService.InputBegan:Connect(function(input, processed)\r\
		if input.UserInputType == Enum.UserInputType.Touch then\r\
			self:OnTouchBegan(input, processed)\r\
		end\r\
\r\
		-- Cancel path when you use the keyboard controls if wasd is enabled.\r\
		if self.wasdEnabled and processed == false and input.UserInputType == Enum.UserInputType.Keyboard\r\
			and movementKeys[input.KeyCode] then\r\
			CleanupPath()\r\
			ClickToMoveDisplay.CancelFailureAnimation()\r\
		end\r\
		if input.UserInputType == Enum.UserInputType.MouseButton1 then\r\
			self.mouse1DownTime = tick()\r\
			self.mouse1DownPos = input.Position\r\
		end\r\
		if input.UserInputType == Enum.UserInputType.MouseButton2 then\r\
			self.mouse2DownTime = tick()\r\
			self.mouse2DownPos = input.Position\r\
		end\r\
	end)\r\
\r\
	self.inputChangedConn = UserInputService.InputChanged:Connect(function(input, processed)\r\
		if input.UserInputType == Enum.UserInputType.Touch then\r\
			self:OnTouchChanged(input, processed)\r\
		end\r\
	end)\r\
\r\
	self.inputEndedConn = UserInputService.InputEnded:Connect(function(input, processed)\r\
		if input.UserInputType == Enum.UserInputType.Touch then\r\
			self:OnTouchEnded(input, processed)\r\
		end\r\
\r\
		if input.UserInputType == Enum.UserInputType.MouseButton2 then\r\
			self.mouse2UpTime = tick()\r\
			local currPos: Vector3 = input.Position\r\
			-- We allow click to move during path following or if there is no keyboard movement\r\
			local allowed = ExistingPather or self.keyboardMoveVector.Magnitude <= 0\r\
			if self.mouse2UpTime - self.mouse2DownTime < 0.25 and (currPos - self.mouse2DownPos).magnitude < 5 and allowed then\r\
				local positions = {currPos}\r\
				OnTap(positions)\r\
			end\r\
		end\r\
	end)\r\
\r\
	self.tapConn = UserInputService.TouchTap:Connect(function(touchPositions, processed)\r\
		if not processed then\r\
			OnTap(touchPositions, nil, true)\r\
		end\r\
	end)\r\
\r\
	self.menuOpenedConnection = GuiService.MenuOpened:Connect(function()\r\
		CleanupPath()\r\
	end)\r\
\r\
	local function OnCharacterChildAdded(child)\r\
		if UserInputService.TouchEnabled then\r\
			if child:IsA('Tool') then\r\
				child.ManualActivationOnly = true\r\
			end\r\
		end\r\
		if child:IsA('Humanoid') " end)
pcall(function() I[249].Source ..= "then\r\
			DisconnectEvent(self.humanoidDiedConn)\r\
			self.humanoidDiedConn = child.Died:Connect(function()\r\
				if ExistingIndicator then\r\
					DebrisService:AddItem(ExistingIndicator.Model, 1)\r\
				end\r\
			end)\r\
		end\r\
	end\r\
\r\
	self.characterChildAddedConn = character.ChildAdded:Connect(function(child)\r\
		OnCharacterChildAdded(child)\r\
	end)\r\
	self.characterChildRemovedConn = character.ChildRemoved:Connect(function(child)\r\
		if UserInputService.TouchEnabled then\r\
			if child:IsA('Tool') then\r\
				child.ManualActivationOnly = false\r\
			end\r\
		end\r\
	end)\r\
	for _, child in pairs(character:GetChildren()) do\r\
		OnCharacterChildAdded(child)\r\
	end\r\
end\r\
\r\
function ClickToMove:Start()\r\
	self:Enable(true)\r\
end\r\
\r\
function ClickToMove:Stop()\r\
	self:Enable(false)\r\
end\r\
\r\
function ClickToMove:CleanupPath()\r\
	CleanupPath()\r\
end\r\
\r\
function ClickToMove:Enable(enable: boolean, enableWASD: boolean, touchJumpController)\r\
	if enable then\r\
		if not self.running then\r\
			if Player.Character then -- retro-listen\r\
				self:OnCharacterAdded(Player.Character)\r\
			end\r\
			self.onCharacterAddedConn = Player.CharacterAdded:Connect(function(char)\r\
				self:OnCharacterAdded(char)\r\
			end)\r\
			self.running = true\r\
		end\r\
		self.touchJumpController = touchJumpController\r\
		if self.touchJumpController then\r\
			self.touchJumpController:Enable(self.jumpEnabled)\r\
		end\r\
	else\r\
		if self.running then\r\
			self:DisconnectEvents()\r\
			CleanupPath()\r\
			-- Restore tool activation on shutdown\r\
			if UserInputService.TouchEnabled then\r\
				local character = Player.Character\r\
				if character then\r\
					for _, child in pairs(character:GetChildren()) do\r\
						if child:IsA('Tool') then\r\
							child.ManualActivationOnly = false\r\
						end\r\
					end\r\
				end\r\
			end\r\
			self.running = false\r\
		end\r\
		if self.touchJumpController and not self.jumpEnabled then\r\
			self.touchJumpController:Enable(true)\r\
		end\r\
		self.touchJumpController = nil\r\
	end\r\
\r\
	-- Extension for initializing Keyboard input as this class now derives from Keyboard\r\
	if UserInputService.KeyboardEnabled and enable ~= self.enabled then\r\
\r\
		self.forwardValue  = 0\r\
		self.backwardValue = 0\r\
		self.leftValue = 0\r\
		self.rightValue = 0\r\
\r\
		self.moveVector = ZERO_VECTOR3\r\
\r\
		if enable then\r\
			self:BindContextActions()\r\
			self:ConnectFocusEventListeners()\r\
		else\r\
			self:UnbindContextActions()\r\
			self:DisconnectFocusEventListeners()\r\
		end\r\
	end\r\
\r\
	self.wasdEnabled = enable and enableWASD or false\r\
	self.enabled = enable\r\
end\r\
\r\
function ClickToMove:OnRenderStepped(dt)\r\
	-- Reset jump\r\
	self.isJumping = false\r\
\r\
	-- Handle Pather\r\
	if ExistingPather then\r\
		-- Let the Pather update\r\
		ExistingPather:OnRenderStepped(dt)\r\
\r\
		-- If we still have a Pather, set the resulting actions\r\
		if ExistingPather then\r\
			-- Setup move (NOT relative to camera)\r\
			self.moveVector = ExistingPather.NextActionMoveDirection\r\
			self.moveVectorIsCameraRelative = false\r\
\r\
			-- Setup jump (but do NOT prevent the base Keayboard class from requesting jumps as well)\r\
			if ExistingPather.NextActionJump then\r\
				self.isJumping = true\r\
			end\r\
		else\r\
			self.moveVector = self.keyboardMoveVector\r\
			self.moveVectorIsCameraRelative = true\r\
		end\r\
	else\r\
		self.moveVector = self.keyboardMoveVector\r\
		self.moveVectorIsCameraRelative = true\r\
	end\r\
\r\
	-- Handle Keyboard's jump\r\
	if self.jumpRequested then\r\
		self.isJumping = true\r\
	end\r\
end\r\
\r\
-- Overrides Keyboard:UpdateMovement(inputState) to conditionally consider self.wasdEnabled and let OnRenderStepped handle the movement\r\
function ClickToMove:UpdateMovement(inputState)\r\
	if inputState == Enum.UserInputState.Cancel then\r\
		self.keyboardMoveVector = ZERO_VECTOR3\r\
	elseif self.wasdEnabled then\r\
		self.keyboardMoveVector = Vector3.new(self.leftValue + self.rightValue, 0, self.forwardValue + self.backwardValue)\r\
	end\r\
end\r\
\r\
-- Overrides Keyboard:UpdateJump() because jump is handled in OnRenderStepped\r\
function ClickToMove:UpdateJump()\r\
	-- Nothing to do (handled in OnRenderStepped)\r\
end\r\
\r\
--Public developer facing functions\r\
function ClickToMove:SetShowPath(value)\r\
	ShowPath = value\r\
end\r\
\r\
function ClickToMove:GetShowPath()\r\
	return ShowPath\r\
end\r\
\r\
function ClickToMove:SetWaypointTexture(texture)\r\
	ClickToMoveDisplay.SetWaypointTexture(texture)\r\
end\r\
\r\
function ClickToMove:GetWaypointTexture()\r\
	return ClickToMoveDisplay.GetWaypointTexture()\r\
end\r\
\r\
function ClickToMove:SetWaypointRadius(radius)\r\
	ClickToMoveDisplay.SetWaypointRadius(radius)\r\
end\r\
\r\
function ClickToMove:GetWaypointRadius()\r\
	return ClickToMoveDisplay.GetWaypointRadius()\r\
end\r\
\r\
function ClickToMove:SetEndWaypointTexture(texture)\r\
	ClickToMoveDisplay.SetEndWaypointTexture(texture)\r\
end\r\
\r\
function ClickToMove:GetEndWaypointTexture()\r\
	return ClickToMoveDisplay.GetEndWaypointTexture()\r\
end\r\
\r\
function ClickToMove:SetWaypointsAlwaysOnTop(alwaysOnTop)\r\
	ClickToMoveDisplay.SetWaypointsAlwaysOnTop(alwaysOnTop)\r\
end\r\
\r\
function ClickToMove:GetWaypointsAlwaysOnTop()\r\
	return ClickToMoveDisplay.GetWaypointsAlwaysOnTop()\r\
end\r\
\r\
function ClickToMove:SetFailureAnimationEnabled(enabled)\r\
	PlayFailureAnimation = enabled\r\
end\r\
\r\
function ClickToMove:GetFailureAnimationEnabled()\r\
	return PlayFailureAnimation\r\
end\r\
\r\
function ClickToMove:SetIgnoredPartsTag(tag)\r\
	UpdateIgnoreTag(tag)\r\
end\r\
\r\
function ClickToMove:GetIgnoredPartsTag()\r\
	return CurrentIgnoreTag\r\
end\r\
\r\
function ClickToMove:SetUseDirectPath(directPath)\r\
	UseDirectPath = directPath\r\
end\r\
\r\
function ClickToMove:GetUseDirectPath()\r\
	return UseDirectPath\r\
end\r\
\r\
function ClickToMove:SetAgentSizeIncreaseFactor(increaseFactorPercent: number)\r\
	AgentSizeIncreaseFactor = 1.0 + (increaseFactorPercent / 100.0)\r\
end\r\
\r\
function ClickToMove:GetAgentSizeIncreaseFactor()\r\
	return (AgentSizeIncreaseFactor - 1.0) * 100.0\r\
end\r\
\r\
function ClickToMove:SetUnreachableWaypointTimeout(timeoutInSec)\r\
	UnreachableWaypointTimeout = timeoutInSec\r\
end\r\
\r\
function ClickToMove:GetUnreachableWaypointTimeout()\r\
	return UnreachableWaypointTimeout\r\
end\r\
\r\
function ClickToMove:SetUserJumpEnabled(jumpEnabled)\r\
	self.jumpEnabled = jumpEnabled\r\
	if self.touchJumpController then\r\
		self.touchJumpController:Enable(jumpEnabled)\r\
	end\r\
end\r\
\r\
function ClickToMove:GetUserJumpEnabled()\r\
	return self.jumpEnabled\r\
end\r\
\r\
function ClickToMove:MoveTo(position, showPath, useDirectPath)\r\
	local character = Player.Character\r\
	if character == nil then\r\
		return false\r\
	end\r\
	local thisPather = Pather(position, Vector3.new(0, 1, 0), useDirectPath)\r\
	if thisPather and thisPather:IsValidPath() then\r\
		HandleMoveTo(thisPather, position, nil, character, showPath)\r\
		return true\r\
	end\r\
	return false\r\
end\r\
\r\
return ClickToMove\r\
" end)
I[250] = Instance.new("ModuleScript")
I[250].Name = "VRNavigation"
set(I[250], "Source", "")
pcall(function() I[250].Source ..= "--!nonstrict\r\
--!nolint GlobalUsedAsLocal\r\
\r\
--[[\r\
		VRNavigation\r\
--]]\r\
\r\
local VRService = game:GetService(\"VRService\")\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local RunService = game:GetService(\"RunService\")\r\
local Players = game:GetService(\"Players\")\r\
local PathfindingService = game:GetService(\"PathfindingService\")\r\
local ContextActionService = game:GetService(\"ContextActionService\")\r\
local StarterGui = game:GetService(\"StarterGui\")\r\
\r\
--local MasterControl = require(script.Parent)\r\
local PathDisplay = nil\r\
local LocalPlayer = Players.LocalPlayer\r\
\r\
--[[ Constants ]]--\r\
local RECALCULATE_PATH_THRESHOLD = 4\r\
local NO_PATH_THRESHOLD = 12\r\
local MAX_PATHING_DISTANCE = 200\r\
local POINT_REACHED_THRESHOLD = 1\r\
local OFFTRACK_TIME_THRESHOLD = 2\r\
local THUMBSTICK_DEADZONE = 0.22\r\
\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
local XZ_VECTOR3 = Vector3.new(1,0,1)\r\
\r\
--[[ Utility Functions ]]--\r\
local function IsFinite(num: number)\r\
	return num == num and num ~= 1/0 and num ~= -1/0\r\
end\r\
\r\
local function IsFiniteVector3(vec3)\r\
	return IsFinite(vec3.x) and IsFinite(vec3.y) and IsFinite(vec3.z)\r\
end\r\
\r\
local movementUpdateEvent = Instance.new(\"BindableEvent\")\r\
movementUpdateEvent.Name = \"MovementUpdate\"\r\
movementUpdateEvent.Parent = script\r\
\r\
coroutine.wrap(function()\r\
	local PathDisplayModule = script.Parent:WaitForChild(\"PathDisplay\")\r\
	if PathDisplayModule then\r\
		PathDisplay = require(PathDisplayModule)\r\
	end\r\
end)()\r\
\r\
\r\
--[[ The Class ]]--\r\
local BaseCharacterController = require(script.Parent:WaitForChild(\"BaseCharacterController\"))\r\
local VRNavigation = setmetatable({}, BaseCharacterController)\r\
VRNavigation.__index = VRNavigation\r\
\r\
function VRNavigation.new(CONTROL_ACTION_PRIORITY)\r\
	local self = setmetatable(BaseCharacterController.new() :: any, VRNavigation)\r\
\r\
	self.CONTROL_ACTION_PRIORITY = CONTROL_ACTION_PRIORITY\r\
\r\
	self.navigationRequestedConn = nil\r\
	self.heartbeatConn = nil\r\
\r\
	self.currentDestination = nil\r\
	self.currentPath = nil\r\
	self.currentPoints = nil\r\
	self.currentPointIdx = 0\r\
\r\
	self.expectedTimeToNextPoint = 0\r\
	self.timeReachedLastPoint = tick()\r\
	self.moving = false\r\
\r\
	self.isJumpBound = false\r\
	self.moveLatch = false\r\
\r\
	self.userCFrameEnabledConn = nil\r\
\r\
	return self\r\
end\r\
\r\
function VRNavigation:SetLaserPointerMode(mode)\r\
	pcall(function()\r\
		StarterGui:SetCore(\"VRLaserPointerMode\", mode)\r\
	end)\r\
end\r\
\r\
function VRNavigation:GetLocalHumanoid()\r\
	local character = LocalPlayer.Character\r\
	if not character then\r\
		return\r\
	end\r\
\r\
	for _, child in pairs(character:GetChildren()) do\r\
		if child:IsA(\"Humanoid\") then\r\
			return child\r\
		end\r\
	end\r\
	return nil\r\
end\r\
\r\
function VRNavigation:HasBothHandControllers()\r\
	return VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)\r\
end\r\
\r\
function VRNavigation:HasAnyHandControllers()\r\
	return VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)\r\
end\r\
\r\
function VRNavigation:IsMobileVR()\r\
	return UserInputService.TouchEnabled\r\
end\r\
\r\
function VRNavigation:HasGamepad()\r\
	return UserInputService.GamepadEnabled\r\
end\r\
\r\
function VRNavigation:ShouldUseNavigationLaser()\r\
	--Places where we use the navigation laser:\r\
	-- mobile VR with any number of hands tracked\r\
	-- desktop VR with only one hand tracked\r\
	-- desktop VR with no hands and no gamepad (i.e. with Oculus remote?)\r\
	--using an Xbox controller with a desktop VR headset means no laser since the user has a thumbstick.\r\
	--in the future, we should query thumbstick presence with a features API\r\
	if self:IsMobileVR() then\r\
		return true\r\
	else\r\
		if self:HasBothHandControllers() then\r\
			return false\r\
		end\r\
		if not self:HasAnyHandControllers() then\r\
			return not self:HasGamepad()\r\
		end\r\
		return true\r\
	end\r\
end\r\
\r\
\r\
\r\
function VRNavigation:StartFollowingPath(newPath)\r\
	currentPath = newPath\r\
	currentPoints = currentPath:GetPointCoordinates()\r\
	currentPointIdx = 1\r\
	moving = true\r\
\r\
	timeReachedLastPoint = tick()\r\
\r\
	local humanoid = self:GetLocalHumanoid()\r\
	if humanoid and humanoid.Torso and #currentPoints >= 1 then\r\
		local dist = (currentPoints[1] - humanoid.Torso.Position).magnitude\r\
		expectedTimeToNextPoint = dist / humanoid.WalkSpeed\r\
	end\r\
\r\
	movementUpdateEvent:Fire(\"targetPoint\", self.currentDestination)\r\
end\r\
\r\
function VRNavigation:GoToPoint(point)\r\
	currentPath = true\r\
	currentPoints = { point }\r\
	currentPointIdx = 1\r\
	moving = true\r\
\r\
	local humanoid = self:GetLocalHumanoid()\r\
	local distance = (humanoid.Torso.Position - point).magnitude\r\
	local estimatedTimeRemaining = distance / humanoid.WalkSpeed\r\
\r\
	timeReachedLastPoint = tick()\r\
	expectedTimeToNextPoint = estimatedTimeRemaining\r\
\r\
	movementUpdateEvent:Fire(\"targetPoint\", point)\r\
end\r\
\r\
function VRNavigation:StopFollowingPath()\r\
	currentPath = nil\r\
	currentPoints = nil\r\
	currentPointIdx = 0\r\
	moving = false\r\
	self.moveVector = ZERO_VECTOR3\r\
end\r\
\r\
function VRNavigation:TryComputePath(startPos: Vector3, destination: Vector3)\r\
	local numAttempts = 0\r\
	local newPath = nil\r\
\r\
	while not newPath and numAttempts < 5 do\r\
		newPath = PathfindingService:ComputeSmoothPathAsync(startPos, destination, MAX_PATHING_DISTANCE)\r\
		numAttempts = numAttempts + 1\r\
\r\
		if newPath.Status == Enum.PathStatus.ClosestNoPath or newPath.Status == Enum.PathStatus.ClosestOutOfRange then\r\
			newPath = nil\r\
			break\r\
		end\r\
\r\
		if newPath and newPath.Status == Enum.PathStatus.FailStartNotEmpty then\r\
			startPos = startPos + (destination - startPos).Unit\r\
			newPath = nil\r\
		end\r\
\r\
		if newPath and newPath.Status == Enum.PathStatus.FailFinishNotEmpty then\r\
			destination = destination + Vector3.new(0, 1, 0)\r\
			newPath = nil\r\
		end\r\
	end\r\
\r\
	return newPath\r\
end\r\
\r\
function VRNavigation:OnNavigationRequest(destinationCFrame: CFrame, inputUserCFrame: CFrame)\r\
	local destinationPosition = destinationCFrame.Position\r\
	local lastDestination = self.currentDestination\r\
\r\
	if not IsFiniteVector3(destinationPosition) then\r\
		return\r\
	end\r\
\r\
	self.currentDestination = destinationPosition\r\
\r\
	local humanoid = self:GetLocalHumanoid()\r\
	if not humanoid or not humanoid.Torso then\r\
		return\r\
	end\r\
\r\
	local currentPosition = humanoid.Torso.Position\r\
	local distanceToDestination = (self.currentDestination - currentPosition).magnitude\r\
\r\
	if distanceToDestination < NO_PATH_THRESHOLD then\r\
		self:GoToPoint(self.currentDestination)\r\
		return\r\
	end\r\
\r\
	if not lastDestination or (self.currentDestination - lastDestination).magnitude > RECALCULATE_PATH_THRESHOLD then\r\
		local newPath = self:TryComputePath(currentPosition, self.currentDestination)\r\
		if newPath then\r\
			self:StartFollowingPath(newPath)\r\
			if PathDisplay then\r\
				PathDisplay.setCurrentPoints(self.currentPoints)\r\
				PathDisplay.renderPath()\r\
			end\r\
		else\r\
			self:StopFollowingPath()\r\
			if PathDisplay then\r\
				PathDisplay.clearRenderedPath()\r\
			end\r\
		end\r\
	else\r\
		if moving then\r\
			self.currentPoints[#currentPoints] = self.currentDestination\r\
		else\r\
			self:GoToPoint(self.currentDestination)\r\
		end\r\
	end\r\
end\r\
\r\
function VRNavigation:OnJumpAction(actionName, inputState, inputObj)\r\
	if inputState == Enum.UserInputState.Begin then\r\
		self.isJumping = true\r\
	end\r\
	return Enum.ContextActionResult.Sink\r\
end\r\
function VRNavigation:BindJumpAction(active)\r\
	if active then\r\
		if not self.isJumpBound then\r\
			self.isJumpBound = true\r\
			ContextActionService:BindActionAtPriority(\"VRJumpAction\", (function() return self:OnJumpAction() end), false,\r\
				self.CONTROL_ACTION_PRIORITY, Enum.KeyCode.ButtonA)\r\
		end\r\
	else\r\
		if self.isJumpBound then\r\
			self.isJumpBound = false\r\
			ContextActionService:UnbindAction(\"VRJumpAction\")\r\
		end\r\
	end\r\
end\r\
\r\
function VRNavigation:ControlCharacterGamepad(actionName, inputState, inputObject)\r\
	if inputObject.KeyCode ~= Enum.KeyCode.Thumbstick1 then return end\r\
\r\
	if inputState == Enum.UserInputState.Cancel then\r\
		self.moveVector =  ZERO_VECTOR3\r\
		return\r\
	end\r\
\r\
	if inputState ~= Enum.UserInputState.End then\r\
		self:StopFollowingPath()\r\
		if PathDisplay then\r\
			PathDisplay.clearRenderedPath()\r\
		end\r\
\r\
		if self:ShouldUseNavigationLaser() then\r\
			self:BindJumpAction(true)\r\
			self:SetLaserPointerMode(\"Hidden\")\r\
		end\r\
\r\
		if inputObject.Position.magnitude > THUMBSTICK_DEADZONE then\r\
			self.moveVector = Vector3.new(inputObject.Position.X, 0, -inputObject.Position.Y)\r\
			if self.moveVector.magnitude > 0 then\r\
				self.moveVector = self.moveVector.unit * math.min(1, inputObject.Position.magnitude)\r\
			end\r\
\r\
			self.moveLatch = true\r\
		end\r\
	else\r\
		self.moveVector =  ZERO_VECTOR3\r\
\r\
		if self:ShouldUseNavigationLaser() then\r\
			self:BindJumpAction(false)\r\
			self:SetLaserPointerMode(\"Navigation\")\r\
		end\r\
\r\
		if self.moveLatch then\r\
			self.moveLatch = false\r\
			movementUpdateEvent:Fire(\"offtrack\")\r\
		end\r\
	end\r\
	return Enum.ContextActionResult.Sink\r\
end\r\
\r\
function VRNavigation:OnHeartbeat(dt)\r\
	local newMoveVector = self.moveVector\r\
	local humanoid = self:GetLocalHumanoid()\r\
	if not humanoid or not humanoid.Torso then\r\
		return\r\
	end\r\
\r\
	if self.moving and self.currentPoints then\r\
		local currentPosition = humanoid.Torso.Position\r\
		local goalPosition = currentPoints[1]\r\
		local vectorToGoal = (goalPosition - currentPosition) * XZ_VECTOR3\r\
		local moveDist = vectorToGoal.magnitude\r\
		local moveDir = vectorToGoal / moveDist\r\
\r\
		if moveDist < POINT_REACHED_THRESHOLD then\r\
			local estimatedTimeRemaining = 0\r\
			local prevPoint = currentPoints[1]\r\
			for i, point in pairs(currentPoints) do\r\
				if i ~= 1 then\r\
					local dist = (point - prevPoint).magnitude\r\
					prevPoint = point\r\
					estimatedTimeRemaining = estimatedTimeRemaining + (dist / humanoid.WalkSpeed)\r\
				end\r\
			end\r\
\r\
			table.remove(currentPoints, 1)\r\
			currentPointIdx = currentPointIdx + 1\r\
\r\
			if #currentPoints == 0 then\r\
				self:StopFollowingPath()\r\
				if PathDisplay then\r\
					PathDisplay.clearRenderedPath()\r\
				end\r\
				return\r\
			else\r\
				if PathDisplay then\r\
					PathDisplay.setCurrentPoints(currentPoints)\r\
					PathDisplay.renderPath()\r\
				end\r\
\r\
				local newGoal = currentPoints[1]\r\
				local distanceToGoal = (newGoal - currentPosition).magnitude\r\
				expectedTimeToNextPoint = distanceToGoal / humanoid.WalkSpeed\r\
				timeReachedLastPoint = tick()\r\
			end\r\
		else\r\
			local ignoreTable = {\r\
				(game.Players.LocalPlayer :: Player).Character,\r\
				workspace.CurrentCamera\r\
			}\r\
			local obstructRay = Ray.new(currentPosition - Vector3.new(0, 1, 0), moveDir * 3)\r\
			local obstructPart, obstructPoint, obstructNormal = workspace:FindPartOnRayWithIgnoreList(obstructRay, ignoreTable)\r\
\r\
			if obstructPart then\r\
				local heightOffset = Vector3.new(0, 100, 0)\r\
				local jumpCheckRay = Ray.new(obstructPoint + moveDir * 0.5 + heightOffset, -heightOffset)\r\
				local jumpCheckPart, jumpCheckPoint, jumpCheckNormal = workspace:FindPartOnRayWithIgnoreList(jumpCheckRay, ignoreTable)\r\
\r\
				local heightDifference = jumpCheckPoint.Y - currentPosition.Y\r\
				if heightDifference < 6 and heightDifference > -2 then\r\
					humanoid.Jump = true\r\
				end\r\
			end\r\
\r\
			local timeSinceLastPoint = tick() - timeReachedLastPoint\r\
			if timeSinceLastPoint > expectedTimeToNextPoint + OFFTRACK_TIME_THRESHOLD then\r\
				self:StopFollowingPath()\r\
				if PathDisplay then\r\
					PathDisplay.clearRenderedPath()\r\
				end\r\
\r\
				movementUpdateEvent:Fire(\"offtrack\")\r\
			end\r\
\r\
			newMoveVector = self.moveVector:Lerp(moveDir, dt * 10)\r\
		end\r\
	end\r\
\r\
	if IsFiniteVector3(newMoveVector) then\r\
		self.moveVector = newMoveVector\r\
	end\r\
end\r\
\r\
\r\
function VRNavigation:OnUserCFrameEnabled()\r\
	if self:ShouldUseNavigationLaser() then\r\
		self:BindJumpAction(false)\r\
		self:SetLaserPointerMode(\"Navigation\")\r\
	else\r\
		self:BindJumpAction(true)\r\
		self:SetLaserPointerMode(\"Hidden\")\r\
	end\r\
end\r\
\r\
function VRNavigation:Enable(enable)\r\
\r\
	self.moveVector = ZERO_VECTOR3\r\
	self.isJumping = false\r\
\r\
	if enable then\r\
		self.navigationRequestedConn = VRService.NavigationRequested:Connect(function(destinationCFrame, inputUserCFrame) self:OnNavigationRequest(destinationCFrame, inputUserCFrame) end)\r\
		self.heartbeatConn = RunService.Heartbeat:Connect(function(dt) self:OnHeartbeat(dt) end)\r\
\r\
		ContextActionService:BindAction(\"MoveThumbstick\", (function(actionName, inputState, inputObject) return self:ControlCharacterGamepad(actionName, inputState, inputObject) end),\r\
			false, self.CONTROL_ACTION_PRIORITY, Enum.KeyCode.Thumbstick1)\r\
		ContextActionService:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)\r\
\r\
		self.userCFrameEnabledConn = VRService.UserCFrameEnabled:Connect(function() self:OnUserCFrameEnabled() end)\r\
		self:OnUserCFrameEnabled()\r\
\r\
		VRService:SetTouchpadMode(Enum.VRTouchpad.Left, Enum.VRTouchpadMode.VirtualThumbstick)\r\
		VRService:SetTouchpadMode(Enum.VRTouchpad.Right, Enum.VRTouchpadMode.ABXY)\r\
\r\
		self.enabled = true\r\
	else\r\
		-- Disable\r\
		self:StopFollowingPath()\r\
\r\
		ContextActionService:UnbindAction(\"MoveThumbstick\")\r\
		ContextActionService:UnbindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)\r\
\r\
		self:BindJumpAction(false)\r\
		self:SetLaserPointerMode(\"Disabled\")\r\
\r\
		if self.navigationRequestedConn then\r\
			self.navigationRequestedConn:Disconnect()\r\
			self.navigationRequestedConn = nil\r\
		end\r\
		if self.heartbeatConn then\r\
			self.heartbeatConn:Disconnect()\r\
			self.heartbeatConn = nil\r\
		end\r\
		if self.userCFrameEnabledConn then\r\
			self.userCFrameEnabledConn:Disconnect()\r\
			self.userCFrameEnabledConn = nil\r\
		end\r\
		self.enabled = false\r\
	end\r\
end\r\
\r\
return VRNavigation\r\
" end)
I[251] = Instance.new("ModuleScript")
I[251].Name = "ClickToMoveDisplay"
set(I[251], "Source", "")
pcall(function() I[251].Source ..= "--!nonstrict\r\
local ClickToMoveDisplay = {}\r\
\r\
local FAILURE_ANIMATION_ID = \"rbxassetid://2874840706\"\r\
\r\
local TrailDotIcon = \"rbxasset://textures/ui/traildot.png\"\r\
local EndWaypointIcon = \"rbxasset://textures/ui/waypoint.png\"\r\
\r\
local WaypointsAlwaysOnTop = false\r\
\r\
local WAYPOINT_INCLUDE_FACTOR = 2\r\
local LAST_DOT_DISTANCE = 3\r\
\r\
local WAYPOINT_BILLBOARD_SIZE = UDim2.new(0, 1.68 * 25, 0, 2 * 25)\r\
\r\
local ENDWAYPOINT_SIZE_OFFSET_MIN = Vector2.new(0, 0.5)\r\
local ENDWAYPOINT_SIZE_OFFSET_MAX = Vector2.new(0, 1)\r\
\r\
local FAIL_WAYPOINT_SIZE_OFFSET_CENTER = Vector2.new(0, 0.5)\r\
local FAIL_WAYPOINT_SIZE_OFFSET_LEFT = Vector2.new(0.1, 0.5)\r\
local FAIL_WAYPOINT_SIZE_OFFSET_RIGHT = Vector2.new(-0.1, 0.5)\r\
\r\
local FAILURE_TWEEN_LENGTH = 0.125\r\
local FAILURE_TWEEN_COUNT = 4\r\
\r\
local TWEEN_WAYPOINT_THRESHOLD = 5\r\
\r\
local TRAIL_DOT_PARENT_NAME = \"ClickToMoveDisplay\"\r\
\r\
local TrailDotSize = Vector2.new(1.5, 1.5)\r\
\r\
local TRAIL_DOT_MIN_SCALE = 1\r\
local TRAIL_DOT_MIN_DISTANCE = 10\r\
local TRAIL_DOT_MAX_SCALE = 2.5\r\
local TRAIL_DOT_MAX_DISTANCE = 100\r\
\r\
local PlayersService = game:GetService(\"Players\")\r\
local TweenService = game:GetService(\"TweenService\")\r\
local RunService = game:GetService(\"RunService\")\r\
local Workspace = game:GetService(\"Workspace\")\r\
\r\
local LocalPlayer = PlayersService.LocalPlayer\r\
\r\
local function CreateWaypointTemplates()\r\
	local TrailDotTemplate = Instance.new(\"Part\")\r\
	TrailDotTemplate.Size = Vector3.new(1, 1, 1)\r\
	TrailDotTemplate.Anchored = true\r\
	TrailDotTemplate.CanCollide = false\r\
	TrailDotTemplate.Name = \"TrailDot\"\r\
	TrailDotTemplate.Transparency = 1\r\
	local TrailDotImage = Instance.new(\"ImageHandleAdornment\")\r\
	TrailDotImage.Name = \"TrailDotImage\"\r\
	TrailDotImage.Size = TrailDotSize\r\
	TrailDotImage.SizeRelativeOffset = Vector3.new(0, 0, -0.1)\r\
	TrailDotImage.AlwaysOnTop = WaypointsAlwaysOnTop\r\
	TrailDotImage.Image = TrailDotIcon\r\
	TrailDotImage.Adornee = TrailDotTemplate\r\
	TrailDotImage.Parent = TrailDotTemplate\r\
\r\
	local EndWaypointTemplate = Instance.new(\"Part\")\r\
	EndWaypointTemplate.Size = Vector3.new(2, 2, 2)\r\
	EndWaypointTemplate.Anchored = true\r\
	EndWaypointTemplate.CanCollide = false\r\
	EndWaypointTemplate.Name = \"EndWaypoint\"\r\
	EndWaypointTemplate.Transparency = 1\r\
	local EndWaypointImage = Instance.new(\"ImageHandleAdornment\")\r\
	EndWaypointImage.Name = \"TrailDotImage\"\r\
	EndWaypointImage.Size = TrailDotSize\r\
	EndWaypointImage.SizeRelativeOffset = Vector3.new(0, 0, -0.1)\r\
	EndWaypointImage.AlwaysOnTop = WaypointsAlwaysOnTop\r\
	EndWaypointImage.Image = TrailDotIcon\r\
	EndWaypointImage.Adornee = EndWaypointTemplate\r\
	EndWaypointImage.Parent = EndWaypointTemplate\r\
	local EndWaypointBillboard = Instance.new(\"BillboardGui\")\r\
	EndWaypointBillboard.Name = \"EndWaypointBillboard\"\r\
	EndWaypointBillboard.Size = WAYPOINT_BILLBOARD_SIZE\r\
	EndWaypointBillboard.LightInfluence = 0\r\
	EndWaypointBillboard.SizeOffset = ENDWAYPOINT_SIZE_OFFSET_MIN\r\
	EndWaypointBillboard.AlwaysOnTop = true\r\
	EndWaypointBillboard.Adornee = EndWaypointTemplate\r\
	EndWaypointBillboard.Parent = EndWaypointTemplate\r\
	local EndWaypointImageLabel = Instance.new(\"ImageLabel\")\r\
	EndWaypointImageLabel.Image = EndWaypointIcon\r\
	EndWaypointImageLabel.BackgroundTransparency = 1\r\
	EndWaypointImageLabel.Size = UDim2.new(1, 0, 1, 0)\r\
	EndWaypointImageLabel.Parent = EndWaypointBillboard\r\
\r\
\r\
	local FailureWaypointTemplate = Instance.new(\"Part\")\r\
	FailureWaypointTemplate.Size = Vector3.new(2, 2, 2)\r\
	FailureWaypointTemplate.Anchored = true\r\
	FailureWaypointTemplate.CanCollide = false\r\
	FailureWaypointTemplate.Name = \"FailureWaypoint\"\r\
	FailureWaypointTemplate.Transparency = 1\r\
	local FailureWaypointImage = Instance.new(\"ImageHandleAdornment\")\r\
	FailureWaypointImage.Name = \"TrailDotImage\"\r\
	FailureWaypointImage.Size = TrailDotSize\r\
	FailureWaypointImage.SizeRelativeOffset = Vector3.new(0, 0, -0.1)\r\
	FailureWaypointImage.AlwaysOnTop = WaypointsAlwaysOnTop\r\
	FailureWaypointImage.Image = TrailDotIcon\r\
	FailureWaypointImage.Adornee = FailureWaypointTemplate\r\
	FailureWaypointImage.Parent = FailureWaypointTemplate\r\
	local FailureWaypointBillboard = Instance.new(\"BillboardGui\")\r\
	FailureWaypointBillboard.Name = \"FailureWaypointBillboard\"\r\
	FailureWaypointBillboard.Size = WAYPOINT_BILLBOARD_SIZE\r\
	FailureWaypointBillboard.LightInfluence = 0\r\
	FailureWaypointBillboard.SizeOffset = FAIL_WAYPOINT_SIZE_OFFSET_CENTER\r\
	FailureWaypointBillboard.AlwaysOnTop = true\r\
	FailureWaypointBillboard.Adornee = FailureWaypointTemplate\r\
	FailureWaypointBillboard.Parent = FailureWaypointTemplate\r\
	local FailureWaypointFrame = Instance.new(\"Frame\")\r\
	FailureWaypointFrame.BackgroundTransparency = 1\r\
	FailureWaypointFrame.Size = UDim2.new(0, 0, 0, 0)\r\
	FailureWaypointFrame.Position = UDim2.new(0.5, 0, 1, 0)\r\
	FailureWaypointFrame.Parent = FailureWaypointBillboard\r\
	local FailureWaypointImageLabel = Instance.new(\"ImageLabel\")\r\
	FailureWaypointImageLabel.Image = EndWaypointIcon\r\
	FailureWaypointImageLabel.BackgroundTransparency = 1\r\
	FailureWaypointImageLabel.Position = UDim2.new(\r\
		0, -WAYPOINT_BILLBOARD_SIZE.X.Offset/2, 0, -WAYPOINT_BILLBOARD_SIZE.Y.Offset\r\
	)\r\
	FailureWaypointImageLabel.Size = WAYPOINT_BILLBOARD_SIZE\r\
	FailureWaypointImageLabel.Parent = FailureWaypointFrame\r\
\r\
	return TrailDotTemplate, EndWaypointTemplate, FailureWaypointTemplate\r\
end\r\
\r\
local TrailDotTemplate, EndWaypointTemplate, FailureWaypointTemplate = CreateWaypointTemplates()\r\
\r\
local function getTrailDotParent()\r\
	local camera = Workspace.CurrentCamera\r\
	local trailParent = camera:FindFirstChild(TRAIL_DOT_PARENT_NAME)\r\
	if not trailParent then\r\
		trailParent = Instance.new(\"Model\")\r\
		trailParent.Name = TRAIL_DOT_PARENT_NAME\r\
		trailParent.Parent = camera\r\
	end\r\
	return trailParent\r\
end\r\
\r\
local function placePathWaypoint(waypointModel, position: Vector3)\r\
	local ray = Ray.new(position + Vector3.new(0, 2.5, 0), Vector3.new(0, -10, 0))\r\
	local hitPart, hitPoint, hitNormal = Workspace:FindPartOnRayWithIgnoreList(\r\
		ray,\r\
		{ Workspace.CurrentCamera, LocalPlayer.Character }\r\
	)\r\
	if hitPart then\r\
		waypointModel.CFrame = CFrame.new(hitPoint, hitPoint + hitNormal)\r\
		waypointModel.Parent = getTrailDotParent()\r\
	end\r\
end\r\
\r\
local TrailDot = {}\r\
TrailDot.__index = TrailDot\r\
\r\
function TrailDot:Destroy()\r\
	self.DisplayModel:Destroy()\r\
end\r\
\r\
function TrailDot:NewDisplayModel(position)\r\
	local newDisplayModel: Part = TrailDotTemplate:Clone()\r\
	placePathWaypoint(newDisplayModel, position)\r\
	return newDisplayModel\r\
end\r\
\r\
function TrailDot.new(position, closestWaypoint)\r\
	local self = setmetatable({}, TrailDot)\r\
\r\
	self.DisplayModel = self:NewDisplayModel(position)\r\
	self.ClosestWayPoint = closestWaypoint\r\
\r\
	return self\r\
end\r\
\r\
local EndWaypoint = {}\r\
EndWaypoint.__index = EndWaypoint\r\
\r\
function EndWaypoint:Destroy()\r\
	self.Destroyed = true\r\
	self.Tween:Cancel()\r\
	self.DisplayModel:Destroy()\r\
end\r\
\r\
function EndWaypoint:NewDisplayModel(position)\r\
	local newDisplayModel: Part = EndWaypointTemplate:Clone()\r\
	placePathWaypoint(newDisplayModel, position)\r\
	return newDisplayModel\r\
end\r\
\r\
function EndWaypoint:CreateTween()\r\
	local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, true)\r\
	local tween = TweenService:Create(\r\
		self.DisplayModel.EndWaypointBillboard,\r\
		tweenInfo,\r\
		{ SizeOffset = ENDWAYPOINT_SIZE_OFFSET_MAX }\r\
	)\r\
	tween:Play()\r\
	return tween\r\
end\r\
\r\
function EndWaypoint:TweenInFrom(originalPosition: Vector3)\r\
	local currentPositon: Vector3 = self.DisplayModel.Position\r\
	local studsOffset = originalPosition - currentPositon\r\
	self.DisplayModel.EndWaypointBillboard.StudsOffset = Vector3.new(0, studsOffset.Y, 0)\r\
	local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)\r\
	local tween = TweenService:Create(\r\
		self.DisplayModel.EndWaypointBillboard,\r\
		tweenInfo,\r\
		{ StudsOffset = Vector3.new(0, 0, 0) }\r\
	)\r\
	tween:Play()\r\
	return tween\r\
end\r\
\r\
function EndWaypoint.new(position: Vector3, closestWaypoint: number?, originalPosition: Vector3?)\r\
	local self = setmetatable({}, EndWaypoint)\r\
\r\
	self.DisplayModel = self:NewDisplayModel(position)\r\
	self.Destroyed = false\r\
	if originalPosition and (originalPosition - position).Magnitude > TWEEN_WAYPOINT_THRESHOLD then\r\
		self.Tween = self:TweenInFrom(originalPosition)\r\
		coroutine.wrap(function()\r\
			self.Tween.Completed:Wait()\r\
			if not self.Destroyed then\r\
				self.Tween = self:CreateTween()\r\
			end\r\
		end)()\r\
	else\r\
		self.Tween = self:CreateTween()\r\
	end\r\
	self.ClosestWayPoint = closestWaypoint\r\
\r\
	return self\r\
end\r\
\r\
local FailureWaypoint = {}\r\
FailureWaypoint.__index = FailureWaypoint\r\
\r\
function FailureWaypoint:Hide()\r\
	self.DisplayModel.Parent = nil\r\
end\r\
\r\
function FailureWaypoint:Destroy()\r\
	self.DisplayModel:Destroy()\r\
end\r\
\r\
function FailureWaypoint:NewDisplayModel(position)\r\
	local newDisplayModel: Part = FailureWaypointTemplate:Clone()\r\
	placePathWaypoint(newDisplayModel, position)\r\
	local ray = Ray.new(position + Vector3.new(0, 2.5, 0), Vector3.new(0, -10, 0))\r\
	local hitPart, hitPoint, hitNormal = Workspace:FindPartOnRayWithIgnoreList(\r\
		ray, { Workspace.CurrentCamera, LocalPlayer.Character }\r\
	)\r\
	if hitPart then\r\
		newDisplayModel.CFrame = CFrame.new(hitPoint, hitPoint + hitNormal)\r\
		newDisplayModel.Parent = getTrailDotParent()\r\
	end\r\
	return newDisplayModel\r\
end\r\
\r\
function FailureWaypoint:RunFailureTween()\r\
	wait(FAILURE_TWEEN_LENGTH) -- Delay one tween length betfore starting tweening\r\
	-- Tween out from center\r\
	local tweenInfo = TweenInfo.new(FAILURE_TWEEN_LENGTH/2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)\r\
	local tweenLeft = TweenService:Create(self.DisplayModel.FailureWaypointBillboard, tweenInfo,\r\
		{ SizeOffset = FAIL_WAYPOINT_SIZE_OFFSET_LEFT })\r\
	tweenLeft:Play()\r\
\r\
	local tweenLeftRoation = TweenService:Create(self.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo,\r\
		{ Rotation = 10 })\r\
	tweenLeftRoation:Play()\r\
\r\
	tweenLeft.Completed:wait()\r\
\r\
	-- Tween back and forth\r\
	tweenInfo = TweenInfo.new(FAILURE_TWEEN_LENGTH, Enum.EasingStyle.Sine, Enum.EasingDirection.Out,\r\
		FAILURE_TWEEN_COUNT - 1, true)\r\
	local tweenSideToSide = TweenService:Create(self.DisplayModel.FailureWaypointBillboard, tweenInfo,\r\
		{ SizeOffset = FAIL_WAYPOINT_SIZE_OFFSET_RIGHT})\r\
	tweenSideToSide:Play()\r\
\r\
	-- Tween flash dark and roate left and right\r\
	tweenInfo = TweenInfo.new(FAILURE_TWEEN_LENGTH, Enum.EasingStyle.Sine, Enum.EasingDirection.Out,\r\
		FAILURE_TWEEN_COUNT - 1, true)\r\
	local tweenFlash = TweenService:Create(self.DisplayModel.FailureWaypointBillboard.Frame.ImageLabel, tweenInfo,\r\
		{ ImageColor3 = Color3.new(0.75, 0.75, 0.75)})\r\
	tweenFlash:Play()\r\
\r\
	local tweenRotate = TweenService:Create(self.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo,\r\
		{ Rotation = -10 })\r\
	tweenRotate:Play()\r\
\r\
	tweenSideToSide.Completed:wait()\r\
\r\
	-- Tween back to center\r\
	tweenInfo = TweenInfo.new(FAILURE_TWEEN_LENGTH/2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)\r\
	local tweenCenter = TweenService:Create(self.DisplayModel.FailureWaypointBillboard, tweenInfo,\r\
		{ SizeOffset = FAIL_WAYPOINT_SIZE_OFFSET_CENTER })\r\
	tweenCenter:Play()\r\
\r\
	local tweenRoation = TweenService:Create(self.DisplayModel.FailureWaypointBillboard.Frame, tweenInfo,\r\
		{ Rotation = 0 })\r\
	tweenRoation:Play()\r\
\r\
	tweenCenter.Completed:wait()\r\
\r\
	wait(FAILURE_TWEEN_LENGTH) -- Delay one tween length betfore removing\r\
end\r\
\r\
function FailureWaypoint.new(position)\r\
	local self = setmetatable({}, FailureWaypoint)\r\
\r\
	self.DisplayModel = self:NewDisplayModel(position)\r\
\r\
	return self\r\
end\r\
\r\
local failureAnimation = Instance.new(\"Animation\")\r\
failureAnimation.AnimationId = FAILURE_ANIMATION_ID\r\
\r\
local lastHumanoid = nil\r\
local lastFailureAnimationTrack: AnimationTrack? = nil\r\
\r\
local function getFailureAnimationTrack(myHumanoid)\r\
	if myHumanoid == lastHumanoid then\r\
		return lastFailureAnimationTrack\r\
	end\r\
	lastFailureAnimationTrack = myHumanoid:LoadAnimation(failureAnimation)\r\
	assert(lastFailureAnimationTrack, \"\")\r\
	lastFailureAnimationTrack.Priority = Enum.AnimationPriority.Action\r\
	lastFailureAnimationTrack.Looped = false\r\
	return lastFailureAnimationTrack\r\
end\r\
\r\
local function findPlayerHumanoid()\r\
	local character = LocalPlayer.Character\r\
	if character then\r\
		return character:FindFirstChildOfClass(\"Humanoid\")\r\
	end\r\
end\r\
\r\
local function createTrailDots(wayPoints: {PathWaypoint}, originalEndWaypoint: Vector3)\r\
	local newTrailDots = {}\r\
	local count = 1\r\
	for i = 1, #wayPoints - 1 do\r\
		local closeToEnd = (wayPoints[i].Position - wayPoints[#wayPoints].Position).Magnitude < LAST_DOT_DISTANCE\r\
		local includeWaypoint = i % WAYPOINT_INCLUDE_FACTOR == 0 and not closeToEnd\r\
		if includeWaypoint then\r\
			local trailDot = TrailDot.new(wayPoints[i].Position, i)\r\
			newTrailDots[count] = trailDot\r\
			count = count + 1\r\
		end\r\
	end\r\
\r\
	local newEndWaypoint = EndWaypoint.new(wayPoints[#wayPoints].Position, #wayPoints, originalEndWaypoint)\r\
	table.insert(newTrailDots, newEndWaypoint)\r\
\r\
	local reversedTrailDots = {}\r\
	count = 1\r\
	for i = #newTrailDots, 1, -1 do\r\
		reversedTrailDots[count] = newTrailDots[i]\r\
		count = count + 1\r\
	end\r\
	return reversedTrailDots\r\
end\r\
\r\
local function getTrailDotScale(distanceToCamera: number, defaultSize: Vector2)\r\
	local rangeLength = TRAIL_DOT_MAX_DISTANCE - TRAIL_DOT_MIN_DISTANCE\r\
	local inRangePoint = math.clamp(distanceToCamera - TRAIL_DOT_MIN_DISTANCE, 0, rangeLength)/rangeLength\r\
	local scale = TRAIL_DOT_MIN_SCALE + (TRAIL_DOT_MAX_SCALE - TRAIL_DOT_MIN_SCALE)*inRangePoint\r\
	return defaultSize * scale\r\
end\r\
\r\
local createPathCount = 0\r\
-- originalEndWaypoint is optional, causes the waypoint to tween from that position.\r\
function ClickToMoveDisplay.CreatePathDisplay(wayPoints, originalEndWaypoint)\r\
	createPathCount = createPathCount + 1\r\
	local trailDots = createTrailDots(wayPoints, originalEndWaypoint)\r\
\r\
	local function removePathBeforePoint(wayPointNumber)\r\
		-- kill all trailDots before and at wayPointNumber\r\
		for i = #trailDots, 1, -1 do\r\
			local trailDot = trailDots[i]\r\
			if trailDot.ClosestWayPoint <= wayPointNumber then\r\
				trailDot:Destroy()\r\
				trailDots[i] = nil\r\
			else\r\
				break\r\
			end\r\
		end\r\
	end\r\
\r\
	local reiszeTrailDotsUpdateName = \"ClickToMoveResizeTrail\" ..createPathCount\r\
	local function resizeTrailDots()\r\
		if #trailDots == 0 then\r\
			RunService:UnbindFromRenderStep(reiszeTrailDotsUpdateName)\r\
			return\r\
		end\r\
		local cameraPos = Workspace.CurrentCamera.CFrame.p\r\
		for i = 1, #trailDots do\r\
			local trailDotImage: ImageHandleAdornment = trailDots[i].DisplayModel:FindFirstChild(\"TrailDotImage\")\r\
			if trailDotImage then\r\
				local distanceToCamera = (trailDots[i].DisplayModel.Position - cameraPos).Magnitude\r\
				trailDotImage.Size = getTrailDotScale(distanceToCamera, TrailDotSize)\r\
			end\r\
		end\r\
	end\r\
	RunService:BindToRenderStep(reiszeTrailDotsUpdateName, Enum.RenderPriority.Camera.Value - 1, resizeTrailDots)\r\
\r\
	local function removePath()\r\
		removePathBeforePoint(#wayPoints)\r\
	end\r\
\r\
	return removePath, removePathBeforePoint\r\
end\r\
\r\
local lastFailureWaypoint = nil\r\
function ClickToMoveDisplay.DisplayFailureWaypoint(position)\r\
	if lastFailureWaypoint then\r\
		lastFailureWaypoint:Hide()\r\
	end\r\
	local failureWaypoint = FailureWaypoint.new(position)\r\
	lastFailureWaypoint = failureWaypoint\r\
	coroutine.wrap(function()\r\
		failureWaypoint:RunFailureTween()\r\
		failureWaypoint:Destroy()\r\
		failureWaypoint = nil\r\
	end)()\r\
end\r\
\r\
function ClickToMoveDisplay.CreateEndWaypoint(position)\r\
	return EndWaypoint.new(position)\r\
end\r\
\r\
function ClickToMoveDisplay.PlayFailureAnimation()\r\
	local myHumanoid = findPlayerHumanoid()\r\
	if myHumanoid then\r\
		local animationTrack = getFailureAnimationTrack(myHumanoid)\r\
		animationTrack:Play()\r\
	end\r\
end\r\
\r\
function ClickToMoveDisplay.CancelFailureAnimation()\r\
	if lastFailureAnimationTrack ~= nil and lastFailureAnimationTrack.IsPlaying then\r\
		lastFailureAnimationTrack:Stop()\r\
	end\r\
end\r\
\r\
function ClickToMoveDisplay.SetWaypointTexture(texture)\r\
	TrailDotIcon = texture\r\
	TrailDotTemplate, EndWaypointTemplate, FailureWaypointTemplate = CreateWaypointTemplates()\r\
end\r\
\r\
function ClickToMoveDisplay.GetWaypointTexture()\r\
	return TrailDotIcon\r\
end\r\
\r\
function ClickToMoveDisplay.SetWaypointRadius(radius)\r\
	TrailDotSize = Vector2.new(radius, radius)\r\
	TrailDotTemplate, EndWaypointTemplate, FailureWaypointTemplate = CreateWaypointTemplates()\r\
end\r\
\r\
function ClickToMoveDisplay.GetWaypointRadius()\r\
	return TrailDotSize.X\r\
end\r\
\r\
function ClickToMoveDisplay.SetEndWaypointTexture(texture)\r\
	EndWaypointIcon = texture\r\
	TrailDotTemplate, EndWaypointTemplate, FailureWaypointTemplate = CreateWaypointTemplates()\r\
end\r\
\r\
function ClickToMoveDisplay.GetEndWaypointTexture()\r\
	return EndWaypointIcon\r\
end\r\
\r\
function ClickToMoveDisplay.SetWaypointsAlwaysOnTop(alwaysOnTop)\r\
	WaypointsAlwaysOnTop = alwaysOnTop\r\
	TrailDotTemplate, EndWaypointTemplate, FailureWaypointTemplate = CreateWaypointTemplates()\r\
end\r\
\r\
function ClickToMoveDisplay.GetWaypointsAlwaysOnTop()\r\
	return WaypointsAlwaysOnTop\r\
end\r\
\r\
return ClickToMoveDisplay\r\
" end)
I[252] = Instance.new("ModuleScript")
I[252].Name = "TouchJump"
set(I[252], "Source", "")
pcall(function() I[252].Source ..= "--!nonstrict\r\
--[[\r\
	// FileName: TouchJump\r\
	// Version 1.0\r\
	// Written by: jmargh\r\
	// Description: Implements jump controls for touch devices. Use with Thumbstick and Thumbpad\r\
--]]\r\
\r\
local Players = game:GetService(\"Players\")\r\
local GuiService = game:GetService(\"GuiService\")\r\
\r\
--[[ Constants ]]--\r\
local TOUCH_CONTROL_SHEET = \"rbxasset://textures/ui/Input/TouchControlsSheetV2.png\"\r\
\r\
--[[ The Module ]]--\r\
local BaseCharacterController = require(script.Parent:WaitForChild(\"BaseCharacterController\"))\r\
local TouchJump = setmetatable({}, BaseCharacterController)\r\
TouchJump.__index = TouchJump\r\
\r\
function TouchJump.new()\r\
	local self = setmetatable(BaseCharacterController.new() :: any, TouchJump)\r\
\r\
	self.parentUIFrame = nil\r\
	self.jumpButton = nil\r\
	self.characterAddedConn = nil\r\
	self.humanoidStateEnabledChangedConn = nil\r\
	self.humanoidJumpPowerConn = nil\r\
	self.humanoidParentConn = nil\r\
	self.externallyEnabled = false\r\
	self.jumpPower = 0\r\
	self.jumpStateEnabled = true\r\
	self.isJumping = false\r\
	self.humanoid = nil -- saved reference because property change connections are made using it\r\
\r\
	return self\r\
end\r\
\r\
function TouchJump:EnableButton(enable)\r\
	if enable then\r\
		if not self.jumpButton then\r\
			self:Create()\r\
		end\r\
		local humanoid = Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChildOfClass(\"Humanoid\")\r\
		if humanoid and self.externallyEnabled then\r\
			if self.externallyEnabled then\r\
				if humanoid.JumpPower > 0 then\r\
					self.jumpButton.Visible = true\r\
				end\r\
			end\r\
		end\r\
	else\r\
		self.jumpButton.Visible = false\r\
		self.isJumping = false\r\
		self.jumpButton.ImageRectOffset = Vector2.new(1, 146)\r\
	end\r\
end\r\
\r\
function TouchJump:UpdateEnabled()\r\
	if self.jumpPower > 0 and self.jumpStateEnabled then\r\
		self:EnableButton(true)\r\
	else\r\
		self:EnableButton(false)\r\
	end\r\
end\r\
\r\
function TouchJump:HumanoidChanged(prop)\r\
	local humanoid = Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChildOfClass(\"Humanoid\")\r\
	if humanoid then\r\
		if prop == \"JumpPower\" then\r\
			self.jumpPower =  humanoid.JumpPower\r\
			self:UpdateEnabled()\r\
		elseif prop == \"Parent\" then\r\
			if not humanoid.Parent then\r\
				self.humanoidChangeConn:Disconnect()\r\
			end\r\
		end\r\
	end\r\
end\r\
\r\
function TouchJump:HumanoidStateEnabledChanged(state, isEnabled)\r\
	if state == Enum.HumanoidStateType.Jumping then\r\
		self.jumpStateEnabled = isEnabled\r\
		self:UpdateEnabled()\r\
	end\r\
end\r\
\r\
function TouchJump:CharacterAdded(char)\r\
	if self.humanoidChangeConn then\r\
		self.humanoidChangeConn:Disconnect()\r\
		self.humanoidChangeConn = nil\r\
	end\r\
\r\
	self.humanoid = char:FindFirstChildOfClass(\"Humanoid\")\r\
	while not self.humanoid do\r\
		char.ChildAdded:wait()\r\
		self.humanoid = char:FindFirstChildOfClass(\"Humanoid\")\r\
	end\r\
\r\
	self.humanoidJumpPowerConn = self.humanoid:GetPropertyChangedSignal(\"JumpPower\"):Connect(function()\r\
		self.jumpPower =  self.humanoid.JumpPower\r\
		self:UpdateEnabled()\r\
	end)\r\
\r\
	self.humanoidParentConn = self.humanoid:GetPropertyChangedSignal(\"Parent\"):Connect(function()\r\
		if not self.humanoid.Parent then\r\
			self.humanoidJumpPowerConn:Disconnect()\r\
			self.humanoidJumpPowerConn = nil\r\
			self.humanoidParentConn:Disconnect()\r\
			self.humanoidParentConn = nil\r\
		end\r\
	end)\r\
\r\
	self.humanoidStateEnabledChangedConn = self.humanoid.StateEnabledChanged:Connect(function(state, enabled)\r\
		self:HumanoidStateEnabledChanged(state, enabled)\r\
	end)\r\
\r\
	self.jumpPower = self.humanoid.JumpPower\r\
	self.jumpStateEnabled = self.humanoid:GetStateEnabled(Enum.HumanoidStateType.Jumping)\r\
	self:UpdateEnabled()\r\
end\r\
\r\
function TouchJump:SetupCharacterAddedFunction()\r\
	self.characterAddedConn = Players.LocalPlayer.CharacterAdded:Connect(function(char)\r\
		self:CharacterAdded(char)\r\
	end)\r\
	if Players.LocalPlayer.Character then\r\
		self:CharacterAdded(Players.LocalPlayer.Character)\r\
	end\r\
end\r\
\r\
function TouchJump:Enable(enable, parentFrame)\r\
	if parentFrame then\r\
		self.parentUIFrame = parentFrame\r\
	end\r\
	self.externallyEnabled = enable\r\
	self:EnableButton(enable)\r\
end\r\
\r\
function TouchJump:Create()\r\
	if not self.parentUIFrame then\r\
		return\r\
	end\r\
\r\
	if self.jumpButton then\r\
		self.jumpButton:Destroy()\r\
		self.jumpButton = nil\r\
	end\r\
\r\
	local minAxis = math.min(self.parentUIFrame.AbsoluteSize.x, self.parentUIFrame.AbsoluteSize.y)\r\
	local isSmallScreen = minAxis <= 500\r\
	local jumpButtonSize = isSmallScreen and 70 or 120\r\
\r\
	self.jumpButton = Instance.new(\"ImageButton\")\r\
	self.jumpButton.Name = \"JumpButton\"\r\
	self.jumpButton.Visible = false\r\
	self.jumpButton.BackgroundTransparency = 1\r\
	self.jumpButton.Image = TOUCH_CONTROL_SHEET\r\
	self.jumpButton.ImageRectOffset = Vector2.new(1, 146)\r\
	self.jumpButton.ImageRectSize = Vector2.new(144, 144)\r\
	self.jumpButton.Size = UDim2.new(0, jumpButtonSize, 0, jumpButtonSize)\r\
\r\
    self.jumpButton.Position = isSmallScreen and UDim2.new(1, -(jumpButtonSize*1.5-10), 1, -jumpButtonSize - 20) or\r\
        UDim2.new(1, -(jumpButtonSize*1.5-10), 1, -jumpButtonSize * 1.75)\r\
\r\
	local touchObject: InputObject? = nil\r\
	self.jumpButton.InputBegan:connect(function(inputObject)\r\
		--A touch that starts elsewhere on the screen will be sent to a frame's InputBegan event\r\
		--if it moves over the frame. So we check that this is actually a new touch (inputObject.UserInputState ~= Enum.UserInputState.Begin)\r\
		if touchObject or inputObject.UserInputType ~= Enum.UserInputType.Touch\r\
			or inputObject.UserInputState ~= Enum.UserInputState.Begin then\r\
			return\r\
		end\r\
\r\
		touchObject = inputObject\r\
		self.jumpButton.ImageRectOffset = Vector2.new(146, 146)\r\
		self.isJumping = true\r\
	end)\r\
\r\
	local OnInputEnded = function()\r\
		touchObject = nil\r\
		self.isJumping = false\r\
		self.jumpButton.ImageRectOffset = Vector2.new(1, 146)\r\
	end\r\
\r\
	self.jumpButton.InputEnded:connect(function(inputObject: InputObject)\r\
		if inputObject == touchObject then\r\
			OnInputEnded()\r\
		end\r\
	end)\r\
\r\
	GuiService.MenuOpened:connect(function()\r\
		if touchObject then\r\
			OnInputEnded()\r\
		end\r\
	end)\r\
\r\
	if not self.characterAddedConn then\r\
		self:SetupCharacterAddedFunction()\r\
	end\r\
\r\
	self.jumpButton.Parent = self.parentUIFrame\r\
end\r\
\r\
return TouchJump\r\
" end)
I[253] = Instance.new("ModuleScript")
I[253].Name = "TouchThumbstick"
set(I[253], "Source", "")
pcall(function() I[253].Source ..= "--!nonstrict\r\
--[[\r\
\r\
	TouchThumbstick\r\
\r\
--]]\r\
local Players = game:GetService(\"Players\")\r\
local GuiService = game:GetService(\"GuiService\")\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
\r\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\r\
local FFlagUserClampClassicThumbstick do\r\
	local success, result = pcall(function()\r\
		return UserSettings():IsUserFeatureEnabled(\"UserClampClassicThumbstick\")\r\
	end)\r\
	FFlagUserClampClassicThumbstick = success and result\r\
end\r\
\r\
--[[ Constants ]]--\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
local TOUCH_CONTROL_SHEET = \"rbxasset://textures/ui/TouchControlsSheet.png\"\r\
--[[ The Module ]]--\r\
local BaseCharacterController = require(script.Parent:WaitForChild(\"BaseCharacterController\"))\r\
local TouchThumbstick = setmetatable({}, BaseCharacterController)\r\
TouchThumbstick.__index = TouchThumbstick\r\
function TouchThumbstick.new()\r\
	local self = setmetatable(BaseCharacterController.new() :: any, TouchThumbstick)\r\
\r\
	self.isFollowStick = false\r\
\r\
	self.thumbstickFrame = nil\r\
	self.moveTouchObject = nil\r\
	self.onTouchMovedConn = nil\r\
	self.onTouchEndedConn = nil\r\
	self.screenPos = nil\r\
	self.stickImage = nil\r\
	self.thumbstickSize = nil -- Float\r\
\r\
	return self\r\
end\r\
function TouchThumbstick:Enable(enable: boolean?, uiParentFrame)\r\
	if enable == nil then return false end			-- If nil, return false (invalid argument)\r\
	enable = enable and true or false				-- Force anything non-nil to boolean before comparison\r\
	if self.enabled == enable then return true end	-- If no state change, return true indicating already in requested state\r\
\r\
	self.moveVector = ZERO_VECTOR3\r\
	self.isJumping = false\r\
\r\
	if enable then\r\
		-- Enable\r\
		if not self.thumbstickFrame then\r\
			self:Create(uiParentFrame)\r\
		end\r\
		self.thumbstickFrame.Visible = true\r\
	else\r\
		-- Disable\r\
		self.thumbstickFrame.Visible = false\r\
		self:OnInputEnded()\r\
	end\r\
	self.enabled = enable\r\
end\r\
function TouchThumbstick:OnInputEnded()\r\
	self.thumbstickFrame.Position = self.screenPos\r\
	self.stickImage.Position = UDim2.new(0, self.thumbstickFrame.Size.X.Offset/2 - self.thumbstickSize/4, 0, self.thumbstickFrame.Size.Y.Offset/2 - self.thumbstickSize/4)\r\
\r\
	self.moveVector = ZERO_VECTOR3\r\
	self.isJumping = false\r\
	self.thumbstickFrame.Position = self.screenPos\r\
	self.moveTouchObject = nil\r\
end\r\
function TouchThumbstick:Create(parentFrame)\r\
\r\
	if self.thumbstickFrame then\r\
		self.thumbstickFrame:Destroy()\r\
		self.thumbstickFrame = nil\r\
		if self.onTouchMovedConn then\r\
			self.onTouchMovedConn:Disconnect()\r\
			self.onTouchMovedConn = nil\r\
		end\r\
		if self.onTouchEndedConn then\r\
			self.onTouchEndedConn:Disconnect()\r\
			self.onTouchEndedConn = nil\r\
		end\r\
	end\r\
\r\
	local minAxis = math.min(parentFrame.AbsoluteSize.X, parentFrame.AbsoluteSize.Y)\r\
	local isSmallScreen = minAxis <= 500\r\
	self.thumbstickSize = isSmallScreen and 70 or 120\r\
	self.screenPos = isSmallScreen and UDim2.new(0, (self.thumbstickSize/2) - 10, 1, -self.thumbstickSize - 20) or\r\
		UDim2.new(0, self.thumbstickSize/2, 1, -self.thumbstickSize * 1.75)\r\
\r\
	self.thumbstickFrame = Instance.new(\"Frame\")\r\
	self.thumbstickFrame.Name = \"ThumbstickFrame\"\r\
	self.thumbstickFrame.Active = true\r\
	self.thumbstickFrame.Visible = false\r\
	self.thumbstickFrame.Size = UDim2.new(0, self.thumbstickSize, 0, self.thumbstickSize)\r\
	self.thumbstickFrame.Position = self.screenPos\r\
	self.thumbstickFrame.BackgroundTransparency = 1\r\
\r\
	local outerImage = Instance.new(\"ImageLabel\")\r\
	outerImage.Name = \"OuterImage\"\r\
	outerImage.Image = TOUCH_CONTROL_SHEET\r\
	outerImage.ImageRectOffset = Vector2.new()\r\
	outerImage.ImageRectSize = Vector2.new(220, 220)\r\
	outerImage.BackgroundTransparency = 1\r\
	outerImage.Size = UDim2.new(0, self.thumbstickSize, 0, self.thumbstickSize)\r\
	outerImage.Position = UDim2.new(0, 0, 0, 0)\r\
	outerImage.Parent = self.thumbstickFrame\r\
\r\
	self.stickImage = Instance.new(\"ImageLabel\")\r\
	self.stickImage.Name = \"StickImage\"\r\
	self.stickImage.Image = TOUCH_CONTROL_SHEET\r\
	self.stickImage.ImageRectOffset = Vector2.new(220, 0)\r\
	self.stickImage.ImageRectSize = Vector2.new(111, 111)\r\
	self.stickImage.BackgroundTransparency = 1\r\
	self.stickImage.Size = UDim2.new(0, self.thumbstickSize/2, 0, self.thumbstickSize/2)\r\
	self.stickImage.Position = UDim2.new(0, self.thumbstickSize/2 - self.thumbstickSize/4, 0, self.thumbstickSize/2 - self.thumbstickSize/4)\r\
	self.stickImage.ZIndex = 2\r\
	self.stickImage.Parent = self.thumbstickFrame\r\
\r\
	local centerPosition = nil\r\
	local deadZone = 0.05\r\
\r\
	local function DoMove(direction: Vector2)\r\
\r\
		local currentMoveVector = direction / (self.thumbstickSize/2)\r\
\r\
		-- Scaled Radial Dead Zone\r\
		local inputAxisMagnitude = currentMoveVector.magnitude\r\
		if inputAxisMagnitude < deadZone then\r\
			currentMoveVector = Vector3.new()\r\
		else\r\
			if FFlagUserClampClassicThumbstick then\r\
				currentMoveVector = currentMoveVector.unit * math.min(1, (inputAxisMagnitude - deadZone) / (1 - deadZone))\r\
			else\r\
				currentMoveVector = currentMoveVector.unit * ((inputAxisMagnitude - deadZone) / (1 - deadZone))\r\
			end\r\
			-- NOTE: Making currentMoveVector a unit vector will cause the player to instantly go max speed\r\
			-- must check for zero length vector is using unit\r\
			currentMoveVector = Vector3.new(currentMoveVector.X, 0, currentMoveVector.Y)\r\
		end\r\
\r\
		self.moveVector = currentMoveVector\r\
	end\r\
\r\
	local function MoveStick(pos: Vector3)\r\
		local relativePosition = Vector2.new(pos.X - centerPosition.X, pos.Y - centerPosition.Y)\r\
		local length = relativePosition.magnitude\r\
		local maxLength = self.thumbstickFrame.AbsoluteSize.X/2\r\
		if self.isFollowStick and length > maxLength then\r\
			local offset = relativePosition.unit * maxLength\r\
			self.thumbstickFrame.Position = UDim2.new(\r\
				0, pos.X - self.thumbstickFrame.AbsoluteSize.X/2 - offset.X,\r\
				0, pos.Y - self.thumbstickFrame.AbsoluteSize.Y/2 - offset.Y)\r\
		else\r\
			length = math.min(length, maxLength)\r\
			relativePosition = relativePosition.unit * length\r\
		end\r\
		self.stickImage.Position = UDim2.new(0, relativePosition.X + self.stickImage.AbsoluteSize.X/2, 0, relativePosition.Y + self.stickImage.AbsoluteSize.Y/2)\r\
	end\r\
\r\
	-- input connections\r\
	self.thumbstickFrame.InputBegan:Connect(function(inputObject: InputObject)\r\
		--A touch that starts elsewhere on the screen will be sent to a frame's InputBegan event\r\
		--if it moves over the frame. So we check that this is actually a new touch (inputObject.UserInputState ~= Enum.UserInputState.Begin)\r\
		if self.moveTouchObject or inputObject.UserInputType ~= Enum.UserInputType.Touch\r\
			or inputObject.UserInputState ~= Enum.UserInputState.Begin then\r\
			return\r\
		end\r\
\r\
		self.moveTouchObject = inputObject\r\
		self.thumbstickFrame.Position = UDim2.new(0, inputObject.Position.X - self.thumbstickFrame.Size.X.Offset/2, 0, inputObject.Position.Y - self.thumbstickFrame.Size.Y.Offset/2)\r\
		centerPosition = Vector2.new(self.thumbstickFrame.AbsolutePosition.X + self.thumbstickFrame.AbsoluteSize.X/2,\r\
			self.thumbstickFrame.AbsolutePosition.Y + self.thumbstickFrame.AbsoluteSize.Y/2)\r\
		local direction = Vector2.new(inputObject.Position.X - centerPosition.X, inputObject.Position.Y - centerPosition.Y)\r\
	end)\r\
\r\
	self.onTouchMovedConn = UserInputService.TouchMoved:Connect(function(inputObject: InputObject, isProcessed: boolean)\r\
		if inputObject == self.moveTouchObject then\r\
			centerPosition = Vector2.new(self.thumbstickFrame.AbsolutePosition.X + self.thumbstickFrame.AbsoluteSize.X/2,\r\
				self.thumbstickFrame.AbsolutePosition.Y + self.thumbstickFrame.AbsoluteSize.Y/2)\r\
			local direction = Vector2.new(inputObject.Position.X - centerPosition.X, inputObject.Position.Y - centerPosition.Y)\r\
			DoMove(direction)\r\
			MoveStick(inputObject.Position)\r\
		end\r\
	end)\r\
\r\
	self.onTouchEndedConn = UserInputService.TouchEnded:Connect(function(inputObject, isProcessed)\r\
		if inputObject == self.moveTouchObject then\r\
			self:OnInputEnded()\r\
		end\r\
	end)\r\
\r\
	GuiService.MenuOpened:Connect(function()\r\
		if self.moveTouchObject then\r\
			self:OnInputEnded()\r\
		end\r\
	end)\r\
\r\
	self.thumbstickFrame.Parent = parentFrame\r\
end\r\
return TouchThumbstick\r\
" end)
I[254] = Instance.new("ModuleScript")
I[254].Name = "CameraModule"
set(I[254], "Source", "")
end
return function(I, set, CS, ROOT_PARENT)
pcall(function() I[254].Source ..= "--!nonstrict\
--[[\
	CameraModule - This ModuleScript implements a singleton class to manage the\
	selection, activation, and deactivation of the current camera controller,\
	character occlusion controller, and transparency controller. This script binds to\
	RenderStepped at Camera priority and calls the Update() methods on the active\
	controller instances.\
\
	The camera controller ModuleScripts implement classes which are instantiated and\
	activated as-needed, they are no longer all instantiated up front as they were in\
	the previous generation of PlayerScripts.\
\
	2018 PlayerScripts Update - AllYourBlox\
--]]\
\
local CameraModule = {}\
CameraModule.__index = CameraModule\
\
-- NOTICE: Player property names do not all match their StarterPlayer equivalents,\
-- with the differences noted in the comments on the right\
local PLAYER_CAMERA_PROPERTIES =\
{\
	\"CameraMinZoomDistance\",\
	\"CameraMaxZoomDistance\",\
	\"CameraMode\",\
	\"DevCameraOcclusionMode\",\
	\"DevComputerCameraMode\",			-- Corresponds to StarterPlayer.DevComputerCameraMovementMode\
	\"DevTouchCameraMode\",				-- Corresponds to StarterPlayer.DevTouchCameraMovementMode\
\
	-- Character movement mode\
	\"DevComputerMovementMode\",\
	\"DevTouchMovementMode\",\
	\"DevEnableMouseLock\",				-- Corresponds to StarterPlayer.EnableMouseLockOption\
}\
\
local USER_GAME_SETTINGS_PROPERTIES =\
{\
	\"ComputerCameraMovementMode\",\
	\"ComputerMovementMode\",\
	\"ControlMode\",\
	\"GamepadCameraSensitivity\",\
	\"MouseSensitivity\",\
	\"RotationType\",\
	\"TouchCameraMovementMode\",\
	\"TouchMovementMode\",\
}\
\
--[[ Roblox Services ]]--\
local Players = game:GetService(\"Players\")\
local RunService = game:GetService(\"RunService\")\
local UserInputService = game:GetService(\"UserInputService\")\
local VRService = game:GetService(\"VRService\")\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\
\
-- Static camera utils\
local CameraUtils = require(script:WaitForChild(\"CameraUtils\"))\
local CameraInput = require(script:WaitForChild(\"CameraInput\"))\
\
-- Load Roblox Camera Controller Modules\
local ClassicCamera = require(script:WaitForChild(\"ClassicCamera\"))\
local OrbitalCamera = require(script:WaitForChild(\"OrbitalCamera\"))\
local LegacyCamera = require(script:WaitForChild(\"LegacyCamera\"))\
local VehicleCamera = require(script:WaitForChild(\"VehicleCamera\"))\
-- New VR System Modules\
local VRCamera = require(script:WaitForChild(\"VRCamera\"))\
local VRVehicleCamera = require(script:WaitForChild(\"VRVehicleCamera\"))\
\
-- Load Roblox Occlusion Modules\
local Invisicam = require(script:WaitForChild(\"Invisicam\"))\
local Poppercam = require(script:WaitForChild(\"Poppercam\"))\
\
-- Load the near-field character transparency controller and the mouse lock \"shift lock\" controller\
local TransparencyController = require(script:WaitForChild(\"TransparencyController\"))\
local MouseLockController = require(script:WaitForChild(\"MouseLockController\"))\
\
-- Table of camera controllers that have been instantiated. They are instantiated as they are used.\
local instantiatedCameraControllers = {}\
local instantiatedOcclusionModules = {}\
\
-- Management of which options appear on the Roblox User Settings screen\
do\
	local PlayerScripts = Players.LocalPlayer:WaitForChild(\"PlayerScripts\")\
\
	PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Default)\
	PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Follow)\
	PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Classic)\
\
	PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Default)\
	PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Follow)\
	PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Classic)\
	PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.CameraToggle)\
end\
\
\
function CameraModule.new()\
	local self = setmetatable({},CameraModule)\
\
	-- Current active controller instances\
	self.activeCameraController = nil\
	self.activeOcclusionModule = nil\
	self.activeTransparencyController = nil\
	self.activeMouseLockController = nil\
\
	self.currentComputerCameraMovementMode = nil\
\
	-- Connections to events\
	self.cameraSubjectChangedConn = nil\
	self.cameraTypeChangedConn = nil\
\
	-- Adds CharacterAdded and CharacterRemoving event handlers for all current players\
	for _,player in pairs(Players:GetPlayers()) do\
		self:OnPlayerAdded(player)\
	end\
\
	-- Adds CharacterAdded and CharacterRemoving event handlers for all players who join in the future\
	Players.PlayerAdded:Connect(function(player)\
		self:OnPlayerAdded(player)\
	end)\
\
	self.activeTransparencyController = TransparencyController.new()\
	self.activeTransparencyController:Enable(true)\
\
	if not UserInputService.TouchEnabled then\
		self.activeMouseLockController = MouseLockController.new()\
		local toggleEvent = self.activeMouseLockController:GetBindableToggleEvent()\
		if toggleEvent then\
			toggleEvent:Connect(function()\
				self:OnMouseLockToggled()\
			end)\
		end\
	end\
\
	self:ActivateCameraController(self:GetCameraControlChoice())\
	self:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode)\
	self:OnCurrentCameraChanged() -- Does initializations and makes first camera controller\
	RunService:BindToRenderStep(\"cameraRenderUpdate\", Enum.RenderPriority.Camera.Value, function(dt) self:Update(dt) end)\
\
	-- Connect listeners to camera-related properties\
	for _, propertyName in pairs(PLAYER_CAMERA_PROPERTIES) do\
		Players.LocalPlayer:GetPropertyChangedSignal(propertyName):Connect(function()\
			self:OnLocalPlayerCameraPropertyChanged(propertyName)\
		end)\
	end\
\
	for _, propertyName in pairs(USER_GAME_SETTINGS_PROPERTIES) do\
		UserGameSettings:GetPropertyChangedSignal(propertyName):Connect(function()\
			self:OnUserGameSettingsPropertyChanged(propertyName)\
		end)\
	end\
	game.Workspace:GetPropertyChangedSignal(\"CurrentCamera\"):Connect(function()\
		self:OnCurrentCameraChanged()\
	end)\
\
	return self\
end\
\
function CameraModule:GetCameraMovementModeFromSettings()\
	local cameraMode = Players.LocalPlayer.CameraMode\
\
	-- Lock First Person trumps all other settings and forces ClassicCamera\
	if cameraMode == Enum.CameraMode.LockFirstPerson then\
		return CameraUtils.ConvertCameraModeEnumToStandard(Enum.ComputerCameraMovementMode.Classic)\
	end\
\
	local devMode, userMode\
	if UserInputService.TouchEnabled then\
		devMode = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevTouchCameraMode)\
		userMode = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.TouchCameraMovementMode)\
	else\
		devMode = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevComputerCameraMode)\
		userMode = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.ComputerCameraMovementMode)\
	end\
\
	if devMode == Enum.DevComputerCameraMovementMode.UserChoice then\
		-- Developer is allowing user choice, so user setting is respected\
		return userMode\
	end\
\
	return devMode\
end\
\
function CameraModule:ActivateOcclusionModule(occlusionMode: Enum.DevCameraOcclusionMode)\
	local newModuleCreator\
	if occlusionMode == Enum.DevCameraOcclusionMode.Zoom then\
		newModuleCreator = Poppercam\
	elseif occlusionMode == Enum.DevCameraOcclusionMode.Invisicam then\
		newModuleCreator = Invisicam\
	else\
		warn(\"CameraScript ActivateOcclusionModule called with unsupported mode\")\
		return\
	end\
\
	self.occlusionMode = occlusionMode\
\
	-- First check to see if there is actually a change. If the module being requested is already\
	-- the currently-active solution then just make sure it's enabled and exit early\
	if self.activeOcclusionModule and self.activeOcclusionModule:GetOcclusionMode() == occlusionMode then\
		if not self.activeOcclusionModule:GetEnabled() then\
			self.activeOcclusionModule:Enable(true)\
		end\
		return\
	end\
\
	-- Save a reference to the current active module (may be nil) so that we can disable it if\
	-- we are successful in activating its replacement\
	local prevOcclusionModule = self.activeOcclusionModule\
\
	-- If there is no active module, see if the one we need has already been instantiated\
	self.activeOcclusionModule = instantiatedOcclusionModules[newModuleCreator]\
\
	-- If the module was not already instantiated and selected above, instantiate it\
	if not self.activeOcclusionModule then\
		self.activeOcclusionModule = newModuleCreator.new()\
		if self.activeOcclusionModule then\
			instantiatedOcclusionModules[newModuleCreator] = self.activeOcclusionModule\
		end\
	end\
\
	-- If we were successful in either selecting or instantiating the module,\
	-- enable it if it's not already the currently-active enabled module\
	if self.activeOcclusionModule then\
		local newModuleOcclusionMode = self.activeOcclusionModule:GetOcclusionMode()\
		-- Sanity check that the module we selected or instantiated actually supports the desired occlusionMode\
		if newModuleOcclusionMode ~= occlusionMode then\
			warn(\"CameraScript ActivateOcclusionModule mismatch: \",self.activeOcclusionModule:GetOcclusionMode(),\"~=\",occlusionMode)\
		end\
\
		-- Deactivate current module if there is one\
		if prevOcclusionModule then\
			-- Sanity check that current module is not being replaced by itself (that should have been handled above)\
			if prevOcclusionModule ~= self.activeOcclusionModule then\
				prevOcclusionModule:Enable(false)\
			else\
				warn(\"CameraScript ActivateOcclusionModule failure to detect already running correct module\")\
			end\
		end\
\
		-- Occlusion modules need to be initialized with information about characters and cameraSubject\
		-- Invisicam needs the LocalPlayer's character\
		-- Poppercam needs all player characters and the camera subject\
		if occlusionMode == Enum.DevCameraOcclusionMode.Invisicam then\
			-- Optimization to only send Invisicam what we know it needs\
			if Players.LocalPlayer.Character then\
				self.activeOcclusionModule:CharacterAdded(Players.LocalPlayer.Character, Players.LocalPlayer )\
			end\
		else\
			-- When Poppercam is enabled, we send it all existing player characters for its raycast ignore list\
			for _, player in pairs(Players:GetPlayers()) do\
				if player and player.Character then\
					self.activeOcclusionModule:CharacterAdded(player.Character, player)\
				end\
			end\
			self.activeOcclusionModule:OnCameraSubjectChanged((game.Workspace.CurrentCamera :: Camera).CameraSubject)\
		end\
\
		-- Activate new choice\
		self.activeOcclusionModule:Enable(true)\
	end\
end\
\
function CameraModule:ShouldUseVehicleCamera()\
	local camera = workspace.CurrentCamera\
	if not camera then\
		return false\
	end\
\
	local cameraType = camera.CameraType\
	local cameraSubject = camera.CameraSubject\
\
	local isEligibleType = cameraType == Enum.CameraType.Custom or cameraType == Enum.CameraType.Follow\
	local isEligibleSubject = cameraSubject and cameraSubject:IsA(\"VehicleSeat\") or false\
	local isEligibleOcclusionMode = self.occlusionMode ~= Enum.DevCameraOcclusionMode.Invisicam\
\
	return isEligibleSubject and isEligibleType and isEligibleOcclusionMode\
end\
\
-- When supplied, legacyCameraType is used and cameraMovementMode is ignored (should be nil anyways)\
-- Next, if userCameraCreator is passed in, that is used as the cameraCreator\
function CameraModule:ActivateCameraController(cameraMovementMode, legacyCameraType: Enum.CameraType?)\
	local newCameraCreator = nil\
\
	if legacyCameraType~=nil then\
		--[[\
			This function has been passed a CameraType enum value. Some of these map to the use of\
			the LegacyCamera module, the value \"Custom\" will be translated to a movementMode enum\
			value based on Dev and User settings, and \"Scriptable\" will disable the camera controller.\
		--]]\
\
		if legacyCameraType == Enum.CameraType.Scriptable then\
			if self.activeCameraController then\
				self.activeCameraController:Enable(false)\
				self.activeCameraController = nil\
			end\
			return\
\
		elseif legacyCameraType == Enum.CameraType.Custom then\
			cameraMovementMode = self:GetCameraMovementModeFromSettings()\
\
		elseif legacyCameraType == Enum.CameraType.Track then\
			-- Note: The TrackCamera module was basically an older, less fully-featured\
			-- version of ClassicCamera, no longer actively maintained, but it is re-implemented in\
			-- case a game was dependent on its lack of ClassicCamera's extra functionality.\
			cameraMovementMode = Enum.ComputerCameraMovementMode.Classic\
\
		elseif legacyCameraType == Enum.CameraType.Follow then\
			cameraMovementMode = Enum.ComputerCameraMovementMode.Follow\
\
		elseif legacyCameraType == Enum.CameraType.Orbital then\
			cameraMovementMode = Enum.ComputerCameraMovementMode.Orbital\
\
		elseif legacyCameraType == Enum.CameraType.Attach or\
			   legacyCameraType == Enum.CameraType.Watch or\
			   legacyCameraType == Enum.CameraType.Fixed then\
			newCameraCreator = LegacyCamera\
		else\
			warn(\"CameraScript encountered an unhandled Camera.CameraType value: \",legacyCameraType)\
		end\
	end\
\
	if not newCameraCreator then\
		if VRService.VREnabled then\
			newCameraCreator = VRCamera\
		elseif cameraMovementMode == Enum.ComputerCameraMovementMode.Classic or\
			cameraMovementMode == Enum.ComputerCameraMovementMode.Follow or\
			cameraMovementMode == Enum.ComputerCameraMovementMode.Default or\
			cameraMovementMode == Enum.ComputerCameraMovementMode.CameraToggle then\
			newCameraCreator = ClassicCamera\
		elseif cameraMovementMode == Enum.ComputerCameraMovementMode.Orbital then\
			newCameraCreator = OrbitalCamera\
		else\
			warn(\"ActivateCameraController did not select a module.\")\
			return\
		end\
	end\
\
	local isVehicleCamera = self:ShouldUseVehicleCamera()\
	if isVehicleCamera then\
		if VRService.VREnabled then\
			newCameraCreator = VRVehicleCamera\
		else\
			newCameraCreator = VehicleCamera\
		end\
	end\
\
	-- Create the camera control module we need if it does not already exist in instantiatedCameraControllers\
	local newCameraController\
	if not instantiatedCameraControllers[newCameraCreator] then\
		newCameraController = newCameraCreator.new()\
		instantiatedCameraControllers[newCameraCreator] = newCameraController\
	else\
		newCameraController = instantiatedCameraControllers[newCameraCreator]\
		if newCameraController.Reset then\
			newCameraController:Reset()\
		end\
	end\
\
	if self.activeCameraController then\
		-- deactivate the old controller and activate the new one\
		if self.activeCameraController ~= newCameraController then\
			self.activeCameraController:Enable(false)\
			self.activeCameraController = newCameraController\
			self.activeCameraController:Enable(true)\
		elseif not self.activeCameraController:GetEnabled() then\
			self.activeCameraController:Enable(true)\
		end\
	elseif newCameraController ~= nil then\
		-- only activate the new controller\
		self.activeCameraController = newCameraController\
		self.activeCameraController:Enable(true)\
	end\
\
	if self.activeCameraController then\
		if cameraMovementMode~=nil then\
			self.activeCameraController:SetCameraMovementMode(cameraMovementMode)\
		elseif legacyCameraType~=nil then\
			-- Note that this is only called when legacyCameraType is not a type that\
			-- was convertible to a ComputerCameraMovementMode value, i.e. really only applies to LegacyCamera\
			self.activeCameraController:SetCameraType(legacyCameraType)\
		end\
	end\
end\
\
-- Note: The active transparency controller could be made to listen for this event itself.\
function CameraModule:OnCameraSubjectChanged()\
	local camera = workspace.CurrentCamera\
	local cameraSubject = camera and camera.CameraSubject\
\
	if self.activeTransparencyController then\
		self.activeTransparencyController:SetSubject(cameraSubject)\
	end\
\
	if self.activeOcclusionModule then\
		self.activeOcclusionModule:OnCameraSubjectChanged(cameraSubject)\
	end\
\
	self:ActivateCameraController(nil, camera.CameraType)\
end\
\
function CameraModule:OnCameraTypeChanged(newCameraType: Enum.CameraType)\
	if newCameraType == Enum.CameraType.Scriptable then\
		if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then\
			CameraUtils.restoreMouseBehavior()\
		end\
	end\
\
	-- Forward the change to ActivateCameraController to handle\
	self:ActivateCameraController(nil, newCameraType)\
end\
\
-- Note: Called whenever workspace.CurrentCamera changes, but also on initialization of this script\
function CameraModule:OnCurrentCameraChanged()\
	local currentCamera = game.Workspace.CurrentCamera\
	if not currentCamera then return end\
\
	if self.cameraSubjectChangedConn then\
		self.cameraSubjectChangedConn:Disconnect()\
	end\
\
	if self.cameraTypeChangedConn then\
		self.cameraTypeChangedConn:Disconnect()\
	end\
\
	self.cameraSubjectChangedConn = currentCamera:GetPropertyChangedSignal(\"CameraSubject\"):Connect(function()\
		self:OnCameraSubjectChanged(currentCamera.CameraSubject)\
	end)\
\
	self.cameraTypeChangedConn = currentCamera:GetPropertyChangedSignal(\"CameraType\"):Connect(function()\
		self:OnCameraTypeChanged(currentCamera.CameraType)\
	end)\
\
	self:OnCameraSubjectChanged(currentCamera.CameraSubject)\
	self:OnCameraTypeChanged(currentCamera.CameraType)\
end\
\
function CameraModule:OnLocalPlayerCameraPropertyChanged(propertyName: string)\
	if propertyName == \"CameraMode\" then\
		-- CameraMode is only used to turn on/off forcing the player into first person view. The\
		-- Note: The case \"Classic\" is used for all other views and does not correspond only to the ClassicCamera module\
		if Players.LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then\
			-- Locked in first person, use ClassicCamera which supports this\
			if not self.activeCameraController or self.activeCameraController:GetModuleName() ~= \"ClassicCamera\" then\
				self:ActivateCameraController(CameraUtils.ConvertCameraModeEnumToStandard(Enum.DevComputerCameraMovementMode.Classic))\
			end\
\
			if self.activeCameraController then\
				self.activeCameraController:UpdateForDistancePropertyChange()\
			end\
		elseif Players.LocalPlayer.CameraMode == Enum.CameraMode.Classic then\
			-- Not locked in first person view\
			local cameraMovementMode = self:GetCameraMovementModeFromSettings()\
			self:ActivateCameraController(CameraUtils.ConvertCameraModeEnumToStandard(cameraMovementMode))\
		else\
			warn(\"Unhandled value for property player.CameraMode: \",Players.LocalPlayer.CameraMode)\
		end\
\
	elseif propertyName == \"DevComputerCameraMode\" or\
		   propertyName == \"DevTouchCameraMode\" then\
		local cameraMovementMode = self:GetCameraMovementModeFromSettings()\
		self:ActivateCameraController(CameraUtils.ConvertCameraModeEnumToStandard(cameraMovementMode))\
\
	elseif propertyName == \"DevCameraOcclusionMode\" then\
		self:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode)\
\
	elseif propertyName == \"CameraMinZoomDistance\" or propertyName == \"CameraMaxZoomDistance\" then\
		if self.activeCameraController then\
			self.activeCameraController:UpdateForDistancePropertyChange()\
		end\
	elseif propertyName == \"DevTouchMovementMode\" then\
	elseif propertyName == \"DevComputerMovementMode\" then\
	elseif propertyName == \"DevEnableMouseLock\" then\
		-- This is the enabling/disabling of \"Shift Lock\" mode, not LockFirstPerson (which is a CameraMode)\
		-- Note: Enabling and disabling of MouseLock mode is normally only a publish-time choice made via\
		-- the corresponding EnableMouseLockOption checkbox of StarterPlayer, and this script does not have\
		-- support for changing the availability of MouseLock at runtime (this would require listening to\
		-- Player.DevEnableMouseLock changes)\
	end\
end\
\
function CameraModule:OnUserGameSettingsPropertyChanged(propertyName: string)\
	if propertyName == \"ComputerCameraMovementMode\" then\
		local cameraMovementMode = self:GetCameraMovementModeFromSettings()\
		self:ActivateCameraController(CameraUtils.ConvertCameraModeEnumToStandard(cameraMovementMode))\
	end\
end\
\
--[[\
	Main RenderStep Update. The camera controller and occlusion module both have opportunities\
	to set and modify (respectively) the CFrame and Focus before it is set once on CurrentCamera.\
	The camera and occlusion modules should only return CFrames, not set the CFrame property of\
	CurrentCamera directly.\
--]]\
function CameraModule:Update(dt)\
	if self.activeCameraController then\
		self.activeCameraController:UpdateMouseBehavior()\
\
		local newCameraCFrame, newCameraFocus = self.activeCameraController:Update(dt)\
\
		if self.activeOcclusionModule then\
			newCameraCFrame, newCameraFocus = self.activeOcclusionModule:Update(dt, newCameraCFrame, newCameraFocus)\
		end\
\
		-- Here is where the new CFrame and Focus are set for this render frame\
		local currentCamera = game.Workspace.CurrentCamera :: Camera\
		currentCamera.CFrame = newCameraCFrame\
		currentCamera.Focus = newCameraFocus\
\
		-- Update to character local transparency as needed based on camera-to-subject distance\
		if self.activeTransparencyController then\
			self.activeTransparencyController:Update(dt)\
		end\
\
		if CameraInput.getInputEnabled() then\
			CameraInput.resetInputForFrameEnd()\
		end\
	end\
end\
\
-- Formerly getCurrentCameraMode, this function resolves developer and user camera control settings to\
-- decide which camera control module should be instantiated. The old method of converting redundant enum types\
function CameraModule:GetCameraControlChoice()\
	local player = Players.LocalPlayer\
\
	if player then\
		if UserInputService:GetLastInputType() == Enum.UserInputType.Touch or UserInputService.TouchEnabled then\
			-- Touch\
			if player.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice then\
				return CameraUtils.ConvertCameraModeEnumToStandard( UserGameSettings.TouchCameraMovementMode )\
			else\
				return CameraUtils.ConvertCameraModeEnumToStandard( player.DevTouchCameraMode )\
			end\
		else\
			-- Computer\
			if player.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice then\
				local computerMovementMode = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.ComputerCameraMovementMode)\
				return CameraUtils.ConvertCameraModeEnumToStandard(computerMovementMode)\
			else\
				return CameraUtils.ConvertCameraModeEnumToStandard(player.DevComputerCameraMode)\
			end\
		end\
	end\
end\
\
function CameraModule:OnCharacterAdded(char, player)\
	if self.activeOcclusionModule then\
		self.activeOcclusionModule:CharacterAdded(char, player)\
	end\
end\
\
function CameraModule:OnCharacterRemoving(char, player)\
	if self.activeOcclusionModule then\
		self.activeOcclusionModule:CharacterRemoving(char, player)\
	end\
end\
\
function CameraModule:OnPlayerAdded(player)\
	player.CharacterAdded:Connect(function(char)\
		self:OnCharacterAdded(char, player)\
	end)\
	player.CharacterRemoving:Connect(function(char)\
		self:OnCharacterRemoving(char, player)\
	end)\
end\
\
function CameraModule:OnMouseLockToggled()\
	if self.activeMouseLockController then\
		local mouseLocked = self.activeMouseLockController:GetIsMouseLocked()\
		local mouseLockOffset = self.activeMouseLockController:GetMouseLockOffset()\
		if self.activeCameraController then\
			self.activeCameraController:SetIsMouseLocked(mouseLocked)\
			self.activeCameraController:SetMouseLockOffset(mouseLockOffset)\
		end\
	end\
end\
\
local cameraModuleObject = CameraModule.new()\
\
return {}\
" end)
I[255] = Instance.new("ModuleScript")
I[255].Name = "VRCamera"
set(I[255], "Source", "")
pcall(function() I[255].Source ..= "--!nonstrict\r\
--[[\r\
	VRCamera - Roblox VR camera control module\r\
	2021 Roblox VR\r\
--]]\r\
\r\
--[[ Services ]]--\r\
local PlayersService = game:GetService(\"Players\")\r\
local VRService = game:GetService(\"VRService\")\r\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\r\
\r\
-- Local private variables and constants\r\
local CAMERA_BLACKOUT_TIME = 0.1\r\
local FP_ZOOM = 0.5\r\
\r\
-- requires\r\
local CameraInput = require(script.Parent:WaitForChild(\"CameraInput\"))\r\
local Util = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
\r\
--[[ The Module ]]--\r\
local VRBaseCamera = require(script.Parent:WaitForChild(\"VRBaseCamera\"))\r\
local VRCamera = setmetatable({}, VRBaseCamera)\r\
VRCamera.__index = VRCamera\r\
\r\
function VRCamera.new()\r\
	local self = setmetatable(VRBaseCamera.new(), VRCamera)\r\
\r\
	self.lastUpdate = tick()\r\
	self.focusOffset = CFrame.new()\r\
	self:Reset()\r\
\r\
	return self\r\
end\r\
\r\
function VRCamera:Reset()\r\
	self.needsReset = true\r\
	self.needsBlackout = true\r\
	self.motionDetTime = 0.0\r\
	self.blackOutTimer = 0\r\
	self.lastCameraResetPosition = nil\r\
	VRBaseCamera.Reset(self)\r\
end\r\
\r\
function VRCamera:Update(timeDelta)\r\
	local camera = workspace.CurrentCamera\r\
	local newCameraCFrame = camera.CFrame\r\
	local newCameraFocus = camera.Focus\r\
\r\
	local player = PlayersService.LocalPlayer\r\
	local humanoid = self:GetHumanoid()\r\
	local cameraSubject = camera.CameraSubject\r\
\r\
	if self.lastUpdate == nil or timeDelta > 1 then\r\
		self.lastCameraTransform = nil\r\
	end\r\
\r\
	-- update fullscreen effects\r\
	self:UpdateFadeFromBlack(timeDelta)\r\
	self:UpdateEdgeBlur(player, timeDelta)\r\
\r\
	local lastSubjPos = self.lastSubjectPosition\r\
	local subjectPosition: Vector3 = self:GetSubjectPosition()\r\
	-- transition from another camera or from spawn\r\
	if self.needsBlackout then \r\
		self:StartFadeFromBlack()\r\
\r\
		local dt = math.clamp(timeDelta, 0.0001, 0.1)\r\
		self.blackOutTimer += dt\r\
		if self.blackOutTimer > CAMERA_BLACKOUT_TIME and game:IsLoaded() then\r\
			self.needsBlackout = false\r\
			self.needsReset = true\r\
		end\r\
	end\r\
\r\
	if subjectPosition and player and camera then\r\
		newCameraFocus = self:GetVRFocus(subjectPosition, timeDelta)\r\
		-- update camera cframe based on first/third person\r\
		if self:IsInFirstPerson() then\r\
			-- update camera CFrame\r\
			newCameraCFrame, newCameraFocus = self:UpdateFirstPersonTransform(\r\
				timeDelta,newCameraCFrame, newCameraFocus, lastSubjPos, subjectPosition)\r\
		else -- 3rd person\r\
			if VRService.ThirdPersonFollowCamEnabled then\r\
				newCameraCFrame, newCameraFocus = self:UpdateThirdPersonFollowTransform(\r\
					timeDelta, newCameraCFrame, newCameraFocus, lastSubjPos, subjectPosition)\r\
			else\r\
				newCameraCFrame, newCameraFocus = self:UpdateThirdPersonComfortTransform(\r\
					timeDelta, newCameraCFrame, newCameraFocus, lastSubjPos, subjectPosition)\r\
			end\r\
		end\r\
\r\
		self.lastCameraTransform = newCameraCFrame\r\
		self.lastCameraFocus = newCameraFocus\r\
	end\r\
\r\
	self.lastUpdate = tick()\r\
	return newCameraCFrame, newCameraFocus\r\
end\r\
\r\
-- returns where the floor should be placed given the camera subject, nil if anything is invalid\r\
function VRCamera:GetAvatarFeetWorldYValue(): number?\r\
	local camera = workspace.CurrentCamera\r\
	local cameraSubject = camera.CameraSubject\r\
	if not cameraSubject then\r\
		return nil\r\
	end\r\
\r\
	if cameraSubject:IsA(\"Humanoid\") and cameraSubject.RootPart then\r\
		local rootPart = cameraSubject.RootPart\r\
		return rootPart.Position.Y - rootPart.Size.Y / 2 - cameraSubject.HipHeight\r\
	end\r\
\r\
	return nil\r\
end\r\
\r\
function VRCamera:UpdateFirstPersonTransform(timeDelta, newCameraCFrame, newCameraFocus, lastSubjPos, subjectPosition)\r\
	-- transition from TP to FP\r\
	if self.needsReset then\r\
		self:StartFadeFromBlack()\r\
		self.needsReset = false\r\
	end\r\
\r\
	-- blur screen edge during movement\r\
	local player = PlayersService.LocalPlayer\r\
	local subjectDelta = lastSubjPos - subjectPosition\r\
	if subjectDelta.magnitude > 0.01 then\r\
		self:StartVREdgeBlur(player)\r\
	end\r\
	-- straight view, not angled down\r\
	local cameraFocusP = newCameraFocus.p\r\
	local cameraLookVector = self:GetCameraLookVector()\r\
	cameraLookVector = Vector3.new(cameraLookVector.X, 0, cameraLookVector.Z).Unit\r\
\r\
	local yawDelta = self:getRotation(timeDelta)\r\
\r\
	local newLookVector = self:CalculateNewLookVectorFromArg(cameraLookVector, Vector2.new(yawDelta, 0))\r\
	newCameraCFrame = CFrame.new(cameraFocusP - (FP_ZOOM * newLookVector), cameraFocusP)\r\
\r\
	return newCameraCFrame, newCameraFocus\r\
end\r\
\r\
function VRCamera:UpdateThirdPersonComfortTransform(timeDelta, newCameraCFrame, newCameraFocus, lastSubjPos, subjectPosition)\r\
	local zoom = self:GetCameraToSubjectDistance()\r\
	if zoom < 0.5 then\r\
		zoom = 0.5\r\
	end\r\
\r\
	if lastSubjPos ~= nil and self.lastCameraFocus ~= nil then\r\
		-- compute delta of subject since last update\r\
		local player = PlayersService.LocalPlayer\r\
		local subjectDelta = lastSubjPos - subjectPosition\r\
		local moveVector = require(player:WaitForChild(\"PlayerScripts\").PlayerModule:WaitForChild(\"ControlModule\")):GetMoveVector()\r\
\r\
		-- is the subject still moving?\r\
		local isMoving = subjectDelta.magnitude > 0.01 or moveVector.magnitude > 0.01\r\
		if isMoving then\r\
			self.motionDetTime = 0.1\r\
		end\r\
\r\
		self.motionDetTime = self.motionDetTime - timeDelta\r\
		if self.motionDetTime > 0 then\r\
			isMoving = true\r\
		end\r\
\r\
		if isMoving and not self.needsReset then\r\
			-- if subject moves keep old camera focus\r\
			newCameraFocus = self.lastCameraFocus\r\
\r\
			-- if the focus subject stopped, time to reset the camera\r\
			self.VRCameraFocusFrozen = true\r\
		else\r\
			local subjectMoved = self.lastCameraResetPosition == nil or (subjectPosition - self.lastCameraResetPosition).Magnitude > 1\r\
\r\
			-- compute offset for 3rd person camera rotation\r\
			local yawDelta = self:getRotation(timeDelta)\r\
			if math.abs(yawDelta) > 0 then\r\
				local cameraOffset = newCameraFocus:ToObjectSpace(newCameraCFrame)\r\
				newCameraCFrame = newCameraFocus * CFrame.Angles(0, -yawDelta, 0) * cameraOffset\r\
			end\r\
\r\
			-- recenter the camera on teleport\r\
			if (self.VRCameraFocusFrozen and subjectMoved) or self.needsReset then\r\
				VRService:RecenterUserHeadCFrame()\r\
\r\
				self.VRCameraFocusFrozen = false\r\
				self.needsReset = false\r\
				self.lastCameraResetPosition = subjectPosition\r\
\r\
				self:ResetZoom()\r\
				self:StartFadeFromBlack()\r\
\r\
				-- get player facing direction\r\
				local humanoid = self:GetHumanoid()\r\
				local forwardVector = humanoid.Torso and humanoid.Torso.CFrame.lookVector or Vector3.new(1,0,0)\r\
				-- adjust camera height\r\
				local vecToCameraAtHeight = Vector3.new(forwardVector.X, 0, forwardVector.Z)\r\
				local newCameraPos = newCameraFocus.Position - vecToCameraAtHeight * zoom\r\
				-- compute new cframe at height level to subject\r\
				local lookAtPos = Vector3.new(newCameraFocus.Position.X, newCameraPos.Y, newCameraFocus.Position.Z)\r\
\r\
				newCameraCFrame = CFrame.new(newCameraPos, lookAtPos)\r\
			end\r\
		end\r\
	end\r\
\r\
	return newCameraCFrame, newCameraFocus\r\
end\r\
\r\
function VRCamera:UpdateThirdPersonFollowTransform(timeDelta, newCameraCFrame, newCameraFocus, lastSubjPos, subjectPosition)\r\
	local camera = workspace.CurrentCamera :: Camera\r\
	local zoom = self:GetCameraToSubjectDistance()\r\
	local vrFocus = self:GetVRFocus(subjectPosition, timeDelta)\r\
\r\
	if self.needsReset then\r\
\r\
		self.needsReset = false\r\
\r\
		VRService:RecenterUserHeadCFrame()\r\
		self:ResetZoom()\r\
		self:StartFadeFromBlack()\r\
	end\r\
	\r\
	if self.recentered then\r\
		local subjectCFrame = self:GetSubjectCFrame()\r\
		if not subjectCFrame then -- can't perform a reset until the subject is valid\r\
			return camera.CFrame, camera.Focus\r\
		end\r\
		\r\
		-- set the camera and focus to zoom distance behind the subject\r\
		newCameraCFrame = vrFocus * subjectCFrame.Rotation * CFrame.new(0, 0, zoom)\r\
\r\
		self.focusOffset = vrFocus:ToObjectSpace(newCameraCFrame) -- GetVRFocus returns a CFrame with no rotation\r\
		\r\
		self.recentered = false\r\
		return newCameraCFrame, vrFocus\r\
	end\r\
\r\
	local trackCameraCFrame = vrFocus:ToWorldSpace(self.focusOffset)\r\
	\r\
	-- figure out if the player is moving\r\
	local player = PlayersService.LocalPlayer\r\
	local subjectDelta = lastSubjPos - subjectPosition\r\
	local controlModule = require(player:WaitForChild(\"PlayerScripts\").PlayerModule:WaitForChild(\"ControlModule\"))\r\
	local moveVector = controlModule:GetMoveVector()\r\
\r\
	-- while moving, slowly adjust camera so the avatar is in front of your head\r\
	if subjectDelta.magnitude > 0.01 or moveVector.magnitude > 0 then -- is the subject moving?\r\
\r\
		local headOffset = controlModule:GetEstimatedVRTorsoFrame()\r\
\r\
		-- account for headscale\r\
		headOffset = headOffset.Rotation + headOffset.Position * camera.HeadScale\r\
		local headCframe = camera.CFrame * headOffset\r\
		local headLook = headCframe.LookVector\r\
\r\
		local headVectorDirection = Vector3.new(headLook.X, 0, headLook.Z).Unit * zoom\r\
		local goalHeadPosition = vrFocus.Position - headVectorDirection\r\
		\r\
		-- place the camera at currentposition + difference between goalHead and currentHead \r\
		local moveGoalCameraCFrame = CFrame.new(camera.CFrame.Position + goalHeadPosition - headCframe.Position) * trackCameraCFrame.Rotation \r\
\r\
		newCameraCFrame = trackCameraCFrame:Lerp(moveGoalCameraCFrame, 0.01)\r\
	else\r\
		newCameraCFrame = trackCameraCFrame\r\
	end\r\
\r\
	-- compute offset for 3rd person camera rotation\r\
	local yawDelta = self:getRotation(timeDelta)\r\
	if math.abs(yawDelta) > 0 then\r\
		local cameraOffset = vrFocus:ToObjectSpace(newCameraCFrame)\r\
		newCameraCFrame = vrFocus * CFrame.Angles(0, -yawDelta, 0) * cameraOffset\r\
	end\r\
\r\
	self.focusOffset = vrFocus:ToObjectSpace(newCameraCFrame) -- GetVRFocus returns a CFrame with no rotation\r\
\r\
	-- focus is always in front of the camera\r\
	newCameraFocus = newCameraCFrame * CFrame.new(0, 0, -zoom)\r\
\r\
	-- vignette\r\
	if (newCameraFocus.Position - camera.Focus.Position).Magnitude > 0.01 then\r\
		self:StartVREdgeBlur(PlayersService.LocalPlayer)\r\
	end\r\
\r\
	return newCameraCFrame, newCameraFocus\r\
end\r\
\r\
function VRCamera:LeaveFirstPerson()\r\
	VRBaseCamera.LeaveFirstPerson(self)\r\
	\r\
	self.needsReset = true\r\
	if self.VRBlur then\r\
		self.VRBlur.Visible = false\r\
	end\r\
end\r\
\r\
return VRCamera" end)
I[256] = Instance.new("ModuleScript")
I[256].Name = "OrbitalCamera"
set(I[256], "Source", "")
pcall(function() I[256].Source ..= "--!nonstrict\r\
--[[\r\
	OrbitalCamera - Spherical coordinates control camera for top-down games\r\
	2018 Camera Update - AllYourBlox\r\
--]]\r\
\r\
-- Local private variables and constants\r\
local UNIT_Z = Vector3.new(0,0,1)\r\
local X1_Y0_Z1 = Vector3.new(1,0,1)	--Note: not a unit vector, used for projecting onto XZ plane\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
local TAU = 2 * math.pi\r\
\r\
-- Do not edit these values, they are not the developer-set limits, they are limits\r\
-- to the values the camera system equations can correctly handle\r\
local MIN_ALLOWED_ELEVATION_DEG = -80\r\
local MAX_ALLOWED_ELEVATION_DEG = 80\r\
\r\
local externalProperties = {}\r\
externalProperties[\"InitialDistance\"]  = 25\r\
externalProperties[\"MinDistance\"]      = 10\r\
externalProperties[\"MaxDistance\"]      = 100\r\
externalProperties[\"InitialElevation\"] = 35\r\
externalProperties[\"MinElevation\"]     = 35\r\
externalProperties[\"MaxElevation\"]     = 35\r\
externalProperties[\"ReferenceAzimuth\"] = -45	-- Angle around the Y axis where the camera starts. -45 offsets the camera in the -X and +Z directions equally\r\
externalProperties[\"CWAzimuthTravel\"]  = 90	-- How many degrees the camera is allowed to rotate from the reference position, CW as seen from above\r\
externalProperties[\"CCWAzimuthTravel\"] = 90	-- How many degrees the camera is allowed to rotate from the reference position, CCW as seen from above\r\
externalProperties[\"UseAzimuthLimits\"] = false -- Full rotation around Y axis available by default\r\
\r\
local Util = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
local CameraInput = require(script.Parent:WaitForChild(\"CameraInput\"))\r\
\r\
--[[ Services ]]--\r\
local PlayersService = game:GetService('Players')\r\
local VRService = game:GetService(\"VRService\")\r\
\r\
--[[ The Module ]]--\r\
local BaseCamera = require(script.Parent:WaitForChild(\"BaseCamera\"))\r\
local OrbitalCamera = setmetatable({}, BaseCamera)\r\
OrbitalCamera.__index = OrbitalCamera\r\
\r\
\r\
function OrbitalCamera.new()\r\
	local self = setmetatable(BaseCamera.new(), OrbitalCamera)\r\
\r\
	self.lastUpdate = tick()\r\
\r\
	-- OrbitalCamera-specific members\r\
	self.changedSignalConnections = {}\r\
	self.refAzimuthRad = nil\r\
	self.curAzimuthRad = nil\r\
	self.minAzimuthAbsoluteRad = nil\r\
	self.maxAzimuthAbsoluteRad = nil\r\
	self.useAzimuthLimits = nil\r\
	self.curElevationRad = nil\r\
	self.minElevationRad = nil\r\
	self.maxElevationRad = nil\r\
	self.curDistance = nil\r\
	self.minDistance = nil\r\
	self.maxDistance = nil\r\
\r\
	self.gamepadDollySpeedMultiplier = 1\r\
\r\
	self.lastUserPanCamera = tick()\r\
\r\
	self.externalProperties = {}\r\
	self.externalProperties[\"InitialDistance\"] 	= 25\r\
	self.externalProperties[\"MinDistance\"] 		= 10\r\
	self.externalProperties[\"MaxDistance\"] 		= 100\r\
	self.externalProperties[\"InitialElevation\"] 	= 35\r\
	self.externalProperties[\"MinElevation\"] 		= 35\r\
	self.externalProperties[\"MaxElevation\"] 		= 35\r\
	self.externalProperties[\"ReferenceAzimuth\"] 	= -45	-- Angle around the Y axis where the camera starts. -45 offsets the camera in the -X and +Z directions equally\r\
	self.externalProperties[\"CWAzimuthTravel\"] 	= 90	-- How many degrees the camera is allowed to rotate from the reference position, CW as seen from above\r\
	self.externalProperties[\"CCWAzimuthTravel\"] 	= 90	-- How many degrees the camera is allowed to rotate from the reference position, CCW as seen from above\r\
	self.externalProperties[\"UseAzimuthLimits\"] 	= false -- Full rotation around Y axis available by default\r\
	self:LoadNumberValueParameters()\r\
\r\
	return self\r\
end\r\
\r\
function OrbitalCamera:LoadOrCreateNumberValueParameter(name: string, valueType, updateFunction)\r\
	local valueObj = script:FindFirstChild(name)\r\
\r\
	if valueObj and valueObj:isA(valueType) then\r\
		-- Value object exists and is the correct type, use its value\r\
		self.externalProperties[name] = valueObj.Value\r\
	elseif self.externalProperties[name] ~= nil then\r\
		-- Create missing (or replace incorrectly-typed) valueObject with default value\r\
		valueObj = Instance.new(valueType)\r\
		valueObj.Name = name\r\
		valueObj.Parent = script\r\
		valueObj.Value = self.externalProperties[name]\r\
	else\r\
		return\r\
	end\r\
\r\
	if updateFunction then\r\
		if self.changedSignalConnections[name] then\r\
			self.changedSignalConnections[name]:Disconnect()\r\
		end\r\
		self.changedSignalConnections[name] = valueObj.Changed:Connect(function(newValue)\r\
			self.externalProperties[name] = newValue\r\
			updateFunction(self)\r\
		end)\r\
	end\r\
end\r\
\r\
function OrbitalCamera:SetAndBoundsCheckAzimuthValues()\r\
	self.minAzimuthAbsoluteRad = math.rad(self.externalProperties[\"ReferenceAzimuth\"]) - math.abs(math.rad(self.externalProperties[\"CWAzimuthTravel\"]))\r\
	self.maxAzimuthAbsoluteRad = math.rad(self.externalProperties[\"ReferenceAzimuth\"]) + math.abs(math.rad(self.externalProperties[\"CCWAzimuthTravel\"]))\r\
	self.useAzimuthLimits = self.externalProperties[\"UseAzimuthLimits\"]\r\
	if self.useAzimuthLimits then\r\
		self.curAzimuthRad = math.max(self.curAzimuthRad, self.minAzimuthAbsoluteRad)\r\
		self.curAzimuthRad = math.min(self.curAzimuthRad, self.maxAzimuthAbsoluteRad)\r\
	end\r\
end\r\
\r\
function OrbitalCamera:SetAndBoundsCheckElevationValues()\r\
	-- These degree values are the direct user input values. It is deliberate that they are\r\
	-- ranged checked only against the extremes, and not against each other. Any time one\r\
	-- is changed, both of the internal values in radians are recalculated. This allows for\r\
	-- A developer to change the values in any order and for the end results to be that the\r\
	-- internal values adjust to match intent as best as possible.\r\
	local minElevationDeg = math.max(self.externalProperties[\"MinElevation\"], MIN_ALLOWED_ELEVATION_DEG)\r\
	local maxElevationDeg = math.min(self.externalProperties[\"MaxElevation\"], MAX_ALLOWED_ELEVATION_DEG)\r\
\r\
	-- Set internal values in radians\r\
	self.minElevationRad = math.rad(math.min(minElevationDeg, maxElevationDeg))\r\
	self.maxElevationRad = math.rad(math.max(minElevationDeg, maxElevationDeg))\r\
	self.curElevationRad = math.max(self.curElevationRad, self.minElevationRad)\r\
	self.curElevationRad = math.min(self.curElevationRad, self.maxElevationRad)\r\
end\r\
\r\
function OrbitalCamera:SetAndBoundsCheckDistanceValues()\r\
	self.minDistance = self.externalProperties[\"MinDistance\"]\r\
	self.maxDistance = self.externalProperties[\"MaxDistance\"]\r\
	self.curDistance = math.max(self.curDistance, self.minDistance)\r\
	self.curDistance = math.min(self.curDistance, self.maxDistance)\r\
end\r\
\r\
-- This loads from, or lazily creates, NumberValue objects for exposed parameters\r\
function OrbitalCamera:LoadNumberValueParameters()\r\
	-- These initial values do not require change listeners since they are read only once\r\
	self:LoadOrCreateNumberValueParameter(\"InitialElevation\", \"NumberValue\", nil)\r\
	self:LoadOrCreateNumberValueParameter(\"InitialDistance\", \"NumberValue\", nil)\r\
\r\
	-- Note: ReferenceAzimuth is also used as an initial value, but needs a change listener because it is used in the calculation of the limits\r\
	self:LoadOrCreateNumberValueParameter(\"ReferenceAzimuth\", \"NumberValue\", self.SetAndBoundsCheckAzimuthValue)\r\
	self:LoadOrCreateNumberValueParameter(\"CWAzimuthTravel\", \"NumberValue\", self.SetAndBoundsCheckAzimuthValues)\r\
	self:LoadOrCreateNumberValueParameter(\"CCWAzimuthTravel\", \"NumberValue\", self.SetAndBoundsCheckAzimuthValues)\r\
	self:LoadOrCreateNumberValueParameter(\"MinElevation\", \"NumberValue\", self.SetAndBoundsCheckElevationValues)\r\
	self:LoadOrCreateNumberValueParameter(\"MaxElevation\", \"NumberValue\", self.SetAndBoundsCheckElevationValues)\r\
	self:LoadOrCreateNumberValueParameter(\"MinDistance\", \"NumberValue\", self.SetAndBoundsCheckDistanceValues)\r\
	self:LoadOrCreateNumberValueParameter(\"MaxDistance\", \"NumberValue\", self.SetAndBoundsCheckDistanceValues)\r\
	self:LoadOrCreateNumberValueParameter(\"UseAzimuthLimits\", \"BoolValue\", self.SetAndBoundsCheckAzimuthValues)\r\
\r\
	-- Internal values set (in radians, from degrees), plus sanitization\r\
	self.curAzimuthRad = math.rad(self.externalProperties[\"ReferenceAzimuth\"])\r\
	self.curElevationRad = math.rad(self.externalProperties[\"InitialElevation\"])\r\
	self.curDistance = self.externalProperties[\"InitialDistance\"]\r\
\r\
	self:SetAndBoundsCheckAzimuthValues()\r\
	self:SetAndBoundsCheckElevationValues()\r\
	self:SetAndBoundsCheckDistanceValues()\r\
end\r\
\r\
function OrbitalCamera:GetModuleName()\r\
	return \"OrbitalCamera\"\r\
end\r\
\r\
function OrbitalCamera:SetInitialOrientation(humanoid: Humanoid)\r\
	if not humanoid or not humanoid.RootPart then\r\
		warn(\"OrbitalCamera could not set initial orientation due to missing humanoid\")\r\
		return\r\
	end\r\
	assert(humanoid.RootPart, \"\")\r\
	local newDesiredLook = (humanoid.RootPart.CFrame.LookVector - Vector3.new(0,0.23,0)).Unit\r\
	local horizontalShift = Util.GetAngleBetweenXZVectors(newDesiredLook, self:GetCameraLookVector())\r\
	local vertShift = math.asin(self:GetCameraLookVector().Y) - math.asin(newDesiredLook.Y)\r\
	if not Util.IsFinite(horizontalShift) then\r\
		horizontalShift = 0\r\
	end\r\
	if not Util.IsFinite(vertShift) then\r\
		vertShift = 0\r\
	end\r\
end\r\
\r\
--[[ Functions of BaseCamera that are overridden by OrbitalCamera ]]--\r\
function OrbitalCamera:GetCameraToSubjectDistance()\r\
	return self.curDistance\r\
end\r\
\r\
function OrbitalCamera:SetCameraToSubjectDistance(desiredSubjectDistance)\r\
	local player = PlayersService.LocalPlayer\r\
	if player then\r\
		self.currentSubjectDistance = math.clamp(desiredSubjectDistance, self.minDistance, self.maxDistance)\r\
\r\
		-- OrbitalCamera is not allowed to go into the first-person range\r\
		self.currentSubjectDistance = math.max(self.currentSubjectDistance, self.FIRST_PERSON_DISTANCE_THRESHOLD)\r\
	end\r\
	self.inFirstPerson = false\r\
	self:UpdateMouseBehavior()\r\
	return self.currentSubjectDistance\r\
end\r\
\r\
function OrbitalCamera:CalculateNewLookVector(suppliedLookVector: Vector3, xyRotateVector: Vector2): Vector3\r\
	local currLookVector: Vector3 = suppliedLookVector or self:GetCameraLookVector()\r\
	local currPitchAngle: number = math.asin(currLookVector.Y)\r\
	local yTheta: number = math.clamp(xyRotateVector.Y, currPitchAngle - math.rad(MAX_ALLOWED_ELEVATION_DEG), currPitchAngle - math.rad(MIN_ALLOWED_ELEVATION_DEG))\r\
	local constrainedRotateInput: Vector2 = Vector2.new(xyRotateVector.X, yTheta)\r\
	local startCFrame: CFrame = CFrame.new(ZERO_VECTOR3, currLookVector)\r\
	local newLookVector: Vector3 = (CFrame.Angles(0, -constrainedRotateInput.X, 0) * startCFrame * CFrame.Angles(-constrainedRotateInput.Y,0,0)).LookVector\r\
	return newLookVector\r\
end\r\
\r\
-- [[ Update ]]--\r\
function OrbitalCamera:Update(dt: number): (CFrame, CFrame)\r\
	local now = tick()\r\
	local timeDelta = (now - self.lastUpdate)\r\
	local userPanningTheCamera = CameraInput.getRotation() ~= Vector2.new()\r\
	local camera = 	workspace.CurrentCamera\r\
	local newCameraCFrame = camera.CFrame\r\
	local newCameraFocus = camera.Focus\r\
	local player = PlayersService.LocalPlayer\r\
	local cameraSubject = camera and camera.CameraSubject\r\
	local isInVehicle = cameraSubject and cameraSubject:IsA('VehicleSeat')\r\
	local isOnASkateboard = cameraSubject and cameraSubject:IsA('SkateboardPlatform')\r\
\r\
	if self.lastUpdate == nil or timeDelta > 1 then\r\
		self.lastCameraTransform = nil\r\
	end\r\
\r\
	-- Reset tween speed if user is panning\r\
	if userPanningTheCamera then\r\
		self.lastUserPanCamera = tick()\r\
	end\r\
\r\
	local subjectPosition = self:GetSubjectPosition()\r\
\r\
	if subjectPosition and player and camera then\r\
\r\
		-- Process any dollying being done by gamepad\r\
		-- TODO: Move this\r\
		if self.gamepadDollySpeedMultiplier ~= 1 then\r\
			self:SetCameraToSubjectDistance(self.currentSubjectDistance * self.gamepadDollySpeedMultiplier)\r\
		end\r\
\r\
		local VREnabled = VRService.VREnabled\r\
		newCameraFocus = VREnabled and self:GetVRFocus(subjectPosition, timeDelta) or CFrame.new(subjectPosition)\r\
\r\
		local flaggedRotateInput = CameraInput.getRotation()\r\
\r\
		local cameraFocusP = newCameraFocus.p\r\
		if VREnabled and not self:IsInFirstPerson() then\r\
			local cameraHeight = self:GetCameraHeight()\r\
			local vecToSubject: Vector3 = (subjectPosition - camera.CFrame.p)\r\
			local distToSubject: number = vecToSubject.Magnitude\r\
\r\
			-- Only move the camera if it exceeded a maximum distance to the subject in VR\r\
			if distToSubject > self.currentSubjectDistance or flaggedRotateInput.X ~= 0 then\r\
				local desiredDist = math.min(distToSubject, self.currentSubjectDistance)\r\
\r\
				-- Note that CalculateNewLookVector is overridden from BaseCamera\r\
				vecToSubject = self:CalculateNewLookVector(vecToSubject.Unit * X1_Y0_Z1, Vector2.new(flaggedRotateInput.X, 0)) * desiredDist\r\
\r\
				local newPos = cameraFocusP - vecToSubject\r\
				local desiredLookDir = camera.CFrame.LookVector\r\
				if flaggedRotateInput.X ~= 0 then\r\
					desiredLookDir = vecToSubject\r\
				end\r\
				local lookAt = Vector3.new(newPos.X + desiredLookDir.X, newPos.Y, newPos.Z + desiredLookDir.Z)\r\
				newCameraCFrame = CFrame.new(newPos, lookAt) + Vector3.new(0, cameraHeight, 0)\r\
			end\r\
		else\r\
			-- rotateInput is a Vector2 of mouse movement deltas since last update\r\
			self.curAzimuthRad = self.curAzimuthRad - flaggedRotateInput.X\r\
\r\
			if self.useAzimuthLimits then\r\
				self.curAzimuthRad = math.clamp(self.curAzimuthRad, self.minAzimuthAbsoluteRad, self.maxAzimuthAbsoluteRad)\r\
			else\r\
				self.curAzimuthRad = (self.curAzimuthRad ~= 0) and (math.sign(self.curAzimuthRad) * (math.abs(self.curAzimuthRad) % TAU)) or 0\r\
			end\r\
\r\
			self.curElevationRad = math.clamp(self.curElevationRad + flaggedRotateInput.Y, self.minElevationRad, self.maxElevationRad)\r\
\r\
			local cameraPosVector = self.currentSubjectDistance * ( CFrame.fromEulerAnglesYXZ( -self.curElevationRad, self.curAzimuthRad, 0 ) * UNIT_Z )\r\
			local camPos = subjectPosition + cameraPosVector\r\
\r\
			newCameraCFrame = CFrame.new(camPos, subjectPosition)\r\
		end\r\
\r\
		self.lastCameraTransform = newCameraCFrame\r\
		self.lastCameraFocus = newCameraFocus\r\
		if (isInVehicle or isOnASkateboard) and cameraSubject:IsA('BasePart') then\r\
			self.lastSubjectCFrame = cameraSubject.CFrame\r\
		else\r\
			self.lastSubjectCFrame = nil\r\
		end\r\
	end\r\
\r\
	self.lastUpdate = now\r\
	return newCameraCFrame, newCameraFocus\r\
end\r\
\r\
return OrbitalCamera\r\
" end)
I[257] = Instance.new("ModuleScript")
I[257].Name = "VRBaseCamera"
set(I[257], "Source", "")
pcall(function() I[257].Source ..= "--!nonstrict\r\
--[[\r\
	VRBaseCamera - Base class for VR camera\r\
	2021 Roblox VR\r\
--]]\r\
\r\
--[[ Local Constants ]]--\r\
local VR_ANGLE = math.rad(15)\r\
local VR_PANEL_SIZE = 512\r\
local VR_ZOOM = 7\r\
local VR_FADE_SPEED = 10 -- 1/10 second\r\
local VR_SCREEN_EGDE_BLEND_TIME = 0.14\r\
local VR_SEAT_OFFSET = Vector3.new(0,4,0)\r\
\r\
local FFlagUserVRVehicleCamera\r\
do\r\
	local success, result = pcall(function()\r\
		return UserSettings():IsUserFeatureEnabled(\"UserVRVehicleCamera2\")\r\
	end)\r\
	FFlagUserVRVehicleCamera = success and result\r\
end\r\
\r\
local VRService = game:GetService(\"VRService\")\r\
\r\
local CameraInput = require(script.Parent:WaitForChild(\"CameraInput\"))\r\
local ZoomController = require(script.Parent:WaitForChild(\"ZoomController\"))\r\
\r\
local Players = game:GetService(\"Players\")\r\
local player = Players.LocalPlayer\r\
\r\
local Lighting = game:GetService(\"Lighting\")\r\
local RunService = game:GetService(\"RunService\")\r\
\r\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\r\
\r\
--[[ The Module ]]--\r\
local BaseCamera = require(script.Parent:WaitForChild(\"BaseCamera\"))\r\
local VRBaseCamera = setmetatable({}, BaseCamera)\r\
VRBaseCamera.__index = VRBaseCamera\r\
\r\
function VRBaseCamera.new()\r\
	local self = setmetatable(BaseCamera.new(), VRBaseCamera)\r\
	\r\
	-- zoom levels cycles when pressing R3 on a gamepad, not multiplied by headscale yet\r\
	self.gamepadZoomLevels = {0, VR_ZOOM}\r\
	\r\
	-- need to save headscale value to respond to changes\r\
	self.headScale = 1\r\
\r\
	self:SetCameraToSubjectDistance(VR_ZOOM)\r\
\r\
	-- VR screen effect\r\
	self.VRFadeResetTimer = 0\r\
	self.VREdgeBlurTimer = 0\r\
\r\
	-- initialize vr specific variables\r\
	self.gamepadResetConnection = nil\r\
	self.needsReset = true\r\
	self.recentered = false\r\
	\r\
	-- timer for step rotation\r\
	self:Reset()\r\
	\r\
	return self\r\
end\r\
\r\
function VRBaseCamera:Reset()\r\
	self.stepRotateTimeout = 0\r\
end\r\
\r\
function VRBaseCamera:GetModuleName()\r\
	return \"VRBaseCamera\"\r\
end\r\
\r\
function VRBaseCamera:GamepadZoomPress()\r\
	BaseCamera.GamepadZoomPress(self)\r\
\r\
	-- don't want the spring animation in VR, may cause motion sickness\r\
	self:GamepadReset()\r\
	self:ResetZoom()\r\
end\r\
\r\
function VRBaseCamera:GamepadReset()\r\
	self.stepRotateTimeout = 0\r\
	self.needsReset = true\r\
end\r\
\r\
function VRBaseCamera:ResetZoom()\r\
	ZoomController.SetZoomParameters(self.currentSubjectDistance, 0)\r\
	ZoomController.ReleaseSpring()\r\
end\r\
\r\
function VRBaseCamera:OnEnabledChanged()\r\
	BaseCamera.OnEnabledChanged(self)\r\
\r\
	if self.enabled then\r\
		self.gamepadResetConnection = CameraInput.gamepadReset:Connect(function()\r\
			self:GamepadReset()\r\
		end)\r\
		\r\
		-- reset on options change\r\
		self.thirdPersonOptionChanged = VRService:GetPropertyChangedSignal(\"ThirdPersonFollowCamEnabled\"):Connect(function()\r\
			if FFlagUserVRVehicleCamera then\r\
				self:Reset()\r\
			else\r\
				-- only need to reset third person options if in third person\r\
				if not self:IsInFirstPerson() then\r\
					self:Reset()\r\
				end \r\
			end\r\
		end)\r\
		\r\
		self.vrRecentered = VRService.UserCFrameChanged:Connect(function(userCFrame, _)\r\
			if userCFrame == Enum.UserCFrame.Floor then\r\
				self.recentered = true\r\
			end\r\
		end)\r\
	else\r\
		-- make sure zoom is reset when switching to another camera\r\
		if self.inFirstPerson then\r\
			self:GamepadZoomPress()\r\
		end\r\
\r\
		-- disconnect connections\r\
		if self.thirdPersonOptionChanged then\r\
			self.thirdPersonOptionChanged:Disconnect()\r\
			self.thirdPersonOptionChanged = nil\r\
		end\r\
\r\
		if self.vrRecentered then\r\
			self.vrRecentered:Disconnect()\r\
			self.vrRecentered = nil\r\
		end\r\
		\r\
		if self.cameraHeadScaleChangedConn then\r\
			self.cameraHeadScaleChangedConn:Disconnect()\r\
			self.cameraHeadScaleChangedConn = nil\r\
		end\r\
\r\
		if self.gamepadResetConnection then\r\
			self.gamepadResetConnection:Disconnect()\r\
			self.gamepadResetConnection = nil\r\
		end\r\
\r\
		-- reset VR effects\r\
		self.VREdgeBlurTimer = 0\r\
		self:UpdateEdgeBlur(player, 1)\r\
		local VRFade = Lighting:FindFirstChild(\"VRFade\")\r\
		if VRFade then\r\
			VRFade.Brightness = 0\r\
		end\r\
	end\r\
end\r\
\r\
function VRBaseCamera:OnCurrentCameraChanged()\r\
	BaseCamera.OnCurrentCameraChanged(self)\r\
\r\
	-- disconnect connections to reestablish on new camera\r\
	if self.cameraHeadScaleChangedConn then\r\
		self.cameraHeadScaleChangedConn:Disconnect()\r\
		self.cameraHeadScaleChangedConn = nil\r\
	end\r\
	\r\
	-- add new connections if camera is valid\r\
	local camera = workspace.CurrentCamera :: Camera\r\
	if camera then\r\
		self.cameraHeadScaleChangedConn = camera:GetPropertyChangedSignal(\"HeadScale\"):Connect(function() self:OnHeadScaleChanged() end)\r\
		self:OnHeadScaleChanged()\r\
	end\r\
end\r\
\r\
function VRBaseCamera:OnHeadScaleChanged()\r\
\r\
	local camera = workspace.CurrentCamera :: Camera\r\
	local newHeadScale = camera.HeadScale\r\
	\r\
	-- scale zoom levels by headscale\r\
	for i, zoom in self.gamepadZoomLevels do\r\
		self.gamepadZoomLevels[i] = zoom * newHeadScale / self.headScale\r\
	end\r\
		\r\
	-- rescale current distance\r\
	self:SetCameraToSubjectDistance(self:GetCameraToSubjectDistance()  * newHeadScale / self.headScale)\r\
	self.headScale = newHeadScale\r\
end\r\
\r\
-- defines subject and height of VR camera\r\
function VRBaseCamera:GetVRFocus(subjectPosition, timeDelta)\r\
	local lastFocus = self.lastCameraFocus or subjectPosition\r\
\r\
	self.cameraTranslationConstraints = Vector3.new(\r\
		self.cameraTranslationConstraints.x,\r\
		math.min(1, self.cameraTranslationConstraints.y + timeDelta),\r\
		self.cameraTranslationConstraints.z)\r\
\r\
	local cameraHeightDelta = Vector3.new(0, self:GetCameraHeight(), 0)\r\
	local newFocus = CFrame.new(Vector3.new(subjectPosition.x, lastFocus.y, subjectPosition.z):\r\
			Lerp(subjectPosition + cameraHeightDelta, self.cameraTranslationConstraints.y))\r\
\r\
	return newFocus\r\
end\r\
\r\
-- (VR) Screen effects --------------\r\
function VRBaseCamera:StartFadeFromBlack()\r\
	if UserGameSettings.VignetteEnabled == false then\r\
		return\r\
	end\r\
\r\
	local VRFade = Lighting:FindFirstChild(\"VRFade\")\r\
	if not VRFade then\r\
		VRFade = Instance.new(\"ColorCorrectionEffect\")\r\
		VRFade.Name = \"VRFade\"\r\
		VRFade.Parent = Lighting\r\
	end\r\
	VRFade.Brightness = -1\r\
	self.VRFadeResetTimer = 0.1\r\
end\r\
\r\
function VRBaseCamera:UpdateFadeFromBlack(timeDelta: number)\r\
	local VRFade = Lighting:FindFirstChild(\"VRFade\")\r\
	if self.VRFadeResetTimer > 0  then\r\
		self.VRFadeResetTimer = math.max(self.VRFadeResetTimer - timeDelta, 0)\r\
\r\
		local VRFade = Lighting:FindFirstChild(\"VRFade\")\r\
		if VRFade and VRFade.Brightness < 0 then\r\
			VRFade.Brightness = math.min(VRFade.Brightness + timeDelta * VR_FADE_SPEED, 0)\r\
		end\r\
	else\r\
		if VRFade then -- sanity check, VRFade off\r\
			VRFade.Brightness = 0\r\
		end\r\
	end\r\
end\r\
\r\
function VRBaseCamera:StartVREdgeBlur(player)\r\
	if UserGameSettings.VignetteEnabled == false then\r\
		return\r\
	end\r\
\r\
	local blurPart = nil\r\
	blurPart = (workspace.CurrentCamera :: Camera):FindFirstChild(\"VRBlurPart\")\r\
	if not blurPart then\r\
		local basePartSize = Vector3.new(0.44,0.47,1)\r\
		blurPart = Instance.new(\"Part\")\r\
		blurPart.Name = \"VRBlurPart\"\r\
		blurPart.Parent = workspace.CurrentCamera\r\
		blurPart.CanTouch = false\r\
		blurPart.CanCollide = false\r\
		blurPart.CanQuery = false\r\
		blurPart.Anchored = true\r\
		blurPart.Size = basePartSize\r\
		blurPart.Transparency = 1\r\
		blurPart.CastShadow = false\r\
\r\
		RunService.RenderStepped:Connect(function(step)\r\
			local userHeadCF = VRService:GetUserCFrame(Enum.UserCFrame.Head)\r\
\r\
			local vrCF = (workspace.CurrentCamera :: Camera).CFrame * (CFrame.new(userHeadCF.p * (workspace.CurrentCamera :: Camera).HeadScale) * (userHeadCF - userHeadCF.p))\r\
			blurPart.CFrame = (vrCF * CFrame.Angles(0, math.rad(180), 0)) + vrCF.LookVector * (1.05 * (workspace.CurrentCamera :: Camera).HeadScale)\r\
			blurPart.Size = basePartSize * (workspace.CurrentCamera :: Camera).HeadScale\r\
		end)\r\
	end\r\
\r\
	local VRScreen = player.PlayerGui:FindFirstChild(\"VRBlurScreen\")\r\
	local VRBlur = nil\r\
	if VRScreen then\r\
		VRBlur = VRScreen:FindFirstChild(\"VRBlur\")\r\
	end\r\
\r\
	if not VRBlur then\r\
		if not VRScreen then\r\
			VRScreen = Instance.new(\"SurfaceGui\") or Instance.new(\"ScreenGui\")\r\
		end\r\
\r\
		VRScreen.Name = \"VRBlurScreen\"\r\
		VRScreen.Parent = player.PlayerGui\r\
\r\
		VRScreen.Adornee = blurPart\r\
\r\
		VRBlur = Instance.new(\"ImageLabel\")\r\
		VRBlur.Name = \"VRBlur\"\r\
		VRBlur.Parent = VRScreen\r\
\r\
		VRBlur.Image = \"rbxasset://textures/ui/VR/edgeBlur.png\"\r\
		VRBlur.AnchorPoint = Vector2.new(0.5, 0.5)\r\
		VRBlur.Position = UDim2.new(0.5, 0, 0.5, 0)\r\
\r\
		-- this computes the ratio between the GUI 3D panel and the VR viewport\r\
		-- adding 15% overshoot for edges on 2 screen headsets\r\
		local ratioX = (workspace.CurrentCamera :: Camera).ViewportSize.X * 2.3 / VR_PANEL_SIZE\r\
		local ratioY = (workspace.CurrentCamera :: Camera).ViewportSize.Y * 2.3 / VR_PANEL_SIZE\r\
\r\
		VRBlur.Size = UDim2.fromScale(ratioX, ratioY)\r\
		VRBlur.BackgroundTransparency = 1\r\
		VRBlur.Active = true\r\
		VRBlur.ScaleType = Enum.ScaleType.Stretch\r\
	end\r\
\r\
	VRBlur.Visible = true\r\
	VRBlur.ImageTransparency = 0\r\
	self.VREdgeBlurTimer = VR_SCREEN_EGDE_BLEND_TIME\r\
end\r\
\r\
function VRBaseCamera:UpdateEdgeBlur(player, timeDelta)\r\
	local VRScreen = player.PlayerGui:FindFirstChild(\"VRBlurScreen\")\r\
	local VRBlur = nil\r\
	if VRScreen then\r\
		VRBlur = VRScreen:FindFirstChild(\"VRBlur\")\r\
	end\r\
\r\
	if VRBlur then\r\
		if self.VREdgeBlurTimer > 0 then\r\
			self.VREdgeBlurTimer = self.VREdgeBlurTimer - timeDelta\r\
\r\
			local VRScreen = player.PlayerGui:FindFirstChild(\"VRBlurScreen\")\r\
			if VRScreen then\r\
				local VRBlur = VRScreen:FindFirstChild(\"VRBlur\")\r\
				if VRBlur then\r\
					VRBlur.ImageTransparency = 1.0 - math.clamp(self.VREdgeBlurTimer, 0.01,\r\
						VR_SCREEN_EGDE_BLEND_TIME) * (1/VR_SCREEN_EGDE_BLEND_TIME)\r\
				end\r\
			end\r\
		else\r\
			VRBlur.Visible = false\r\
		end\r\
	end\r\
end\r\
\r\
function VRBaseCamera:GetCameraHeight()\r\
	if not self.inFirstPerson then\r\
		return math.sin(VR_ANGLE) * self.currentSubjectDistance\r\
	end\r\
	return 0\r\
end\r\
\r\
function VRBaseCamera:GetSubjectCFrame(): CFrame\r\
	local result = BaseCamera.GetSubjectCFrame(self)\r\
	local camera = workspace.CurrentCamera\r\
	local cameraSubject = camera and camera.CameraSubject\r\
\r\
	if not cameraSubject then\r\
		return result\r\
	end\r\
\r\
	-- new VR system overrides\r\
	if cameraSubject:IsA(\"Humanoid\") then\r\
		local humanoid = cameraSubject\r\
		local humanoidIsDead = humanoid:GetState() == Enum.HumanoidStateType.Dead\r\
\r\
		if humanoidIsDead and humanoid == self.lastSubject then\r\
			result = self.lastSubjectCFrame\r\
		end\r\
	end\r\
\r\
	if result then\r\
		self.lastSubjectCFrame = result\r\
	end\r\
\r\
	return result\r\
end\r\
\r\
function VRBaseCamera:GetSubjectPosition(): Vector3?\r\
	local result = BaseCamera.GetSubjectPosition(self)\r\
\r\
	-- new VR system overrides\r\
	local camera = game.Workspace.CurrentCamera\r\
	local cameraSubject = camera and camera.CameraSubject\r\
	if cameraSubject then\r\
		if cameraSubject:IsA(\"Humanoid\") then\r\
			local humanoid = cameraSubject\r\
			local humanoidIsDead = humanoid:GetState() == Enum.HumanoidStateType.Dead\r\
\r\
			if  humanoidIsDead and humanoid == self.lastSubject then\r\
				result = self.lastSubjectPosition\r\
			end\r\
		elseif cameraSubject:IsA(\"VehicleSeat\") then\r\
			local offset = VR_SEAT_OFFSET\r\
			result = cameraSubject.CFrame.p + cameraSubject.CFrame:vectorToWorldSpace(offset)\r\
		end\r\
	else\r\
		return nil\r\
	end\r\
\r\
	self.lastSubjectPosition = result\r\
\r\
	return result\r\
end\r\
\r\
-- gets the desired rotation accounting for smooth rotation. Manages fades and resets resulting \r\
-- from rotation\r\
function VRBaseCamera:getRotation(dt)\r\
	local rotateInput = CameraInput.getRotation()\r\
	local yawDelta = 0\r\
	\r\
	if UserGameSettings.VRSmoothRotationEnabled then\r\
		yawDelta = rotateInput.X * 40 * dt\r\
	else\r\
		\r\
		if math.abs(rotateInput.X) > 0.03 then\r\
			if self.stepRotateTimeout > 0 then\r\
				self.stepRotateTimeout -= dt\r\
			end\r\
			\r\
			if self.stepRotateTimeout <= 0 then\r\
				yawDelta = 1\r\
				if rotateInput.X < 0 then\r\
					yawDelta = -1\r\
				end\r\
				\r\
				yawDelta *= math.rad(30)\r\
				self:StartFadeFromBlack()\r\
				self.stepRotateTimeout = 0.25\r\
			end\r\
		elseif math.abs(rotateInput.X) < 0.02 then\r\
			self.stepRotateTimeout = 0 -- allow fast rotation when spamming input\r\
		end\r\
	end\r\
	\r\
	return yawDelta\r\
\r\
end\r\
\r\
-----------------------------\r\
\r\
return VRBaseCamera" end)
I[258] = Instance.new("ModuleScript")
I[258].Name = "Invisicam"
set(I[258], "Source", "")
pcall(function() I[258].Source ..= "--!nonstrict\r\
--[[\r\
	Invisicam - Occlusion module that makes objects occluding character view semi-transparent\r\
	2018 Camera Update - AllYourBlox\r\
--]]\r\
\r\
--[[ Top Level Roblox Services ]]--\r\
local PlayersService = game:GetService(\"Players\")\r\
\r\
--[[ Constants ]]--\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
local USE_STACKING_TRANSPARENCY = true	-- Multiple items between the subject and camera get transparency values that add up to TARGET_TRANSPARENCY\r\
local TARGET_TRANSPARENCY = 0.75 -- Classic Invisicam's Value, also used by new invisicam for parts hit by head and torso rays\r\
local TARGET_TRANSPARENCY_PERIPHERAL = 0.5 -- Used by new SMART_CIRCLE mode for items not hit by head and torso rays\r\
\r\
local MODE = {\r\
	--CUSTOM = 1, 		-- Retired, unused\r\
	LIMBS = 2, 			-- Track limbs\r\
	MOVEMENT = 3, 		-- Track movement\r\
	CORNERS = 4, 		-- Char model corners\r\
	CIRCLE1 = 5, 		-- Circle of casts around character\r\
	CIRCLE2 = 6, 		-- Circle of casts around character, camera relative\r\
	LIMBMOVE = 7, 		-- LIMBS mode + MOVEMENT mode\r\
	SMART_CIRCLE = 8, 	-- More sample points on and around character\r\
	CHAR_OUTLINE = 9,	-- Dynamic outline around the character\r\
}\r\
\r\
local LIMB_TRACKING_SET = {\r\
	-- Body parts common to R15 and R6\r\
	['Head'] = true,\r\
\r\
	-- Body parts unique to R6\r\
	['Left Arm'] = true,\r\
	['Right Arm'] = true,\r\
	['Left Leg'] = true,\r\
	['Right Leg'] = true,\r\
\r\
	-- Body parts unique to R15\r\
	['LeftLowerArm'] = true,\r\
	['RightLowerArm'] = true,\r\
	['LeftUpperLeg'] = true,\r\
	['RightUpperLeg'] = true\r\
}\r\
\r\
local CORNER_FACTORS = {\r\
	Vector3.new(1,1,-1),\r\
	Vector3.new(1,-1,-1),\r\
	Vector3.new(-1,-1,-1),\r\
	Vector3.new(-1,1,-1)\r\
}\r\
\r\
local CIRCLE_CASTS = 10\r\
local MOVE_CASTS = 3\r\
local SMART_CIRCLE_CASTS = 24\r\
local SMART_CIRCLE_INCREMENT = 2.0 * math.pi / SMART_CIRCLE_CASTS\r\
local CHAR_OUTLINE_CASTS = 24\r\
\r\
-- Used to sanitize user-supplied functions\r\
local function AssertTypes(param, ...)\r\
	local allowedTypes = {}\r\
	local typeString = ''\r\
	for _, typeName in pairs({...}) do\r\
		allowedTypes[typeName] = true\r\
		typeString = typeString .. (typeString == '' and '' or ' or ') .. typeName\r\
	end\r\
	local theType = type(param)\r\
	assert(allowedTypes[theType], typeString .. \" type expected, got: \" .. theType)\r\
end\r\
\r\
-- Helper function for Determinant of 3x3, not in CameraUtils for performance reasons\r\
local function Det3x3(a: number,b: number,c: number,d: number,e: number,f: number,g: number,h: number,i: number): number\r\
	return (a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g))\r\
end\r\
\r\
-- Smart Circle mode needs the intersection of 2 rays that are known to be in the same plane\r\
-- because they are generated from cross products with a common vector. This function is computing\r\
-- that intersection, but it's actually the general solution for the point halfway between where\r\
-- two skew lines come nearest to each other, which is more forgiving.\r\
local function RayIntersection(p0: Vector3, v0: Vector3, p1: Vector3, v1: Vector3): Vector3\r\
	local v2 = v0:Cross(v1)\r\
	local d1 = p1.X - p0.X\r\
	local d2 = p1.Y - p0.Y\r\
	local d3 = p1.Z - p0.Z\r\
	local denom = Det3x3(v0.X,-v1.X,v2.X,v0.Y,-v1.Y,v2.Y,v0.Z,-v1.Z,v2.Z)\r\
\r\
	if (denom == 0) then\r\
		return ZERO_VECTOR3 -- No solution (rays are parallel)\r\
	end\r\
\r\
	local t0 = Det3x3(d1,-v1.X,v2.X,d2,-v1.Y,v2.Y,d3,-v1.Z,v2.Z) / denom\r\
	local t1 = Det3x3(v0.X,d1,v2.X,v0.Y,d2,v2.Y,v0.Z,d3,v2.Z) / denom\r\
	local s0 = p0 + t0 * v0\r\
	local s1 = p1 + t1 * v1\r\
	local s = s0 + 0.5 * ( s1 - s0 )\r\
\r\
	-- 0.25 studs is a threshold for deciding if the rays are\r\
	-- close enough to be considered intersecting, found through testing\r\
	if (s1-s0).Magnitude < 0.25 then\r\
		return s\r\
	else\r\
		return ZERO_VECTOR3\r\
	end\r\
end\r\
\r\
\r\
\r\
--[[ The Module ]]--\r\
local BaseOcclusion = require(script.Parent:WaitForChild(\"BaseOcclusion\"))\r\
local Invisicam = setmetatable({}, BaseOcclusion)\r\
Invisicam.__index = Invisicam\r\
\r\
function Invisicam.new()\r\
	local self = setmetatable(BaseOcclusion.new(), Invisicam)\r\
\r\
	self.char = nil\r\
	self.humanoidRootPart = nil\r\
	self.torsoPart = nil\r\
	self.headPart = nil\r\
\r\
	self.childAddedConn = nil\r\
	self.childRemovedConn = nil\r\
\r\
	self.behaviors = {} 	-- Map of modes to behavior fns\r\
	self.behaviors[MODE.LIMBS] = self.LimbBehavior\r\
	self.behaviors[MODE.MOVEMENT] = self.MoveBehavior\r\
	self.behaviors[MODE.CORNERS] = self.CornerBehavior\r\
	self.behaviors[MODE.CIRCLE1] = self.CircleBehavior\r\
	self.behaviors[MODE.CIRCLE2] = self.CircleBehavior\r\
	self.behaviors[MODE.LIMBMOVE] = self.LimbMoveBehavior\r\
	self.behaviors[MODE.SMART_CIRCLE] = self.SmartCircleBehavior\r\
	self.behaviors[MODE.CHAR_OUTLINE] = self.CharacterOutlineBehavior\r\
\r\
	self.mode = MODE.SMART_CIRCLE\r\
	self.behaviorFunction = self.SmartCircleBehavior\r\
\r\
	self.savedHits = {} 	-- Objects currently being faded in/out\r\
	self.trackedLimbs = {}	-- Used in limb-tracking casting modes\r\
\r\
	self.camera = game.Workspace.CurrentCamera\r\
\r\
	self.enabled = false\r\
	return self\r\
end\r\
\r\
function Invisicam:Enable(enable)\r\
	self.enabled = enable\r\
\r\
	if not enable then\r\
		self:Cleanup()\r\
	end\r\
end\r\
\r\
function Invisicam:GetOcclusionMode()\r\
	return Enum.DevCameraOcclusionMode.Invisicam\r\
end\r\
\r\
--[[ Module functions ]]--\r\
function Invisicam:LimbBehavior(castPoints)\r\
	for limb, _ in pairs(self.trackedLimbs) do\r\
		castPoints[#castPoints + 1] = limb.Position\r\
	end\r\
end\r\
\r\
function Invisicam:MoveBehavior(castPoints)\r\
	for i = 1, MOVE_CASTS do\r\
		local position: Vector3, velocity: Vector3 = self.humanoidRootPart.Position, self.humanoidRootPart.Velocity\r\
		local horizontalSpeed: number = Vector3.new(velocity.X, 0, velocity.Z).Magnitude / 2\r\
		local offsetVector: Vector3 = (i - 1) * self.humanoidRootPart.CFrame.lookVector :: Vector3 * horizontalSpeed\r\
		castPoints[#castPoints + 1] = position + offsetVector\r\
	end\r\
end\r\
\r\
function Invisicam:CornerBehavior(castPoints)\r\
	local cframe: CFrame = self.humanoidRootPart.CFrame\r\
	local centerPoint: Vector3 = cframe.Position\r\
	local rotation = cframe - centerPoint\r\
	local halfSize = self.char:GetExtentsSize() / 2 --NOTE: Doesn't update w/ limb animations\r\
	castPoints[#castPoints + 1] = centerPoint\r\
	for i = 1, #CORNER_FACTORS do\r\
		castPoints[#castPoints + 1] = centerPoint + (rotation * (halfSize * CORNER_FACTORS[i]))\r\
	end\r\
end\r\
\r\
function Invisicam:CircleBehavior(castPoints)\r\
	local cframe: CFrame\r\
	if self.mode == MODE.CIRCLE1 then\r\
		cframe = self.humanoidRootPart.CFrame\r\
	else\r\
		local camCFrame: CFrame = self.camera.CoordinateFrame\r\
		cframe = camCFrame - camCFrame.Position + self.humanoidRootPart.Position\r\
	end\r\
	castPoints[#castPoints + 1] = cframe.Position\r\
	for i = 0, CIRCLE_CASTS - 1 do\r\
		local angle = (2 * math.pi / CIRCLE_CASTS) * i\r\
		local offset = 3 * Vector3.new(math.cos(angle), math.sin(angle), 0)\r\
		castPoints[#castPoints + 1] = cframe * offset\r\
	end\r\
end\r\
\r\
function Invisicam:LimbMoveBehavior(castPoints)\r\
	self:LimbBehavior(castPoints)\r\
	self:MoveBehavior(castPoints)\r\
end\r\
\r\
function Invisicam:CharacterOutlineBehavior(castPoints)\r\
	local torsoUp = self.torsoPart.CFrame.upVector.unit\r\
	local torsoRight = self.torsoPart.CFrame.rightVector.unit\r\
\r\
	-- Torso cross of points for interior coverage\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p + torsoUp\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p - torsoUp\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p + torsoRight\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p - torsoRight\r\
	if self.headPart then\r\
		castPoints[#castPoints + 1] = self.headPart.CFrame.p\r\
	end\r\
\r\
	local cframe = CFrame.new(ZERO_VECTOR3,Vector3.new(self.camera.CoordinateFrame.lookVector.X,0,self.camera.CoordinateFrame.lookVector.Z))\r\
	local centerPoint = (self.torsoPart and self.torsoPart.Position or self.humanoidRootPart.Position)\r\
\r\
	local partsWhitelist = {self.torsoPart}\r\
	if self.headPart then\r\
		partsWhitelist[#partsWhitelist + 1] = self.headPart\r\
	end\r\
\r\
	for i = 1, CHAR_OUTLINE_CASTS do\r\
		local angle = (2 * math.pi * i / CHAR_OUTLINE_CASTS)\r\
		local offset = cframe * (3 * Vector3.new(math.cos(angle), math.sin(angle), 0))\r\
\r\
		offset = Vector3.new(offset.X, math.max(offset.Y, -2.25), offset.Z)\r\
\r\
		local ray = Ray.new(centerPoint + offset, -3 * offset)\r\
		local hit, hitPoint = game.Workspace:FindPartOnRayWithWhitelist(ray, partsWhitelist, false)\r\
\r\
		if hit then\r\
			-- Use hit point as the cast point, but nudge it slightly inside the character so that bumping up against\r\
			-- walls is less likely to cause a transparency glitch\r\
			castPoints[#castPoints + 1] = hitPoint + 0.2 * (centerPoint - hitPoint).unit\r\
		end\r\
	end\r\
end\r\
\r\
function Invisicam:SmartCircleBehavior(castPoints)\r\
	local torsoUp = self.torsoPart.CFrame.upVector.unit\r\
	local torsoRight = self.torsoPart.CFrame.rightVector.unit\r\
\r\
	-- SMART_CIRCLE mode includes rays to head and 5 to the torso.\r\
	-- Hands, arms, legs and feet are not included since they\r\
	-- are not canCollide and can therefore go inside of parts\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p + torsoUp\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p - torsoUp\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p + torsoRight\r\
	castPoints[#castPoints + 1] = self.torsoPart.CFrame.p - torsoRight\r\
	if self.headPart then\r\
		castPoints[#castPoints + 1] = self.headPart.CFrame.p\r\
	end\r\
\r\
	local cameraOrientation = self.camera.CFrame - self.camera.CFrame.p\r\
	local torsoPoint = Vector3.new(0,0.5,0) + (self.torsoPart and self.torsoPart.Position or self.humanoidRootPart.Position)\r\
	local radius = 2.5\r\
\r\
	-- This loop first calculates points in a circle of radius 2.5 around the torso of the character, in the\r\
	-- plane orthogonal to the camera's lookVector. Each point is then raycast to, to determine if it is within\r\
	-- the free space surrounding the player (not inside anything). Two iterations are done to adjust points that\r\
	-- are inside parts, to try to move them to valid locations that are still on their camera ray, so that the\r\
	-- circle remains circular from the camera's perspective, but does not cast rays into walls or parts that are\r\
	-- behind, below or beside the character and not really obstructing view of the character. This minimizes\r\
	-- the undesirable situation where the character walks up to an exterior wall and it is made invisible even\r\
	-- though it is behind the character.\r\
	for i = 1, SMART_CIRCLE_CASTS do\r\
		local angle = SMART_CIRCLE_INCREMENT * i - 0.5 * math.pi\r\
		local offset = radius * Vector3.new(math.cos(angle), math.sin(angle), 0)\r\
		local circlePoint = torsoPoint + cameraOrientation * offset\r\
\r\
		-- Vector from camera to point on the circle being tested\r\
		local vp = circlePoint - self.camera.CFrame.p\r\
\r\
		local ray = Ray.new(torsoPoint, circlePoint - torsoPoint)\r\
		local hit, hp, hitNormal = game.Workspace:FindPartOnRayWithIgnoreList(ray, {self.char}, false, false )\r\
		local castPoint = circlePoint\r\
\r\
		if hit then\r\
			local hprime = hp + 0.1 * hitNormal.unit -- Slightly offset hit point from the hit surface\r\
			local v0 = hprime - torsoPoint -- Vector from torso to offset hit point\r\
\r\
			local perp = (v0:Cross(vp)).unit\r\
\r\
			-- Vector from the offset hit point, along the hit surface\r\
			local v1 = (perp:Cross(hitNormal)).unit\r\
\r\
			-- Vector from camera to offset hit\r\
			local vprime = (hprime - self.camera.CFrame.p).unit\r\
\r\
			-- This dot product checks to see if the vector along the hit surface would hit the correct\r\
			-- side of the invisicam cone, or if it would cross the camera look vector and hit the wrong side\r\
			if ( v0.unit:Dot(-v1) < v0.unit:Dot(vprime)) then\r\
				castPoint = RayIntersection(hprime, v1, circlePoint, vp)\r\
\r\
				if castPoint.Magnitude > 0 then\r\
					local ray = Ray.new(hprime, castPoint - hprime)\r\
					local hit, hitPoint, hitNormal = game.Workspace:FindPartOnRayWithIgnoreList(ray, {self.char}, false, false )\r\
\r\
					if hit then\r\
						local hprime2 = hitPoint + 0.1 * hitNormal.unit\r\
						castPoint = hprime2\r\
					end\r\
				else\r\
					castPoint = hprime\r\
				end\r\
			else\r\
				castPoint = hprime\r\
			end\r\
\r\
			local ray = Ray.new(torsoPoint, (castPoint - torsoPoint))\r\
			local hit, hitPoint, hitNormal = game.Workspace:FindPartOnRayWithIgnoreList(ray, {self.char}, false, false )\r\
\r\
			if hit then\r\
				local castPoint2 = hitPoint - 0.1 * (castPoint - torsoPoint).unit\r\
				castPoint = castPoint2\r\
			end\r\
		end\r\
\r\
		castPoints[#castPoints + 1] = castPoint\r\
	end\r\
end\r\
\r\
function Invisicam:CheckTorsoReference()\r\
	if self.char then\r\
		self.torsoPart = self.char:FindFirstChild(\"Torso\")\r\
		if not self.torsoPart then\r\
			self.torsoPart = self.char:FindFirstChild(\"UpperTorso\")\r\
			if not self.torsoPart then\r\
				self.torsoPart = self.char:FindFirstChild(\"HumanoidRootPart\")\r\
			end\r\
		end\r\
\r\
		self.headPart = self.char:FindFirstChild(\"Head\")\r\
	end\r\
end\r\
\r\
function Invisicam:CharacterAdded(char: Model, player: Player)\r\
	-- We only want the LocalPlayer's character\r\
	if player~=PlayersService.LocalPlayer then return end\r\
\r\
	if self.childAddedConn then\r\
		self.childAddedConn:Disconnect()\r\
		self.childAddedConn = nil\r\
	end\r\
	if self.childRemovedConn then\r\
		self.childRemovedConn:Disconnect()\r\
		self.childRemovedConn = nil\r\
	end\r\
\r\
	self.char = char\r\
\r\
	self.trackedLimbs = {}\r\
	local function childAdded(child)\r\
		if child:IsA(\"BasePart\") then\r\
			if LIMB_TRACKING_SET[child.Name] then\r\
				self.trackedLimbs[child] = true\r\
			end\r\
\r\
			if child.Name == \"Torso\" or child.Name == \"UpperTorso\" then\r\
				self.torsoPart = child\r\
			end\r\
\r\
			if child.Name == \"Head\" then\r\
				self.headPart = child\r\
			end\r\
		end\r\
	end\r\
\r\
	local function childRemoved(child)\r\
		self.trackedLimbs[child] = nil\r\
\r\
		-- If removed/replaced part is 'Torso' or 'UpperTorso' double check that we still have a TorsoPart to use\r\
		self:CheckTorsoReference()\r\
	end\r\
\r\
	self.childAddedConn = char.ChildAdded:Connect(childAdded)\r\
	self.childRemovedConn = char.ChildRemoved:Connect(childRemoved)\r\
	for _, child in pairs(self.char:GetChildren()) do\r\
		childAdded(child)\r\
	end\r\
end\r\
\r\
function Invisicam:SetMode(newMode: number)\r\
	AssertTypes(newMode, 'number')\r\
	for _, modeNum in pairs(MODE) do\r\
		if modeNum == newMode then\r\
			self.mode = newMode\r\
			self.behaviorFunction = self.behaviors[self.mode]\r\
			return\r\
		end\r\
	end\r\
	error(\"Invalid mode number\")\r\
end\r\
\r\
function Invisicam:GetObscuredParts()\r\
	return self.savedHits\r\
end\r\
\r\
-- Want to turn off Invisicam? Be sure to call this after.\r\
function Invisicam:Cleanup()\r\
	for hit, originalFade in pairs(self.savedHits) do\r\
		hit.LocalTransparencyModifier = originalFade\r\
	end\r\
end\r\
\r\
function Invisicam:Update(dt: number, desiredCameraCFrame: CFrame, desiredCameraFocus: CFrame): (CFrame, CFrame)\r\
	-- Bail if there is no Character\r\
	if not self.enabled or not self.char then\r\
		return desiredCameraCFrame, desiredCameraFocus\r\
	end\r\
\r\
	self.camera = game.Workspace.CurrentCamera\r\
\r\
	-- TODO: Move this to a GetHumanoidRootPart helper, probably combine with CheckTorsoReference\r\
	-- Make sure we still have a HumanoidRootPart\r\
	if not self.humanoidRootPart then\r\
		local humanoid = self.char:FindFirstChildOfClass(\"Humanoid\")\r\
		if humanoid and humanoid.RootPart then\r\
			self.humanoidRootPart = humanoid.RootPart\r\
		else\r\
			-- Not set up with Humanoid? Try and see if there's one in the Character at all:\r\
			self.humanoidRootPart = self.char:FindFirstChild(\"HumanoidRootPart\")\r\
			if not self.humanoidRootPart then\r\
				-- Bail out, since we're relying on HumanoidRootPart existing\r\
				return desiredCameraCFrame, desiredCameraFocus\r\
			end\r\
		end\r\
\r\
		-- TODO: Replace this with something more sensible\r\
		local ancestryChangedConn\r\
		ancestryChangedConn = self.humanoidRootPart.AncestryChanged:Connect(function(child, parent)\r\
			if child == self.humanoidRootPart and not parent then\r\
				self.humanoidRootPart = nil\r\
				if ancestryChangedConn and ancestryChangedConn.Connected then\r\
					ancestryChangedConn:Disconnect()\r\
					ancestryChangedConn = nil\r\
				end\r\
			end\r\
		end)\r\
	end\r\
\r\
	if not self.torsoPart then\r\
		self:CheckTorsoReference()\r\
		if not self.torsoPart then\r\
			-- Bail out, since we're relying on Torso existing, should never happen since we fall back to using HumanoidRootPart as torso\r\
			return desiredCameraCFrame, desiredCameraFocus\r\
		end\r\
	end\r\
\r\
	-- Make a list of world points to raycast to\r\
	local castPoints = {}\r\
	self.behaviorFunction(self, castPoints)\r\
\r\
	-- Cast to get a list of objects between the camera and the cast points\r\
	local currentHits = {}\r\
	local ignoreList = {self.char}\r\
	local function add(hit)\r\
		currentHits[hit] = true\r\
		if not self.savedHits[hit] then\r\
			self.savedHits[hit] = hit.LocalTransparencyModifier\r\
		end\r\
	end\r\
\r\
	local hitParts\r\
	local hitPartCount = 0\r\
\r\
	-- Hash table to treat head-ray-hit parts differently than the rest of the hit parts hit by other rays\r\
	-- head/torso ray hit parts will be more transparent than peripheral parts when USE_STACKING_TRANSPARENCY is enabled\r\
	local headTorsoRayHitParts = {}\r\
\r\
	local perPartTransparencyHeadTorsoHits = TARGET_TRANSPARENCY\r\
	local perPartTransparencyOtherHits = TARGET_TRANSPARENCY\r\
\r\
	if USE_STACKING_TRANSPARENCY then\r\
\r\
		-- This first call uses head and torso rays to find out how many parts are stacked up\r\
		-- for the purpose of calculating required per-part transparency\r\
		local headPoint = self.headPart and self.headPart.CFrame.p or castPoints[1]\r\
		local torsoPoint = self.torsoPart and self.torsoPart.CFrame.p or castPoints[2]\r\
		hitParts = self.camera:GetPartsObscuringTarget({headPoint, torsoPoint}, ignoreList)\r\
\r\
		-- Count how many things the sample rays passed through, including decals. This should only\r\
		-- count decals facing the camera, but GetPartsObscuringTarget does not return surface normals,\r\
		-- so my compromise for now is to just let any decal increase the part count by 1. Only one\r\
		-- decal per part will be considered.\r\
		for i = 1, #hitParts do\r\
			local hitPart = hitParts[i]\r\
			hitPartCount = hitPartCount + 1 -- count the part itself\r\
			headTorsoRayHitParts[hitPart] = true\r\
			for _, child in pairs(hitPart:GetChildren()) do\r\
				if child:IsA('Decal') or child:IsA('Texture') then\r\
					hitPartCount = hitPartCount + 1 -- count first decal hit, then break\r\
					break\r\
				end\r\
			end\r\
		end\r\
\r\
		if (hitPartCount > 0) then\r\
			perPartTransparencyHeadTorsoHits = math.pow( ((0.5 * TARGET_TRANSPARENCY) + (0.5 * TARGET_TRANSPARENCY / hitPartCount)), 1 / hitPartCount )\r\
			perPartTransparencyOtherHits = math.pow( ((0.5 * TARGET_TRANSPARENCY_PERIPHERAL) + (0.5 * TARGET_TRANSPARENCY_PERIPHERAL / hitPartCount)), 1 / hitPartCount )\r\
		end\r\
	end\r\
\r\
	-- Now get all the parts hit by all the rays\r\
	hitParts = self.camera:GetPartsObscuringTarget(castPoints, ignoreList)\r\
\r\
	local partTargetTransparency = {}\r\
\r\
	-- Include decals and textures\r\
	for i = 1, #hitParts do\r\
		local hitPart = hitParts[i]\r\
\r\
		partTargetTransparency[hitPart] =headTorsoRayHitParts[hitPart] and perPartTransparencyHeadTorsoHits or perPartTransparencyOtherHits\r\
\r\
		-- If the part is not already as transparent or more transparent than what invisicam requires, add it to the list of\r\
		-- parts to be modified by invisicam\r\
		if hitPart.Transparency < partTargetTransparency[hitPart] then\r\
			add(hitPart)\r\
		end\r\
\r\
		-- Check all decals and textures on the part\r\
		for _, child in pairs(hitPart:GetChildren()) do\r\
			if child:IsA('Decal') or child:IsA('Texture') then\r\
				if (child.Transparency < partTargetTransparency[hitPart]) then\r\
					partTargetTransparency[child] = partTargetTransparency[hitPart]\r\
					add(child)\r\
				end\r\
			end\r\
		end\r\
	end\r\
\r\
	-- Invisibilize objects that are in the way, restore those that aren't anymore\r\
	for hitPart, originalLTM in pairs(self.savedHits) do\r\
		if currentHits[hitPart] then\r\
			-- LocalTransparencyModifier gets whatever value is required to print the part's total transparency to equal perPartTransparency\r\
			hitPart.LocalTransparencyModifier = (hitPart.Transparency < 1) and ((partTargetTransparency[hitPart] - hitPart.Transparency) / (1.0 - hitPart.Transparency)) or 0\r\
		else -- Restore original pre-invisicam value of LTM\r\
			hitPart.LocalTransparencyModifier = originalLTM\r\
			self.savedHits[hitPart] = nil\r\
		end\r\
	end\r\
\r\
	-- Invisicam does not change the camera values\r\
	return desiredCameraCFrame, desiredCameraFocus\r\
end\r\
\r\
return Invisicam\r\
" end)
I[259] = Instance.new("ModuleScript")
I[259].Name = "Poppercam"
set(I[259], "Source", "")
pcall(function() I[259].Source ..= "--!nonstrict\r\
--[[\r\
	Poppercam - Occlusion module that brings the camera closer to the subject when objects are blocking the view.\r\
--]]\r\
\r\
local ZoomController =  require(script.Parent:WaitForChild(\"ZoomController\"))\r\
\r\
local TransformExtrapolator = {} do\r\
	TransformExtrapolator.__index = TransformExtrapolator\r\
\r\
	local CF_IDENTITY = CFrame.new()\r\
\r\
	local function cframeToAxis(cframe: CFrame): Vector3\r\
		local axis: Vector3, angle: number = cframe:ToAxisAngle()\r\
		return axis*angle\r\
	end\r\
\r\
	local function axisToCFrame(axis: Vector3): CFrame\r\
		local angle: number = axis.Magnitude\r\
		if angle > 1e-5 then\r\
			return CFrame.fromAxisAngle(axis, angle)\r\
		end\r\
		return CF_IDENTITY\r\
	end\r\
\r\
	local function extractRotation(cf: CFrame): CFrame\r\
		local _, _, _, xx, yx, zx, xy, yy, zy, xz, yz, zz = cf:GetComponents()\r\
		return CFrame.new(0, 0, 0, xx, yx, zx, xy, yy, zy, xz, yz, zz)\r\
	end\r\
\r\
	function TransformExtrapolator.new()\r\
		return setmetatable({\r\
			lastCFrame = nil,\r\
		}, TransformExtrapolator)\r\
	end\r\
\r\
	function TransformExtrapolator:Step(dt: number, currentCFrame: CFrame)\r\
		local lastCFrame = self.lastCFrame or currentCFrame\r\
		self.lastCFrame = currentCFrame\r\
\r\
		local currentPos = currentCFrame.Position\r\
		local currentRot = extractRotation(currentCFrame)\r\
\r\
		local lastPos = lastCFrame.p\r\
		local lastRot = extractRotation(lastCFrame)\r\
\r\
		-- Estimate velocities from the delta between now and the last frame\r\
		-- This estimation can be a little noisy.\r\
		local dp = (currentPos - lastPos)/dt\r\
		local dr = cframeToAxis(currentRot*lastRot:inverse())/dt\r\
\r\
		local function extrapolate(t)\r\
			local p = dp*t + currentPos\r\
			local r = axisToCFrame(dr*t)*currentRot\r\
			return r + p\r\
		end\r\
\r\
		return {\r\
			extrapolate = extrapolate,\r\
			posVelocity = dp,\r\
			rotVelocity = dr,\r\
		}\r\
	end\r\
\r\
	function TransformExtrapolator:Reset()\r\
		self.lastCFrame = nil\r\
	end\r\
end\r\
\r\
--[[ The Module ]]--\r\
local BaseOcclusion = require(script.Parent:WaitForChild(\"BaseOcclusion\"))\r\
local Poppercam = setmetatable({}, BaseOcclusion)\r\
Poppercam.__index = Poppercam\r\
\r\
function Poppercam.new()\r\
	local self = setmetatable(BaseOcclusion.new(), Poppercam)\r\
	self.focusExtrapolator = TransformExtrapolator.new()\r\
	return self\r\
end\r\
\r\
function Poppercam:GetOcclusionMode()\r\
	return Enum.DevCameraOcclusionMode.Zoom\r\
end\r\
\r\
function Poppercam:Enable(enable)\r\
	self.focusExtrapolator:Reset()\r\
end\r\
\r\
function Poppercam:Update(renderDt, desiredCameraCFrame, desiredCameraFocus, cameraController)\r\
	local rotatedFocus = CFrame.new(desiredCameraFocus.p, desiredCameraCFrame.p)*CFrame.new(\r\
		0, 0, 0,\r\
		-1, 0, 0,\r\
		0, 1, 0,\r\
		0, 0, -1\r\
	)\r\
	local extrapolation = self.focusExtrapolator:Step(renderDt, rotatedFocus)\r\
	local zoom = ZoomController.Update(renderDt, rotatedFocus, extrapolation)\r\
	return rotatedFocus*CFrame.new(0, 0, zoom), desiredCameraFocus\r\
end\r\
\r\
-- Called when character is added\r\
function Poppercam:CharacterAdded(character, player)\r\
end\r\
\r\
-- Called when character is about to be removed\r\
function Poppercam:CharacterRemoving(character, player)\r\
end\r\
\r\
function Poppercam:OnCameraSubjectChanged(newSubject)\r\
end\r\
\r\
return Poppercam\r\
" end)
I[260] = Instance.new("ModuleScript")
I[260].Name = "MouseLockController"
set(I[260], "Source", "")
pcall(function() I[260].Source ..= "--!nonstrict\r\
--[[\r\
	MouseLockController - Replacement for ShiftLockController, manages use of mouse-locked mode\r\
	2018 Camera Update - AllYourBlox\r\
--]]\r\
\r\
--[[ Constants ]]--\r\
local DEFAULT_MOUSE_LOCK_CURSOR = \"rbxasset://textures/MouseLockedCursor.png\"\r\
\r\
local CONTEXT_ACTION_NAME = \"MouseLockSwitchAction\"\r\
local MOUSELOCK_ACTION_PRIORITY = Enum.ContextActionPriority.Medium.Value\r\
\r\
--[[ Services ]]--\r\
local PlayersService = game:GetService(\"Players\")\r\
local ContextActionService = game:GetService(\"ContextActionService\")\r\
local Settings = UserSettings()	-- ignore warning\r\
local GameSettings = Settings.GameSettings\r\
\r\
--[[ Imports ]]\r\
local CameraUtils = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
\r\
--[[ The Module ]]--\r\
local MouseLockController = {}\r\
MouseLockController.__index = MouseLockController\r\
\r\
function MouseLockController.new()\r\
	local self = setmetatable({}, MouseLockController)\r\
\r\
	self.isMouseLocked = false\r\
	self.savedMouseCursor = nil\r\
	self.boundKeys = {Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift} -- defaults\r\
\r\
	self.mouseLockToggledEvent = Instance.new(\"BindableEvent\")\r\
\r\
	local boundKeysObj = script:FindFirstChild(\"BoundKeys\")\r\
	if (not boundKeysObj) or (not boundKeysObj:IsA(\"StringValue\")) then\r\
		-- If object with correct name was found, but it's not a StringValue, destroy and replace\r\
		if boundKeysObj then\r\
			boundKeysObj:Destroy()\r\
		end\r\
\r\
		boundKeysObj = Instance.new(\"StringValue\")\r\
		-- Luau FIXME: should be able to infer from assignment above that boundKeysObj is not nil\r\
		assert(boundKeysObj, \"\")\r\
		boundKeysObj.Name = \"BoundKeys\"\r\
		boundKeysObj.Value = \"LeftShift,RightShift\"\r\
		boundKeysObj.Parent = script\r\
	end\r\
\r\
	if boundKeysObj then\r\
		boundKeysObj.Changed:Connect(function(value)\r\
			self:OnBoundKeysObjectChanged(value)\r\
		end)\r\
		self:OnBoundKeysObjectChanged(boundKeysObj.Value) -- Initial setup call\r\
	end\r\
\r\
	-- Watch for changes to user's ControlMode and ComputerMovementMode settings and update the feature availability accordingly\r\
	GameSettings.Changed:Connect(function(property)\r\
		if property == \"ControlMode\" or property == \"ComputerMovementMode\" then\r\
			self:UpdateMouseLockAvailability()\r\
		end\r\
	end)\r\
\r\
	-- Watch for changes to DevEnableMouseLock and update the feature availability accordingly\r\
	PlayersService.LocalPlayer:GetPropertyChangedSignal(\"DevEnableMouseLock\"):Connect(function()\r\
		self:UpdateMouseLockAvailability()\r\
	end)\r\
\r\
	-- Watch for changes to DevEnableMouseLock and update the feature availability accordingly\r\
	PlayersService.LocalPlayer:GetPropertyChangedSignal(\"DevComputerMovementMode\"):Connect(function()\r\
		self:UpdateMouseLockAvailability()\r\
	end)\r\
\r\
	self:UpdateMouseLockAvailability()\r\
\r\
	return self\r\
end\r\
\r\
function MouseLockController:GetIsMouseLocked()\r\
	return self.isMouseLocked\r\
end\r\
\r\
function MouseLockController:GetBindableToggleEvent()\r\
	return self.mouseLockToggledEvent.Event\r\
end\r\
\r\
function MouseLockController:GetMouseLockOffset()\r\
	local offsetValueObj: Vector3Value = script:FindFirstChild(\"CameraOffset\") :: Vector3Value\r\
	if offsetValueObj and offsetValueObj:IsA(\"Vector3Value\") then\r\
		return offsetValueObj.Value\r\
	else\r\
		-- If CameraOffset object was found but not correct type, destroy\r\
		if offsetValueObj then\r\
			offsetValueObj:Destroy()\r\
		end\r\
		offsetValueObj = Instance.new(\"Vector3Value\")\r\
		assert(offsetValueObj, \"\")\r\
		offsetValueObj.Name = \"CameraOffset\"\r\
		offsetValueObj.Value = Vector3.new(1.75,0,0) -- Legacy Default Value\r\
		offsetValueObj.Parent = script\r\
	end\r\
\r\
	if offsetValueObj and offsetValueObj.Value then\r\
		return offsetValueObj.Value\r\
	end\r\
\r\
	return Vector3.new(1.75,0,0)\r\
end\r\
\r\
function MouseLockController:UpdateMouseLockAvailability()\r\
	local devAllowsMouseLock = PlayersService.LocalPlayer.DevEnableMouseLock\r\
	local devMovementModeIsScriptable = PlayersService.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable\r\
	local userHasMouseLockModeEnabled = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch\r\
	local userHasClickToMoveEnabled =  GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove\r\
	local MouseLockAvailable = devAllowsMouseLock and userHasMouseLockModeEnabled and not userHasClickToMoveEnabled and not devMovementModeIsScriptable\r\
\r\
	if MouseLockAvailable~=self.enabled then\r\
		self:EnableMouseLock(MouseLockAvailable)\r\
	end\r\
end\r\
\r\
function MouseLockController:OnBoundKeysObjectChanged(newValue: string)\r\
	self.boundKeys = {} -- Overriding defaults, note: possibly with nothing at all if boundKeysObj.Value is \"\" or contains invalid values\r\
	for token in string.gmatch(newValue,\"[^%s,]+\") do\r\
		for _, keyEnum in pairs(Enum.KeyCode:GetEnumItems()) do\r\
			if token == keyEnum.Name then\r\
				self.boundKeys[#self.boundKeys+1] = keyEnum :: Enum.KeyCode\r\
				break\r\
			end\r\
		end\r\
	end\r\
	self:UnbindContextActions()\r\
	self:BindContextActions()\r\
end\r\
\r\
--[[ Local Functions ]]--\r\
function MouseLockController:OnMouseLockToggled()\r\
	self.isMouseLocked = not self.isMouseLocked\r\
\r\
	if self.isMouseLocked then\r\
		local cursorImageValueObj: StringValue? = script:FindFirstChild(\"CursorImage\") :: StringValue?\r\
		if cursorImageValueObj and cursorImageValueObj:IsA(\"StringValue\") and cursorImageValueObj.Value then\r\
			CameraUtils.setMouseIconOverride(cursorImageValueObj.Value)\r\
		else\r\
			if cursorImageValueObj then\r\
				cursorImageValueObj:Destroy()\r\
			end\r\
			cursorImageValueObj = Instance.new(\"StringValue\")\r\
			assert(cursorImageValueObj, \"\")\r\
			cursorImageValueObj.Name = \"CursorImage\"\r\
			cursorImageValueObj.Value = DEFAULT_MOUSE_LOCK_CURSOR\r\
			cursorImageValueObj.Parent = script\r\
			CameraUtils.setMouseIconOverride(DEFAULT_MOUSE_LOCK_CURSOR)\r\
		end\r\
	else\r\
		CameraUtils.restoreMouseIcon()\r\
	end\r\
\r\
	self.mouseLockToggledEvent:Fire()\r\
end\r\
\r\
function MouseLockController:DoMouseLockSwitch(name, state, input)\r\
	if state == Enum.UserInputState.Begin then\r\
		self:OnMouseLockToggled()\r\
		return Enum.ContextActionResult.Sink\r\
	end\r\
	return Enum.ContextActionResult.Pass\r\
end\r\
\r\
function MouseLockController:BindContextActions()\r\
	ContextActionService:BindActionAtPriority(CONTEXT_ACTION_NAME, function(name, state, input)\r\
		return self:DoMouseLockSwitch(name, state, input)\r\
	end, false, MOUSELOCK_ACTION_PRIORITY, unpack(self.boundKeys))\r\
end\r\
\r\
function MouseLockController:UnbindContextActions()\r\
	ContextActionService:UnbindAction(CONTEXT_ACTION_NAME)\r\
end\r\
\r\
function MouseLockController:IsMouseLocked(): boolean\r\
	return self.enabled and self.isMouseLocked\r\
end\r\
\r\
function MouseLockController:EnableMouseLock(enable: boolean)\r\
	if enable ~= self.enabled then\r\
\r\
		self.enabled = enable\r\
\r\
		if self.enabled then\r\
			-- Enabling the mode\r\
			self:BindContextActions()\r\
		else\r\
			-- Disabling\r\
			-- Restore mouse cursor\r\
			CameraUtils.restoreMouseIcon()\r\
\r\
			self:UnbindContextActions()\r\
\r\
			-- If the mode is disabled while being used, fire the event to toggle it off\r\
			if self.isMouseLocked then\r\
				self.mouseLockToggledEvent:Fire()\r\
			end\r\
\r\
			self.isMouseLocked = false\r\
		end\r\
\r\
	end\r\
end\r\
\r\
return MouseLockController\r\
" end)
I[261] = Instance.new("StringValue")
I[261].Name = "BoundKeys"
set(I[261], "Value", "LeftShift,RightShift")
I[262] = Instance.new("ModuleScript")
I[262].Name = "CameraUtils"
set(I[262], "Source", "")
pcall(function() I[262].Source ..= "--[[\r\
	CameraUtils - Math utility functions shared by multiple camera scripts\r\
	2018 Camera Update - AllYourBlox\r\
--]]\r\
\r\
local Players = game:GetService(\"Players\")\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\r\
\r\
local CameraUtils = {}\r\
\r\
local function round(num: number)\r\
	return math.floor(num + 0.5)\r\
end\r\
\r\
-- Critically damped spring class for fluid motion effects\r\
local Spring = {} do\r\
	Spring.__index = Spring\r\
\r\
	-- Initialize to a given undamped frequency and default position\r\
	function Spring.new(freq, pos)\r\
		return setmetatable({\r\
			freq = freq,\r\
			goal = pos,\r\
			pos = pos,\r\
			vel = 0,\r\
		}, Spring)\r\
	end\r\
\r\
	-- Advance the spring simulation by `dt` seconds\r\
	function Spring:step(dt: number)\r\
		local f: number = self.freq::number * 2.0 * math.pi\r\
		local g: Vector3 = self.goal\r\
		local p0: Vector3 = self.pos\r\
		local v0: Vector3 = self.vel\r\
\r\
		local offset = p0 - g\r\
		local decay = math.exp(-f*dt)\r\
\r\
		local p1 = (offset*(1 + f*dt) + v0*dt)*decay + g\r\
		local v1 = (v0*(1 - f*dt) - offset*(f*f*dt))*decay\r\
\r\
		self.pos = p1\r\
		self.vel = v1\r\
\r\
		return p1\r\
	end\r\
end\r\
\r\
CameraUtils.Spring = Spring\r\
\r\
-- map a value from one range to another\r\
function CameraUtils.map(x: number, inMin: number, inMax: number, outMin: number, outMax: number): number\r\
	return (x - inMin)*(outMax - outMin)/(inMax - inMin) + outMin\r\
end\r\
\r\
-- maps a value from one range to another, clamping to the output range. order does not matter\r\
function CameraUtils.mapClamp(x: number, inMin: number, inMax: number, outMin: number, outMax: number): number\r\
	return math.clamp(\r\
		(x - inMin)*(outMax - outMin)/(inMax - inMin) + outMin,\r\
		math.min(outMin, outMax),\r\
		math.max(outMin, outMax)\r\
	)\r\
end\r\
\r\
-- Ritter's loose bounding sphere algorithm\r\
function CameraUtils.getLooseBoundingSphere(parts: {BasePart})\r\
	local points = table.create(#parts)\r\
	for idx, part in pairs(parts) do\r\
		points[idx] = part.Position\r\
	end\r\
\r\
	-- pick an arbitrary starting point\r\
	local x = points[1]\r\
\r\
	-- get y, the point furthest from x\r\
	local y = x\r\
	local yDist = 0\r\
\r\
	for _, p in ipairs(points) do\r\
		local pDist = (p - x).Magnitude\r\
\r\
		if pDist > yDist then\r\
			y = p\r\
			yDist = pDist\r\
		end\r\
	end\r\
\r\
	-- get z, the point furthest from y\r\
	local z = y\r\
	local zDist = 0\r\
\r\
	for _, p in ipairs(points) do\r\
		local pDist = (p - y).Magnitude\r\
\r\
		if pDist > zDist then\r\
			z = p\r\
			zDist = pDist\r\
		end\r\
	end\r\
\r\
	-- use (y, z) as the initial bounding sphere\r\
	local sc = (y + z)*0.5\r\
	local sr = (y - z).Magnitude*0.5\r\
\r\
	-- expand sphere to fit any outlying points\r\
	for _, p in ipairs(points) do\r\
		local pDist = (p - sc).Magnitude\r\
\r\
		if pDist > sr then\r\
			-- shift to midpoint\r\
			sc = sc + (pDist - sr)*0.5*(p - sc).Unit\r\
\r\
			-- expand\r\
			sr = (pDist + sr)*0.5\r\
		end\r\
	end\r\
\r\
	return sc, sr\r\
end\r\
\r\
-- canonicalize an angle to +-180 degrees\r\
function CameraUtils.sanitizeAngle(a: number): number\r\
	return (a + math.pi)%(2*math.pi) - math.pi\r\
end\r\
\r\
-- From TransparencyController\r\
function CameraUtils.Round(num: number, places: number): number\r\
	local decimalPivot = 10^places\r\
	return math.floor(num * decimalPivot + 0.5) / decimalPivot\r\
end\r\
\r\
function CameraUtils.IsFinite(val: number): boolean\r\
	return val == val and val ~= math.huge and val ~= -math.huge\r\
end\r\
\r\
function CameraUtils.IsFiniteVector3(vec3: Vector3): boolean\r\
	return CameraUtils.IsFinite(vec3.X) and CameraUtils.IsFinite(vec3.Y) and CameraUtils.IsFinite(vec3.Z)\r\
end\r\
\r\
-- Legacy implementation renamed\r\
function CameraUtils.GetAngleBetweenXZVectors(v1: Vector3, v2: Vector3): number\r\
	return math.atan2(v2.X*v1.Z-v2.Z*v1.X, v2.X*v1.X+v2.Z*v1.Z)\r\
end\r\
\r\
function CameraUtils.RotateVectorByAngleAndRound(camLook: Vector3, rotateAngle: number, roundAmount: number): number\r\
	if camLook.Magnitude > 0 then\r\
		camLook = camLook.Unit\r\
		local currAngle = math.atan2(camLook.Z, camLook.X)\r\
		local newAngle = round((math.atan2(camLook.Z, camLook.X) + rotateAngle) / roundAmount) * roundAmount\r\
		return newAngle - currAngle\r\
	end\r\
	return 0\r\
end\r\
\r\
-- K is a tunable parameter that changes the shape of the S-curve\r\
-- the larger K is the more straight/linear the curve gets\r\
local k = 0.35\r\
local lowerK = 0.8\r\
local function SCurveTranform(t: number)\r\
	t = math.clamp(t, -1, 1)\r\
	if t >= 0 then\r\
		return (k*t) / (k - t + 1)\r\
	end\r\
	return -((lowerK*-t) / (lowerK + t + 1))\r\
end\r\
\r\
local DEADZONE = 0.1\r\
local function toSCurveSpace(t: number)\r\
	return (1 + DEADZONE) * (2*math.abs(t) - 1) - DEADZONE\r\
end\r\
\r\
local function fromSCurveSpace(t: number)\r\
	return t/2 + 0.5\r\
end\r\
\r\
function CameraUtils.GamepadLinearToCurve(thumbstickPosition: Vector2)\r\
	local function onAxis(axisValue)\r\
		local sign = 1\r\
		if axisValue < 0 then\r\
			sign = -1\r\
		end\r\
		local point = fromSCurveSpace(SCurveTranform(toSCurveSpace(math.abs(axisValue))))\r\
		point = point * sign\r\
		return math.clamp(point, -1, 1)\r\
	end\r\
	return Vector2.new(onAxis(thumbstickPosition.X), onAxis(thumbstickPosition.Y))\r\
end\r\
\r\
-- This function converts 4 different, redundant enumeration types to one standard so the values can be compared\r\
function CameraUtils.ConvertCameraModeEnumToStandard(enumValue:\r\
		Enum.TouchCameraMovementMode |\r\
		Enum.ComputerCameraMovementMode |\r\
		Enum.DevTouchCameraMovementMode |\r\
		Enum.DevComputerCameraMovementMode): Enum.ComputerCameraMovementMode | Enum.DevComputerCameraMovementMode\r\
	if enumValue == Enum.TouchCameraMovementMode.Default then\r\
		return Enum.ComputerCameraMovementMode.Follow\r\
	end\r\
\r\
	if enumValue == Enum.ComputerCameraMovementMode.Default then\r\
		return Enum.ComputerCameraMovementMode.Classic\r\
	end\r\
\r\
	if enumValue == Enum.TouchCameraMovementMode.Classic or\r\
		enumValue == Enum.DevTouchCameraMovementMode.Classic or\r\
		enumValue == Enum.DevComputerCameraMovementMode.Classic or\r\
		enumValue == Enum.ComputerCameraMovementMode.Classic then\r\
		return Enum.ComputerCameraMovementMode.Classic\r\
	end\r\
\r\
	if enumValue == Enum.TouchCameraMovementMode.Follow or\r\
		enumValue == Enum.DevTouchCameraMovementMode.Follow or\r\
		enumValue == Enum.DevComputerCameraMovementMode.Follow or\r\
		enumValue == Enum.ComputerCameraMovementMode.Follow then\r\
		return Enum.ComputerCameraMovementMode.Follow\r\
	end\r\
\r\
	if enumValue == Enum.TouchCameraMovementMode.Orbital or\r\
		enumValue == Enum.DevTouchCameraMovementMode.Orbital or\r\
		enumValue == Enum.DevComputerCameraMovementMode.Orbital or\r\
		enumValue == Enum.ComputerCameraMovementMode.Orbital then\r\
		return Enum.ComputerCameraMovementMode.Orbital\r\
	end\r\
\r\
	if enumValue == Enum.ComputerCameraMovementMode.CameraToggle or\r\
		enumValue == Enum.DevComputerCameraMovementMode.CameraToggle then\r\
		return Enum.ComputerCameraMovementMode.CameraToggle\r\
	end\r\
\r\
	-- Note: Only the Dev versions of the Enums have UserChoice as an option\r\
	if enumValue == Enum.DevTouchCameraMovementMode.UserChoice or\r\
		enumValue == Enum.DevComputerCameraMovementMode.UserChoice then\r\
		return Enum.DevComputerCameraMovementMode.UserChoice\r\
	end\r\
\r\
	-- For any unmapped options return Classic camera\r\
	return Enum.ComputerCameraMovementMode.Classic\r\
end\r\
\r\
local function getMouse()\r\
	local localPlayer = Players.LocalPlayer\r\
	if not localPlayer then\r\
		Players:GetPropertyChangedSignal(\"LocalPlayer\"):Wait()\r\
		localPlayer = Players.LocalPlayer\r\
	end\r\
	assert(localPlayer)\r\
	return localPlayer:GetMouse()\r\
end\r\
\r\
local savedMouseIcon: string = \"\"\r\
local lastMouseIconOverride: string? = nil\r\
function CameraUtils.setMouseIconOverride(icon: string)\r\
	local mouse = getMouse()\r\
	-- Only save the icon if it was written by another script.\r\
	if mouse.Icon ~= lastMouseIconOverride then\r\
		savedMouseIcon = mouse.Icon\r\
	end\r\
\r\
	mouse.Icon = icon\r\
	lastMouseIconOverride = icon\r\
end\r\
\r\
function CameraUtils.restoreMouseIcon()\r\
	local mouse = getMouse()\r\
	-- Only restore if it wasn't overwritten by another script.\r\
	if mouse.Icon == lastMouseIconOverride then\r\
		mouse.Icon = savedMouseIcon\r\
	end\r\
	lastMouseIconOverride = nil\r\
end\r\
\r\
local savedMouseBehavior: Enum.MouseBehavior = Enum.MouseBehavior.Default\r\
local lastMouseBehaviorOverride: Enum.MouseBehavior? = nil\r\
function CameraUtils.setMouseBehaviorOverride(value: Enum.MouseBehavior)\r\
	if UserInputService.MouseBehavior ~= lastMouseBehaviorOverride then\r\
		savedMouseBehavior = UserInputService.MouseBehavior\r\
	end\r\
\r\
	UserInputService.MouseBehavior = value\r\
	lastMouseBehaviorOverride = value\r\
end\r\
\r\
function CameraUtils.restoreMouseBehavior()\r\
	if UserInputService.MouseBehavior == lastMouseBehaviorOverride then\r\
		UserInputService.MouseBehavior = savedMouseBehavior\r\
	end\r\
	lastMouseBehaviorOverride = nil\r\
end\r\
\r\
local savedRotationType: Enum.RotationType = Enum.RotationType.MovementRelative\r\
local lastRotationTypeOverride: Enum.RotationType? = nil\r\
function CameraUtils.setRotationTypeOverride(value: Enum.RotationType)\r\
	if UserGameSettings.RotationType ~= lastRotationTypeOverride then\r\
		savedRotationType = UserGameSettings.RotationType\r\
	end\r\
\r\
	UserGameSettings.RotationType = value\r\
	lastRotationTypeOverride = value\r\
end\r\
\r\
function CameraUtils.restoreRotationType()\r\
	if UserGameSettings.RotationType == lastRotationTypeOverride then\r\
		UserGameSettings.RotationType = savedRotationType\r\
	end\r\
	lastRotationTypeOverride = nil\r\
end\r\
\r\
return CameraUtils\r\
\r\
" end)
I[263] = Instance.new("ModuleScript")
I[263].Name = "BaseCamera"
set(I[263], "Source", "")
pcall(function() I[263].Source ..= "--!nonstrict\
--!nolint DeprecatedApi\
--[[\
	BaseCamera - Abstract base class for camera control modules\
	2018 Camera Update - AllYourBlox\
--]]\
\
--[[ Local Constants ]]--\
\
local FFlagUserFixGamepadMaxZoom\
do\
	local success, result = pcall(function()\
		return UserSettings():IsUserFeatureEnabled(\"UserFixGamepadMaxZoom\")\
	end)\
	FFlagUserFixGamepadMaxZoom = success and result\
end\
\
local UNIT_Z = Vector3.new(0,0,1)\
local X1_Y0_Z1 = Vector3.new(1,0,1)	--Note: not a unit vector, used for projecting onto XZ plane\
\
local DEFAULT_DISTANCE = 12.5	-- Studs\
local PORTRAIT_DEFAULT_DISTANCE = 25		-- Studs\
local FIRST_PERSON_DISTANCE_THRESHOLD = 1.0 -- Below this value, snap into first person\
\
-- Note: DotProduct check in CoordinateFrame::lookAt() prevents using values within about\
-- 8.11 degrees of the +/- Y axis, that's why these limits are currently 80 degrees\
local MIN_Y = math.rad(-80)\
local MAX_Y = math.rad(80)\
\
local VR_ANGLE = math.rad(15)\
local VR_LOW_INTENSITY_ROTATION = Vector2.new(math.rad(15), 0)\
local VR_HIGH_INTENSITY_ROTATION = Vector2.new(math.rad(45), 0)\
local VR_LOW_INTENSITY_REPEAT = 0.1\
local VR_HIGH_INTENSITY_REPEAT = 0.4\
\
local ZERO_VECTOR2 = Vector2.new(0,0)\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\
\
local SEAT_OFFSET = Vector3.new(0,5,0)\
local VR_SEAT_OFFSET = Vector3.new(0,4,0)\
local HEAD_OFFSET = Vector3.new(0,1.5,0)\
local R15_HEAD_OFFSET = Vector3.new(0, 1.5, 0)\
local R15_HEAD_OFFSET_NO_SCALING = Vector3.new(0, 2, 0)\
local HUMANOID_ROOT_PART_SIZE = Vector3.new(2, 2, 1)\
\
local ZOOM_SENSITIVITY_CURVATURE = 0.5\
local FIRST_PERSON_DISTANCE_MIN = 0.5\
\
local CameraUtils = require(script.Parent:WaitForChild(\"CameraUtils\"))\
local ZoomController = require(script.Parent:WaitForChild(\"ZoomController\"))\
local CameraToggleStateController = require(script.Parent:WaitForChild(\"CameraToggleStateController\"))\
local CameraInput = require(script.Parent:WaitForChild(\"CameraInput\"))\
local CameraUI = require(script.Parent:WaitForChild(\"CameraUI\"))\
\
--[[ Roblox Services ]]--\
local Players = game:GetService(\"Players\")\
local UserInputService = game:GetService(\"UserInputService\")\
local StarterGui = game:GetService(\"StarterGui\")\
local VRService = game:GetService(\"VRService\")\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\
\
local player = Players.LocalPlayer\
\
--[[ The Module ]]--\
local BaseCamera = {}\
BaseCamera.__index = BaseCamera\
\
function BaseCamera.new()\
	local self = setmetatable({}, BaseCamera)\
	\
	self.gamepadZoomLevels = {0, 10, 20} -- zoom levels that are cycled through on a gamepad R3 press\
	\
	-- So that derived classes have access to this\
	self.FIRST_PERSON_DISTANCE_THRESHOLD = FIRST_PERSON_DISTANCE_THRESHOLD\
\
	self.cameraType = nil\
	self.cameraMovementMode = nil\
\
	self.lastCameraTransform = nil\
	self.lastUserPanCamera = tick()\
\
	self.humanoidRootPart = nil\
	self.humanoidCache = {}\
\
	-- Subject and position on last update call\
	self.lastSubject = nil\
	self.lastSubjectPosition = Vector3.new(0, 5, 0)\
	self.lastSubjectCFrame = CFrame.new(self.lastSubjectPosition)\
\
	self.currentSubjectDistance = math.clamp(DEFAULT_DISTANCE, player.CameraMinZoomDistance, player.CameraMaxZoomDistance)\
\
	self.inFirstPerson = false\
	self.inMouseLockedMode = false\
	self.portraitMode = false\
	self.isSmallTouchScreen = false\
\
	-- Used by modules which want to reset the camera angle on respawn.\
	self.resetCameraAngle = true\
\
	self.enabled = false\
\
	-- Input Event Connections\
\
	self.PlayerGui = nil\
\
	self.cameraChangedConn = nil\
	self.viewportSizeChangedConn = nil\
\
	-- VR Support\
	self.shouldUseVRRotation = false\
	self.VRRotationIntensityAvailable = false\
	self.lastVRRotationIntensityCheckTime = 0\
	self.lastVRRotationTime = 0\
	self.vrRotateKeyCooldown = {}\
	self.cameraTranslationConstraints = Vector3.new(1, 1, 1)\
	self.humanoidJumpOrigin = nil\
	self.trackingHumanoid = nil\
	self.cameraFrozen = false\
	self.subjectStateChangedConn = nil\
\
	self.gamepadZoomPressConnection = nil\
\
	-- Mouse locked formerly known as shift lock mode\
	self.mouseLockOffset = ZERO_VECTOR3\
\
	-- Initialization things used to always execute at game load time, but now these camera modules are instantiated\
	-- when needed, so the code here may run well after the start of the game\
\
	if player.Character then\
		self:OnCharacterAdded(player.Character)\
	end\
\
	player.CharacterAdded:Connect(function(char)\
		self:OnCharacterAdded(char)\
	end)\
\
	if self.playerCameraModeChangeConn then self.playerCameraModeChangeConn:Disconnect() end\
	self.playerCameraModeChangeConn = player:GetPropertyChangedSignal(\"CameraMode\"):Connect(function()\
		self:OnPlayerCameraPropertyChange()\
	end)\
\
	if self.minDistanceChangeConn then self.minDistanceChangeConn:Disconnect() end\
	self.minDistanceChangeConn = player:GetPropertyChangedSignal(\"CameraMinZoomDistance\"):Connect(function()\
		self:OnPlayerCameraPropertyChange()\
	end)\
\
	if self.maxDistanceChangeConn then self.maxDistanceChangeConn:Disconnect() end\
	self.maxDistanceChangeConn = player:GetPropertyChangedSignal(\"CameraMaxZoomDistance\"):Connect(function()\
		self:OnPlayerCameraPropertyChange()\
	end)\
\
	if self.playerDevTouchMoveModeChangeConn then self.playerDevTouchMoveModeChangeConn:Disconnect() end\
	self.playerDevTouchMoveModeChangeConn = player:GetPropertyChangedSignal(\"DevTouchMovementMode\"):Connect(function()\
		self:OnDevTouchMovementModeChanged()\
	end)\
	self:OnDevTouchMovementModeChanged() -- Init\
\
	if self.gameSettingsTouchMoveMoveChangeConn then self.gameSettingsTouchMoveMoveChangeConn:Disconnect() end\
	self.gameSettingsTouchMoveMoveChangeConn = UserGameSettings:GetPropertyChangedSignal(\"TouchMovementMode\"):Connect(function()\
		self:OnGameSettingsTouchMovementModeChanged()\
	end)\
	self:OnGameSettingsTouchMovementModeChanged() -- Init\
\
	UserGameSettings:SetCameraYInvertVisible()\
	UserGameSettings:SetGamepadCameraSensitivityVisible()\
\
	self.hasGameLoaded = game:IsLoaded()\
	if not self.hasGameLoaded then\
		self.gameLoadedConn = game.Loaded:Connect(function()\
			self.hasGameLoaded = true\
			self.gameLoadedConn:Disconnect()\
			self.gameLoadedConn = nil\
		end)\
	end\
\
	self:OnPlayerCameraPropertyChange()\
\
	return self\
end\
\
function BaseCamera:GetModuleName()\
	return \"BaseCamera\"\
end\
\
function BaseCamera:OnCharacterAdded(char)\
	self.resetCameraAngle = self.resetCameraAngle or self:GetEnabled()\
	self.humanoidRootPart = nil\
	if UserInputService.TouchEnabled then\
		self.PlayerGui = player:WaitForChild(\"PlayerGui\")\
		for _, child in ipairs(char:GetChildren()) do\
			if child:IsA(\"Tool\") then\
				self.isAToolEquipped = true\
			end\
		end\
		char.ChildAdded:Connect(function(child)\
			if child:IsA(\"Tool\") then\
				self.isAToolEquipped = true\
			end\
		end)\
		char.ChildRemoved:Connect(function(child)\
			if child:IsA(\"Tool\") then\
				self.isAToolEquipped = false\
			end\
		end)\
	end\
end\
\
function BaseCamera:GetHumanoidRootPart(): BasePart\
	if not self.humanoidRootPart then\
		if player.Character then\
			local humanoid = player.Character:FindFirstChildOfClass(\"Humanoid\")\
			if humanoid then\
				self.humanoidRootPart = humanoid.RootPart\
			end\
		end\
	end\
	return self.humanoidRootPart\
end\
\
function BaseCamera:GetBodyPartToFollow(humanoid: Humanoid, isDead: boolean) -- BasePart\
	-- If the humanoid is dead, prefer the head part if one still exists as a sibling of the humanoid\
	if humanoid:GetState() == Enum.HumanoidStateType.Dead then\
		local character = humanoid.Parent\
		if character and character:IsA(\"Model\") then\
			return character:FindFirstChild(\"Head\") or humanoid.RootPart\
		end\
	end\
\
	return humanoid.RootPart\
end\
\
function BaseCamera:GetSubjectCFrame(): CFrame\
	local result = self.lastSubjectCFrame\
	local camera = workspace.CurrentCamera\
	local cameraSubject = camera and camera.CameraSubject\
\
	if not cameraSubject then\
		return result\
	end\
\
	if cameraSubject:IsA(\"Humanoid\") then\
		local humanoid = cameraSubject\
		local humanoidIsDead = humanoid:GetState() == Enum.HumanoidStateType.Dead\
\
		local bodyPartToFollow = humanoid.Parent:FindFirstChild(\"Head\") or humanoid.RootPart\
\
		-- If the humanoid is dead, prefer their head part as a follow target, if it exists\
		if humanoidIsDead then\
			if humanoid.Parent and humanoid.Parent:IsA(\"Model\") then\
				bodyPartToFollow = humanoid.Parent:FindFirstChild(\"Head\") or bodyPartToFollow\
			end\
		end\
\
		if bodyPartToFollow and bodyPartToFollow:IsA(\"BasePart\") then\
			local heightOffset\
			if humanoid.RigType == Enum.HumanoidRigType.R15 then\
				if humanoid.AutomaticScalingEnabled then\
					heightOffset = R15_HEAD_OFFSET\
\
					local rootPart = humanoid.RootPart\
					if bodyPartToFollow == rootPart then\
						local rootPartSizeOffset = (rootPart.Size.Y - HUMANOID_ROOT_PART_SIZE.Y)/2\
						heightOffset = heightOffset + Vector3.new(0, rootPartSizeOffset, 0)\
					end\
				else\
					heightOffset = R15_HEAD_OFFSET_NO_SCALING\
				end\
			else\
				heightOffset = HEAD_OFFSET\
			end\
\
			if humanoidIsDead then\
				heightOffset = ZERO_VECTOR3\
			end\
\
			result = bodyPartToFollow.CFrame*CFrame.new(heightOffset + humanoid.CameraOffset)\
		end\
\
	elseif cameraSubject:IsA(\"BasePart\") then\
		result = cameraSubject.CFrame\
\
	elseif cameraSubject:IsA(\"Model\") then\
		-- Model subjects are expected to have a PrimaryPart to determine orientation\
		if cameraSubject.PrimaryPart then\
			result = cameraSubject:GetPrimaryPartCFrame()\
		else\
			result = CFrame.new()\
		end\
	end\
\
	if result then\
		self.lastSubjectCFrame = result\
	end\
\
	return result\
end\
\
function BaseCamera:GetSubjectVelocity(): Vector3\
	local camera = workspace.CurrentCamera\
	local cameraSubject = camera and camera.CameraSubject\
\
	if not cameraSubject then\
		return ZERO_VECTOR3\
	end\
\
	if cameraSubject:IsA(\"BasePart\") then\
		return cameraSubject.Velocity\
\
	elseif cameraSubject:IsA(\"Humanoid\") then\
		local rootPart = cameraSubject.RootPart\
\
		if rootPart then\
			return rootPart.Velocity\
		end\
\
	elseif cameraSubject:IsA(\"Model\") then\
		local primaryPart = cameraSubject.PrimaryPart\
\
		if primaryPart then\
			return primaryPart.Velocity\
		end\
	end\
\
	return ZERO_VECTOR3\
end\
\
function BaseCamera:GetSubjectRotVelocity(): Vector3\
	local camera = workspace.CurrentCamera\
	local cameraSubject = camera and camera.CameraSubject\
\
	if not cameraSubject then\
		return ZERO_VECTOR3\
	end\
\
	if cameraSubject:IsA(\"BasePart\") then\
		return cameraSubject.RotVelocity\
\
	elseif cameraSubject:IsA(\"Humanoid\") then\
		local rootPart = cameraSubject.RootPart\
\
		if rootPart then\
			return rootPart.RotVelocity\
		end\
\
	elseif cameraSubject:IsA(\"Model\") then\
		local primaryPart = cameraSubject.PrimaryPart\
\
		if primaryPart then\
			return primaryPart.RotVelocity\
		end\
	end\
\
	return ZERO_VECTOR3\
end\
\
function BaseCamera:StepZoom()\
	local zoom: number = self.currentSubjectDistance\
	local zoomDelta: number = CameraInput.getZoomDelta()\
\
	if math.abs(zoomDelta) > 0 then\
		local newZoom\
\
		if zoomDelta > 0 then\
			newZoom = zoom + zoomDelta*(1 + zoom*ZOOM_SENSITIVITY_CURVATURE)\
			newZoom = math.max(newZoom, self.FIRST_PERSON_DISTANCE_THRESHOLD)\
		else\
			newZoom = (zoom + zoomDelta)/(1 - zoomDelta*ZOOM_SENSITIVITY_CURVATURE)\
			newZoom = math.max(newZoom, FIRST_PERSON_DISTANCE_MIN)\
		end\
\
		if newZoom < self.FIRST_PERSON_DISTANCE_THRESHOLD then\
			newZoom = FIRST_PERSON_DISTANCE_MIN\
		end\
\
		self:SetCameraToSubjectDistance(newZoom)\
	end\
\
	return ZoomController.GetZoomRadius()\
end\
\
function BaseCamera:GetSubjectPosition(): Vector3?\
	local result = self.lastSubjectPosition\
	local camera = game.Workspace.CurrentCamera\
	local cameraSubject = camera and camera.CameraSubject\
\
	if cameraSubject then\
		if cameraSubject:IsA(\"Humanoid\") then\
			local humanoid = cameraSubject\
			local humanoidIsDead = humanoid:GetState() == Enum.HumanoidStateType.Dead\
\
			local bodyPartToFollow = humanoid.Parent:FindFirstChild(\"Head\") or humanoid.RootPart\
\
			-- If the humanoid is dead, prefer their head part as a follow target, if it exists\
			if humanoidIsDead then\
				if humanoid.Parent and humanoid.Parent:IsA(\"Model\") then\
					bodyPartToFollow = humanoid.Parent:FindFirstChild(\"Head\") or bodyPartToFollow\
				end\
			end\
\
			if bodyPartToFollow and bodyPartToFollow:IsA(\"BasePart\") then\
				local heightOffset = Vector3.zero\
\
				if humanoidIsDead then\
					heightOffset = ZERO_VECTOR3\
				end\
\
				result = bodyPartToFollow.CFrame.p + bodyPartToFollow.CFrame:vectorToWorldSpace(heightOffset + humanoid.CameraOffset)\
			end\
\
		elseif cameraSubject:IsA(\"VehicleSeat\") then\
			local offset = SEAT_OFFSET\
			result = cameraSubject.CFrame.p + cameraSubject.CFrame:vectorToWorldSpace(offset)\
		elseif cameraSubject:IsA(\"SkateboardPlatform\") then\
			result = cameraSubject.CFrame.p + SEAT_OFFSET\
		elseif cameraSubject:IsA(\"BasePart\") then\
			result = cameraSubject.CFrame.p\
		elseif cameraSubject:IsA(\"Model\") then\
			if cameraSubject.PrimaryPart then\
				result = cameraSubject:GetPrimaryPartCFrame().p\
			else\
				result = cameraSubject:GetModelCFrame().p\
			end\
		end\
	else\
		-- cameraSubject is nil\
		-- Note: Previous RootCamera did not have this else case and let self.lastSubject and self.lastSubjectPosition\
		-- both get set to nil in the case of cameraSubject being nil. This function now exits here to preserve the\
		-- last set valid values for these, as nil values are not handled cases\
		return nil\
	end\
\
	self.lastSubject = cameraSubject\
	self.lastSubjectPosition = result\
\
	return result\
end\
\
function BaseCamera:OnViewportSizeChanged()\
	local camera = game.Workspace.CurrentCamera\
	local size = camera.ViewportSize\
	self.portraitMode = size.X < size.Y\
	self.isSmallTouchScreen = UserInputService.TouchEnabled and (size.Y < 500 or size.X < 700)\
end\
\
-- Listener for changes to workspace.CurrentCamera\
function BaseCamera:OnCurrentCameraChanged()\
	if UserInputService.TouchEnabled then\
		if self.viewportSizeChangedConn then\
			self.viewportSizeChangedConn:Disconnect()\
			self.viewportSizeChangedConn = nil\
		end\
\
		local newCamera = game.Workspace.CurrentCamera\
\
		if newCamera then\
			self:OnViewportSizeChanged()\
			self.viewportSizeChangedConn = newCamera:GetPropertyChangedSignal(\"ViewportSize\"):Connect(function()\
				self:OnViewportSizeChanged()\
			end)\
		end\
	end\
\
	-- VR support additions\
	if self.cameraSubjectChangedConn then\
		self.cameraSubjectChangedConn:Disconnect()\
		self.cameraSubjectChangedConn = nil\
	end\
\
	local camera = game.Workspace.CurrentCamera\
	if camera then\
		self.cameraSubjectChangedConn = camera:GetPropertyChangedSignal(\"CameraSubject\"):Connect(function()\
			self:OnNewCameraSubject()\
		end)\
		self:OnNewCameraSubject()\
	end\
end\
\
function BaseCamera:OnDynamicThumbstickEnabled()\
	if UserInputService.TouchEnabled then\
		self.isDynamicThumbstickEnabled = true\
	end\
end\
\
function BaseCamera:OnDynamicThumbstickDisabled()\
	self.isDynamicThumbstickEnabled = false\
end\
\
function BaseCamera:OnGameSettingsTouchMovementModeChanged()\
	if player.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then\
		if (UserGameSettings.TouchMovementMode == Enum.TouchMovementMode.DynamicThumbstick\
			or UserGameSettings.TouchMovementMode == Enum.TouchMovementMode.Default) then\
			self:OnDynamicThumbstickEnabled()\
		else\
			self:OnDynamicThumbstickDisabled()\
		end\
	end\
end\
\
function BaseCamera:OnDevTouchMovementModeChanged()\
	if player.DevTouchMovementMode == Enum.DevTouchMovementMode.DynamicThumbstick then\
		self:OnDynamicThumbstickEnabled()\
	else\
		self:OnGameSettingsTouchMovementModeChanged()\
	end\
end\
\
function BaseCamera:OnPlayerCameraPropertyChange()\
	-- This call forces re-evaluation of player.CameraMode and clamping to min/max distance which may have changed\
	self:SetCameraToSubjectDistance(self.currentSubjectDistance)\
end\
\
function BaseCamera:InputTranslationToCameraAngleChange(translationVector, sensitivity)\
	return translationVector * sensitivity\
end\
\
-- cycles between zoom levels in self.gamepadZoomLevels, setting CameraToSubjectDistance. gamepadZoomLevels may\
-- be out of range of Min/Max camera zoom\
function BaseCamera:GamepadZoomPress()\
	-- this code relies on the fact that SetCameraToSubjectDistance will clamp the min and max\
	local dist = self:GetCameraToSubjectDistance()\
\
	local max = player.CameraMaxZoomDistance\
\
	-- check from largest to smallest, set the first zoom level which is \
	-- below the threshold\
	for i = #self.gamepadZoomLevels, 1, -1 do\
		local zoom = self.gamepadZoomLevels[i]\
	\
		if max < zoom then\
			continue\
		end\
		\
		if zoom < player.CameraMinZoomDistance then\
			zoom = player.CameraMinZoomDistance\
			if FFlagUserFixGamepadMaxZoom then\
				-- no more zoom levels to check, all the remaining ones\
				-- are < min\
				if max == zoom then\
					break\
				end\
			end\
		end\
\
		if not FFlagUserFixGamepadMaxZoom then\
			if max == zoom then\
				break\
			end\
		end\
\
		-- theshold is set at halfway between zoom levels\
		if dist > zoom + (max - zoom) / 2 then\
			self:SetCameraToSubjectDistance(zoom)\
			return\
		end\
\
		max = zoom\
	end\
	\
	-- cycle back to the largest, relies on the fact that SetCameraToSubjectDistance will clamp max and min\
	self:SetCameraToSubjectDistance(self.gamepadZoomLevels[#self.gamepadZoomLevels])\
end\
\
function BaseCamera:Enable(enable: boolean)\
	if self.enabled ~= enable then\
		self.enabled = enable\
\
		self:OnEnabledChanged()\
	end\
end\
\
function BaseCamera:OnEnabledChanged()\
	if self.enabled then\
		CameraInput.setInputEnabled(true)\
\
		self.gamepadZoomPressConnection = CameraInput.gamepadZoomPress:Connect(function()\
			self:GamepadZoomPress()\
		end)\
\
		if player.CameraMode == Enum.CameraMode.LockFirstPerson then\
			self.currentSubjectDistance = 0.5\
			if not self.inFirstPerson then\
				self:EnterFirstPerson()\
			end\
		end\
\
		if self.cameraChangedConn then self.cameraChangedConn:Disconnect(); self.cameraChangedConn = nil end\
		self.cameraChangedConn = workspace:GetPropertyChangedSignal(\"CurrentCamera\"):Connect(function()\
			self:OnCurrentCameraChanged()\
		end)\
		self:OnCurrentCameraChanged()\
	else\
		CameraInput.setInputEnabled(false)\
\
		if self.gamepadZoomPressConnection then\
			self.gamepadZoomPressConnection:Disconnect()\
			self.gamepadZoomPressConnection = nil\
		end\
		-- Clean up additional event listeners and reset a bunch of properties\
		self:Cleanup()\
	end\
end\
\
function BaseCamera:GetEnabled(): boolean\
	return self.enabled\
end\
\
function BaseCamera:Cleanup()\
	if self.subjectStateChangedConn then\
		self.subjectStateChangedConn:Disconnect()\
		self.subjectStateChangedConn = nil\
	end\
	if self.viewportSizeChangedConn then\
		self.viewportSizeChangedConn:Disconnect()\
		self.viewportSizeChangedConn = nil\
	end\
	if self.cameraChangedConn then \
		self.cameraChangedConn:Disconnect()\
		self.cameraChangedConn = nil \
	end\
\
	self.lastCameraTransform = nil\
	self.lastSubjectCFrame = nil\
\
	-- Unlock mouse for example if right mouse button was being held down\
	CameraUtils.restoreMouseBehavior()\
end\
\
function BaseCamera:UpdateMouseBehavior()\
	local blockToggleDueToClickToMove = UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove\
\
	if self.isCameraToggle and blockToggleDueToClickToMove == false then\
		CameraUI.setCameraModeToastEnabled(true)\
		CameraInput.enableCameraToggleInput()\
		CameraToggleStateController(self.inFirstPerson)\
	else\
		CameraUI.setCameraModeToastEnabled(false)\
		CameraInput.disableCameraToggleInput()\
\
		-- first time transition to first person mode or mouse-locked third person\
		if self.inFirstPerson or self.inMouseLockedMode then\
			CameraUtils.setRotationTypeOverride(Enum.RotationType.CameraRelative)\
			CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter)\
		else\
			CameraUtils.restoreRotationType()\
\
			local rotationActivated = CameraInput.getRotationActivated()\
			if rotationActivated then\
				CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCurrentPosition)\
			else\
				CameraUtils.restoreMouseBehavior()\
			end\
		end\
	end\
end\
\
function BaseCamera:UpdateForDistancePropertyChange()\
	-- Calling this setter with the current value will force checking that it is still\
	-- in range after a change to the min/max distance limits\
	self:SetCameraToSubjectDistance(self.currentSubjectDistance)\
end\
\
function BaseCamera:SetCameraToSubjectDistance(desiredSubjectDistance: number): number\
	local lastSubjectDistance = self.currentSubjectDistance\
\
	-- By default, camera modules will respect LockFirstPerson and override the currentSubjectDistance with 0\
	-- regardless of what Player.CameraMinZoomDistance is set to, so that first person can be made\
	-- available by the developer without needing to allow players to mousewheel dolly into first person.\
	-- Some modules will override this function to remove or change first-person capability.\
	if player.CameraMode == Enum.CameraMode.LockFirstPerson then\
		self.currentSubjectDistance = 0.5\
		if not self.inFirstPerson then\
			self:EnterFirstPerson()\
		end\
	else\
		local newSubjectDistance = math.clamp(desiredSubjectDistance, player.CameraMinZoomDistance, player.CameraMaxZoomDistance)\
		if newSubjectDistance < FIRST_PERSON_DISTANCE_THRESHOLD then\
			self.currentSubjectDistance = 0.5\
			if not self.inFirstPerson then\
				self:EnterFirstPerson()\
			end\
		else\
			self.currentSubjectDistance = newSubjectDistance\
			if self.inFirstPerson then\
				self:LeaveFirstPerson()\
			end\
		end\
	end\
\
	-- Pass target distance and zoom direction to the zoom controller\
	ZoomController.SetZoomParameters(self.currentSubjectDistance, math.sign(desiredSubjectDistance - lastSubjectDistance))\
\
	-- Returned only for convenience to the caller to know the outcome\
	return self.currentSubjectDistance\
end\
\
function BaseCamera:SetCameraType( cameraType )\
	--Used by derived classes\
	self.cameraType = cameraType\
end\
\
function BaseCamera:GetCameraType()\
	return self.cameraType\
end\
\
-- Movement mode standardized to Enum.ComputerCameraMovementMode values\
function BaseCamera:SetCameraMovementMode( cameraMovementMode )\
	self.cameraMovementMode = cameraMovementMode\
end\
\
function BaseCamera:GetCameraMovementMode()\
	return self.cameraMovementMode\
end\
\
function BaseCamera:SetIsMouseLocked(mouseLocked: boolean)\
	self.inMouseLockedMode = mouseLocked\
end\
\
function BaseCamera:GetIsMouseLocked(): boolean\
	return self.inMouseLockedMode\
end\
\
function BaseCamera:SetMouseLockOffset(offsetVector)\
	self.mouseLockOffset = offsetVector\
end\
\
function BaseCamera:GetMouseLockOffset()\
	return self.mouseLockOffset\
end\
\
function BaseCamera:InFirstPerson(): boolean\
	return self.inFirstPerson\
end\
\
function BaseCamera:EnterFirstPerson()\
	self.inFirstPerson = true\
	self:UpdateMouseBehavior()\
end\
\
function BaseCamera:LeaveFirstPerson()\
	self.inFirstPerson = false\
	self:UpdateMouseBehavior()\
end\
\
-- Nominal distance, set by dollying in and out with the mouse wheel or equivalent, not measured distance\
function BaseCamera:GetCameraToSubjectDistance(): number\
	return self.currentSubjectDistance\
end\
\
-- Actual measured distance to the camera Focus point, which may be needed in special circumstances, but should\
-- never be used as the starting point for updating the nominal camera-to-subject distance (self.currentSubjectDistance)\
-- since that is a desired target value set only by mouse wheel (or equivalent) input, PopperCam, and clamped to min max camera distance\
function BaseCamera:GetMeasuredDistanceToFocus(): number?\
	local camera = game.Workspace.CurrentCamera\
	if camera then\
		return (camera.CoordinateFrame.p - camera.Focus.p).magnitude\
	end\
	return nil\
end\
\
function BaseCamera:GetCameraLookVector(): Vector3\
	return game.Workspace.CurrentCamera and game.Workspace.CurrentCamera.CFrame.LookVector or UNIT_Z\
end\
\
function BaseCamera:CalculateNewLookCFrameFromArg(suppliedLookVector: Vector3?, rotateInput: Vector2): CFrame\
	local currLookVector: Vector3 = suppliedLookVector or self:GetCameraLookVector()\
	local currPitchAngle = math.asin(currLookVector.Y)\
	local yTheta = math.clamp(rotateInput.Y, -MAX_Y + currPitchAngle, -MIN_Y + currPitchAngle)\
	local constrainedRotateInput = Vector2.new(rotateInput.X, yTheta)\
	local startCFrame = CFrame.new(ZERO_VECTOR3, currLookVector)\
	local newLookCFrame = CFrame.Angles(0, -constrainedRotateInput.X, 0) * startCFrame * CFrame.Angles(-constrainedRotateInput.Y,0,0)\
	return newLookCFrame\
end\
\
function BaseCamera:CalculateNewLookVectorFromArg(suppliedLookVector: Vector3?, rotateInput: Vector2): Vector3\
	local newLookCFrame = self:CalculateNewLookCFrameFromArg(suppliedLookVector, rotateInput)\
	return newLookCFrame.LookVector\
end\
\
function BaseCamera:CalculateNewLookVectorVRFromArg(rotateInput: Vector2): Vector3\
	local subjectPosition: Vector3 = self:GetSubjectPosition()\
	local vecToSubject: Vector3 = (subjectPosition - (game.Workspace.CurrentCamera :: Camera).CFrame.p)\
	local currLookVector: Vector3 = (vecToSubject * X1_Y0_Z1).unit\
	local vrRotateInput: Vector2 = Vector2.new(rotateInput.X, 0)\
	local startCFrame: CFrame = CFrame.new(ZERO_VECTOR3, currLookVector)\
	local yawRotatedVector: Vector3 = (CFrame.Angles(0, -vrRotateInput.X, 0) * startCFrame * CFrame.Angles(-vrRotateInput.Y,0,0)).LookVector\
	return (yawRotatedVector * X1_Y0_Z1).unit\
end\
\
function BaseCamera:GetHumanoid(): Humanoid?\
	local character = player and player.Character\
	if character then\
		local resultHumanoid = self.humanoidCache[player]\
		if resultHumanoid and resultHumanoid.Parent == character then\
			return resultHumanoid\
		else\
			self.humanoidCache[player] = nil -- Bust Old Cache\
			local humanoid = character:FindFirstChildOfClass(\"Humanoid\")\
			if humanoid then\
				self.humanoidCache[player] = humanoid\
			end\
			return humanoid\
		end\
	end\
	return nil\
end\
\
function BaseCamera:GetHumanoidPartToFollow(humanoid: Humanoid, humanoidStateType: Enum.HumanoidStateType) -- BasePart\
	if humanoidStateType == Enum.HumanoidStateType.Dead then\
		local character = humanoid.Parent\
		if character then\
			return character:FindFirstChild(\"Head\") or humanoid.Torso\
		else\
			return humanoid.Torso\
		end\
	else\
		return humanoid.Torso\
	end\
end\
\
\
function BaseCamera:OnNewCameraSubject()\
	if self.subjectStateChangedConn then\
		self.subjectStateChangedConn:Disconnect()\
		self.subjectStateChangedConn = nil\
	end\
end\
\
function BaseCamera:IsInFirstPerson()\
	return self.inFirstPerson\
end\
\
function BaseCamera:Update(dt)\
	error(\"BaseCamera:Update() This is a virtual function that should never be getting called.\", 2)\
end\
\
function BaseCamera:GetCameraHeight()\
	if VRService.VREnabled and not self.inFirstPerson then\
		return math.sin(VR_ANGLE) * self.currentSubjectDistance\
	end\
	return 0\
end\
\
return BaseCamera\
" end)
I[264] = Instance.new("ModuleScript")
I[264].Name = "LegacyCamera"
set(I[264], "Source", "")
pcall(function() I[264].Source ..= "--!nonstrict\r\
--[[\r\
	LegacyCamera - Implements legacy controller types: Attach, Fixed, Watch\r\
	2018 Camera Update - AllYourBlox\r\
--]]\r\
\r\
local ZERO_VECTOR2 = Vector2.new()\r\
local PITCH_LIMIT = math.rad(80)\r\
\r\
local Util = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
local CameraInput = require(script.Parent:WaitForChild(\"CameraInput\"))\r\
\r\
--[[ Services ]]--\r\
local PlayersService = game:GetService('Players')\r\
\r\
--[[ The Module ]]--\r\
local BaseCamera = require(script.Parent:WaitForChild(\"BaseCamera\"))\r\
local LegacyCamera = setmetatable({}, BaseCamera)\r\
LegacyCamera.__index = LegacyCamera\r\
\r\
function LegacyCamera.new()\r\
	local self = setmetatable(BaseCamera.new(), LegacyCamera)\r\
\r\
	self.cameraType = Enum.CameraType.Fixed\r\
	self.lastUpdate = tick()\r\
	self.lastDistanceToSubject = nil\r\
\r\
	return self\r\
end\r\
\r\
function LegacyCamera:GetModuleName()\r\
	return \"LegacyCamera\"\r\
end\r\
\r\
--[[ Functions overridden from BaseCamera ]]--\r\
function LegacyCamera:SetCameraToSubjectDistance(desiredSubjectDistance)\r\
	return BaseCamera.SetCameraToSubjectDistance(self,desiredSubjectDistance)\r\
end\r\
\r\
function LegacyCamera:Update(dt: number): (CFrame?, CFrame?)\r\
\r\
	-- Cannot update until cameraType has been set\r\
	if not self.cameraType then\r\
		return nil, nil\r\
	end\r\
\r\
	local now = tick()\r\
	local timeDelta = (now - self.lastUpdate)\r\
	local camera = 	workspace.CurrentCamera\r\
	local newCameraCFrame = camera.CFrame\r\
	local newCameraFocus = camera.Focus\r\
	local player = PlayersService.LocalPlayer\r\
\r\
	if self.lastUpdate == nil or timeDelta > 1 then\r\
		self.lastDistanceToSubject = nil\r\
	end\r\
	local subjectPosition: Vector3 = self:GetSubjectPosition()\r\
\r\
	if self.cameraType == Enum.CameraType.Fixed then\r\
		if subjectPosition and player and camera then\r\
			local distanceToSubject = self:GetCameraToSubjectDistance()\r\
			local newLookVector = self:CalculateNewLookVectorFromArg(nil, CameraInput.getRotation())\r\
\r\
			newCameraFocus = camera.Focus -- Fixed camera does not change focus\r\
			newCameraCFrame = CFrame.new(camera.CFrame.p, camera.CFrame.p + (distanceToSubject * newLookVector))\r\
		end\r\
\r\
	elseif self.cameraType == Enum.CameraType.Attach then\r\
		local subjectCFrame = self:GetSubjectCFrame()\r\
		local cameraPitch = camera.CFrame:ToEulerAnglesYXZ()\r\
		local _, subjectYaw = subjectCFrame:ToEulerAnglesYXZ()\r\
\r\
		cameraPitch = math.clamp(cameraPitch - CameraInput.getRotation().Y, -PITCH_LIMIT, PITCH_LIMIT)\r\
\r\
		newCameraFocus = CFrame.new(subjectCFrame.p)*CFrame.fromEulerAnglesYXZ(cameraPitch, subjectYaw, 0)\r\
		newCameraCFrame = newCameraFocus*CFrame.new(0, 0, self:StepZoom())\r\
\r\
	elseif self.cameraType == Enum.CameraType.Watch then\r\
		if subjectPosition and player and camera then\r\
			local cameraLook = nil\r\
\r\
			if subjectPosition == camera.CFrame.p then\r\
				warn(\"Camera cannot watch subject in same position as itself\")\r\
				return camera.CFrame, camera.Focus\r\
			end\r\
\r\
			local humanoid = self:GetHumanoid()\r\
			if humanoid and humanoid.RootPart then\r\
				local diffVector = subjectPosition - camera.CFrame.p\r\
				cameraLook = diffVector.unit\r\
\r\
				if self.lastDistanceToSubject and self.lastDistanceToSubject == self:GetCameraToSubjectDistance() then\r\
					-- Don't clobber the zoom if they zoomed the camera\r\
					local newDistanceToSubject = diffVector.magnitude\r\
					self:SetCameraToSubjectDistance(newDistanceToSubject)\r\
				end\r\
			end\r\
\r\
			local distanceToSubject: number = self:GetCameraToSubjectDistance()\r\
			local newLookVector: Vector3 = self:CalculateNewLookVectorFromArg(cameraLook, CameraInput.getRotation())\r\
\r\
			newCameraFocus = CFrame.new(subjectPosition)\r\
			newCameraCFrame = CFrame.new(subjectPosition - (distanceToSubject * newLookVector), subjectPosition)\r\
\r\
			self.lastDistanceToSubject = distanceToSubject\r\
		end\r\
	else\r\
		-- Unsupported type, return current values unchanged\r\
		return camera.CFrame, camera.Focus\r\
	end\r\
\r\
	self.lastUpdate = now\r\
	return newCameraCFrame, newCameraFocus\r\
end\r\
\r\
return LegacyCamera\r\
" end)
I[265] = Instance.new("ModuleScript")
I[265].Name = "ClassicCamera"
set(I[265], "Source", "")
pcall(function() I[265].Source ..= "--!nonstrict\r\
--[[\r\
	ClassicCamera - Classic Roblox camera control module\r\
	2018 Camera Update - AllYourBlox\r\
\r\
	Note: This module also handles camera control types Follow and Track, the\r\
	latter of which is currently not distinguished from Classic\r\
--]]\r\
\r\
-- Local private variables and constants\r\
\r\
local ZERO_VECTOR2 = Vector2.new(0,0)\r\
\r\
local tweenAcceleration = math.rad(220) -- Radians/Second^2\r\
local tweenSpeed = math.rad(0)          -- Radians/Second\r\
local tweenMaxSpeed = math.rad(250)     -- Radians/Second\r\
local TIME_BEFORE_AUTO_ROTATE = 2       -- Seconds, used when auto-aligning camera with vehicles\r\
\r\
local INITIAL_CAMERA_ANGLE = CFrame.fromOrientation(math.rad(-15), 0, 0)\r\
local ZOOM_SENSITIVITY_CURVATURE = 0.5\r\
local FIRST_PERSON_DISTANCE_MIN = 0.5\r\
\r\
--[[ Services ]]--\r\
local PlayersService = game:GetService(\"Players\")\r\
local VRService = game:GetService(\"VRService\")\r\
\r\
local CameraInput = require(script.Parent:WaitForChild(\"CameraInput\"))\r\
local Util = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
\r\
--[[ The Module ]]--\r\
local BaseCamera = require(script.Parent:WaitForChild(\"BaseCamera\"))\r\
local ClassicCamera = setmetatable({}, BaseCamera)\r\
ClassicCamera.__index = ClassicCamera\r\
\r\
function ClassicCamera.new()\r\
	local self = setmetatable(BaseCamera.new(), ClassicCamera)\r\
\r\
	self.isFollowCamera = false\r\
	self.isCameraToggle = false\r\
	self.lastUpdate = tick()\r\
	self.cameraToggleSpring = Util.Spring.new(5, 0)\r\
\r\
	return self\r\
end\r\
\r\
function ClassicCamera:GetCameraToggleOffset(dt: number)\r\
	if self.isCameraToggle then\r\
		local zoom = self.currentSubjectDistance\r\
\r\
		if CameraInput.getTogglePan() then\r\
			self.cameraToggleSpring.goal = math.clamp(Util.map(zoom, 0.5, self.FIRST_PERSON_DISTANCE_THRESHOLD, 0, 1), 0, 1)\r\
		else\r\
			self.cameraToggleSpring.goal = 0\r\
		end\r\
\r\
		local distanceOffset: number = math.clamp(Util.map(zoom, 0.5, 64, 0, 1), 0, 1) + 1\r\
		return Vector3.new(0, self.cameraToggleSpring:step(dt)*distanceOffset, 0)\r\
	end\r\
\r\
	return Vector3.new()\r\
end\r\
\r\
-- Movement mode standardized to Enum.ComputerCameraMovementMode values\r\
function ClassicCamera:SetCameraMovementMode(cameraMovementMode: Enum.ComputerCameraMovementMode)\r\
	BaseCamera.SetCameraMovementMode(self, cameraMovementMode)\r\
\r\
	self.isFollowCamera = cameraMovementMode == Enum.ComputerCameraMovementMode.Follow\r\
	self.isCameraToggle = cameraMovementMode == Enum.ComputerCameraMovementMode.CameraToggle\r\
end\r\
\r\
function ClassicCamera:Update()\r\
	local now = tick()\r\
	local timeDelta = now - self.lastUpdate\r\
\r\
	local camera = workspace.CurrentCamera\r\
	local newCameraCFrame = camera.CFrame\r\
	local newCameraFocus = camera.Focus\r\
\r\
	local overrideCameraLookVector = nil\r\
	if self.resetCameraAngle then\r\
		local rootPart: BasePart = self:GetHumanoidRootPart()\r\
		if rootPart then\r\
			overrideCameraLookVector = (rootPart.CFrame * INITIAL_CAMERA_ANGLE).lookVector\r\
		else\r\
			overrideCameraLookVector = INITIAL_CAMERA_ANGLE.lookVector\r\
		end\r\
		self.resetCameraAngle = false\r\
	end\r\
\r\
	local player = PlayersService.LocalPlayer\r\
	local humanoid = self:GetHumanoid()\r\
	local cameraSubject = camera.CameraSubject\r\
	local isInVehicle = cameraSubject and cameraSubject:IsA(\"VehicleSeat\")\r\
	local isOnASkateboard = cameraSubject and cameraSubject:IsA(\"SkateboardPlatform\")\r\
	local isClimbing = humanoid and humanoid:GetState() == Enum.HumanoidStateType.Climbing\r\
\r\
	if self.lastUpdate == nil or timeDelta > 1 then\r\
		self.lastCameraTransform = nil\r\
	end\r\
\r\
	local rotateInput = CameraInput.getRotation()\r\
\r\
	self:StepZoom()\r\
\r\
	local cameraHeight = self:GetCameraHeight()\r\
\r\
	-- Reset tween speed if user is panning\r\
	if CameraInput.getRotation() ~= Vector2.new() then\r\
		tweenSpeed = 0\r\
		self.lastUserPanCamera = tick()\r\
	end\r\
\r\
	local userRecentlyPannedCamera = now - self.lastUserPanCamera < TIME_BEFORE_AUTO_ROTATE\r\
	local subjectPosition: Vector3 = self:GetSubjectPosition()\r\
\r\
	if subjectPosition and player and camera then\r\
		local zoom = self:GetCameraToSubjectDistance()\r\
		if zoom < 0.5 then\r\
			zoom = 0.5\r\
		end\r\
\r\
		if self:GetIsMouseLocked() and not self:IsInFirstPerson() then\r\
			-- We need to use the right vector of the camera after rotation, not before\r\
			local newLookCFrame: CFrame = self:CalculateNewLookCFrameFromArg(overrideCameraLookVector, rotateInput)\r\
\r\
			local offset: Vector3 = self:GetMouseLockOffset()\r\
			local cameraRelativeOffset: Vector3 = offset.X * newLookCFrame.RightVector + offset.Y * newLookCFrame.UpVector + offset.Z * newLookCFrame.LookVector\r\
\r\
			--offset can be NAN, NAN, NAN if newLookVector has only y component\r\
			if Util.IsFiniteVector3(cameraRelativeOffset) then\r\
				subjectPosition = subjectPosition + cameraRelativeOffset\r\
			end\r\
		else\r\
			local userPanningTheCamera = CameraInput.getRotation() ~= Vector2.new()\r\
\r\
			if not userPanningTheCamera and self.lastCameraTransform then\r\
\r\
				local isInFirstPerson = self:IsInFirstPerson()\r\
\r\
				if (isInVehicle or isOnASkateboard or (self.isFollowCamera and isClimbing)) and self.lastUpdate and humanoid and humanoid.Torso then\r\
					if isInFirstPerson then\r\
						if self.lastSubjectCFrame and (isInVehicle or isOnASkateboard) and cameraSubject:IsA(\"BasePart\") then\r\
							local y = -Util.GetAngleBetweenXZVectors(self.lastSubjectCFrame.lookVector, cameraSubject.CFrame.lookVector)\r\
							if Util.IsFinite(y) then\r\
								rotateInput = rotateInput + Vector2.new(y, 0)\r\
							end\r\
							tweenSpeed = 0\r\
						end\r\
					elseif not userRecentlyPannedCamera then\r\
						local forwardVector = humanoid.Torso.CFrame.lookVector\r\
						tweenSpeed = math.clamp(tweenSpeed + tweenAcceleration * timeDelta, 0, tweenMaxSpeed)\r\
\r\
						local percent = math.clamp(tweenSpeed * timeDelta, 0, 1)\r\
						if self:IsInFirstPerson() and not (self.isFollowCamera and self.isClimbing) then\r\
							percent = 1\r\
						end\r\
\r\
						local y = Util.GetAngleBetweenXZVectors(forwardVector, self:GetCameraLookVector())\r\
						if Util.IsFinite(y) and math.abs(y) > 0.0001 then\r\
							rotateInput = rotateInput + Vector2.new(y * percent, 0)\r\
						end\r\
					end\r\
\r\
				elseif self.isFollowCamera and (not (isInFirstPerson or userRecentlyPannedCamera) and not VRService.VREnabled) then\r\
					-- Logic that was unique to the old FollowCamera module\r\
					local lastVec = -(self.lastCameraTransform.p - subjectPosition)\r\
\r\
					local y = Util.GetAngleBetweenXZVectors(lastVec, self:GetCameraLookVector())\r\
\r\
					-- This cutoff is to decide if the humanoid's angle of movement,\r\
					-- relative to the camera's look vector, is enough that\r\
					-- we want the camera to be following them. The point is to provide\r\
					-- a sizable dead zone to allow more precise forward movements.\r\
					local thetaCutoff = 0.4\r\
\r\
					-- Check for NaNs\r\
					if Util.IsFinite(y) and math.abs(y) > 0.0001 and math.abs(y) > thetaCutoff * timeDelta then\r\
						rotateInput = rotateInput + Vector2.new(y, 0)\r\
					end\r\
				end\r\
			end\r\
		end\r\
\r\
		if not self.isFollowCamera then\r\
			local VREnabled = VRService.VREnabled\r\
\r\
			if VREnabled then\r\
				newCameraFocus = self:GetVRFocus(subjectPosition, timeDelta)\r\
			else\r\
				newCameraFocus = CFrame.new(subjectPosition)\r\
			end\r\
\r\
			local cameraFocusP = newCameraFocus.p\r\
			if VREnabled and not self:IsInFirstPerson() then\r\
				local vecToSubject = (subjectPosition - camera.CFrame.p)\r\
				local distToSubject = vecToSubject.magnitude\r\
\r\
				local flaggedRotateInput = rotateInput\r\
\r\
				-- Only move the camera if it exceeded a maximum distance to the subject in VR\r\
				if distToSubject > zoom or flaggedRotateInput.x ~= 0 then\r\
					local desiredDist = math.min(distToSubject, zoom)\r\
					vecToSubject = self:CalculateNewLookVectorFromArg(nil, rotateInput) * desiredDist\r\
					local newPos = cameraFocusP - vecToSubject\r\
					local desiredLookDir = camera.CFrame.lookVector\r\
					if flaggedRotateInput.x ~= 0 then\r\
						desiredLookDir = vecToSubject\r\
					end\r\
					local lookAt = Vector3.new(newPos.x + desiredLookDir.x, newPos.y, newPos.z + desiredLookDir.z)\r\
\r\
					newCameraCFrame = CFrame.new(newPos, lookAt) + Vector3.new(0, cameraHeight, 0)\r\
				end\r\
			else\r\
				local newLookVector = self:CalculateNewLookVectorFromArg(overrideCameraLookVector, rotateInput)\r\
				newCameraCFrame = CFrame.new(cameraFocusP - (zoom * newLookVector), cameraFocusP)\r\
			end\r\
		else -- is FollowCamera\r\
			local newLookVector = self:CalculateNewLookVectorFromArg(overrideCameraLookVector, rotateInput)\r\
\r\
			if VRService.VREnabled then\r\
				newCameraFocus = self:GetVRFocus(subjectPosition, timeDelta)\r\
			else\r\
				newCameraFocus = CFrame.new(subjectPosition)\r\
			end\r\
			newCameraCFrame = CFrame.new(newCameraFocus.p - (zoom * newLookVector), newCameraFocus.p) + Vector3.new(0, cameraHeight, 0)\r\
		end\r\
\r\
		local toggleOffset = self:GetCameraToggleOffset(timeDelta)\r\
		newCameraFocus = newCameraFocus + toggleOffset\r\
		newCameraCFrame = newCameraCFrame + toggleOffset\r\
\r\
		self.lastCameraTransform = newCameraCFrame\r\
		self.lastCameraFocus = newCameraFocus\r\
		if (isInVehicle or isOnASkateboard) and cameraSubject:IsA(\"BasePart\") then\r\
			self.lastSubjectCFrame = cameraSubject.CFrame\r\
		else\r\
			self.lastSubjectCFrame = nil\r\
		end\r\
	end\r\
\r\
	self.lastUpdate = now\r\
	return newCameraCFrame, newCameraFocus\r\
end\r\
\r\
return ClassicCamera\r\
" end)
I[266] = Instance.new("ModuleScript")
I[266].Name = "VehicleCamera"
set(I[266], "Source", "")
pcall(function() I[266].Source ..= "--!nonstrict\r\
\r\
local MIN_ASSEMBLY_RADIUS = 5\r\
local EPSILON = 1e-3\r\
local PITCH_LIMIT = math.rad(80)\r\
local YAW_DEFAULT = math.rad(0)\r\
local ZOOM_MINIMUM = 0.5\r\
local ZOOM_SENSITIVITY_CURVATURE = 0.5\r\
-- zoom levels cycles when pressing R3 on a gamepad,\r\
-- assume an assembly radius of 10\r\
local DEFAULT_GAMEPAD_ZOOM_LEVELS = {0, 15, 30}\r\
\r\
local Players = game:GetService(\"Players\")\r\
local RunService = game:GetService(\"RunService\")\r\
\r\
local BaseCamera = require(script.Parent:WaitForChild(\"BaseCamera\"))\r\
local CameraInput = require(script.Parent:WaitForChild(\"CameraInput\"))\r\
local CameraUtils = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
local ZoomController = require(script.Parent:WaitForChild(\"ZoomController\"))\r\
local VehicleCameraCore = require(script:WaitForChild(\"VehicleCameraCore\"))\r\
local VehicleCameraConfig = require(script:WaitForChild(\"VehicleCameraConfig\"))\r\
\r\
local localPlayer = Players.LocalPlayer\r\
\r\
local map = CameraUtils.map\r\
local Spring = CameraUtils.Spring\r\
local mapClamp = CameraUtils.mapClamp\r\
local sanitizeAngle = CameraUtils.sanitizeAngle\r\
\r\
-- pitch-axis rotational velocity of a part with a given CFrame and total RotVelocity\r\
local function pitchVelocity(rotVel, cf)\r\
	return math.abs(cf.XVector:Dot(rotVel))\r\
end\r\
\r\
-- yaw-axis rotational velocity of a part with a given CFrame and total RotVelocity\r\
local function yawVelocity(rotVel, cf)\r\
	return math.abs(cf.YVector:Dot(rotVel))\r\
end\r\
\r\
-- track physics solver time delta separately from the render loop to correctly synchronize time delta\r\
local worldDt = 1/60\r\
RunService.Stepped:Connect(function(_, _worldDt)\r\
	worldDt = _worldDt\r\
end)\r\
\r\
local VehicleCamera = setmetatable({}, BaseCamera)\r\
VehicleCamera.__index = VehicleCamera\r\
\r\
function VehicleCamera.new()\r\
	local self = setmetatable(BaseCamera.new(), VehicleCamera)\r\
	self:Reset()\r\
	return self\r\
end\r\
\r\
function VehicleCamera:Reset()\r\
	self.vehicleCameraCore = VehicleCameraCore.new(self:GetSubjectCFrame())\r\
	self.pitchSpring = Spring.new(0, -math.rad(VehicleCameraConfig.pitchBaseAngle))\r\
	self.yawSpring = Spring.new(0, YAW_DEFAULT)\r\
	self.lastPanTick = 0\r\
	\r\
	local camera = workspace.CurrentCamera\r\
	local cameraSubject = camera and camera.CameraSubject\r\
	\r\
	assert(camera)\r\
	assert(cameraSubject)\r\
	assert(cameraSubject:IsA(\"VehicleSeat\"))\r\
	\r\
	local assemblyParts = cameraSubject:GetConnectedParts(true) -- passing true to recursively get all assembly parts\r\
	local assemblyPosition, assemblyRadius = CameraUtils.getLooseBoundingSphere(assemblyParts)\r\
	\r\
	-- assembly radius is limited to 5 in case of extremely small radii causing zoom to be extremely close\r\
	assemblyRadius = math.max(assemblyRadius, MIN_ASSEMBLY_RADIUS)\r\
\r\
	self.assemblyRadius = assemblyRadius\r\
	self.assemblyOffset = cameraSubject.CFrame:Inverse()*assemblyPosition -- seat-space offset of the assembly bounding sphere center\r\
	\r\
	-- scale zoom levels by car radius and headscale\r\
	self.gamepadZoomLevels = {}\r\
	for i, zoom in DEFAULT_GAMEPAD_ZOOM_LEVELS do\r\
		table.insert(self.gamepadZoomLevels, zoom * self.assemblyRadius / 10)\r\
	end\r\
	self:SetCameraToSubjectDistance(self.gamepadZoomLevels[#self.gamepadZoomLevels])\r\
end\r\
\r\
function VehicleCamera:_StepRotation(dt, vdotz): CFrame\r\
	local yawSpring = self.yawSpring\r\
	local pitchSpring = self.pitchSpring\r\
	\r\
	local rotationInput = CameraInput.getRotation(true)\r\
	local dYaw = -rotationInput.X\r\
	local dPitch = -rotationInput.Y\r\
	\r\
	yawSpring.pos = sanitizeAngle(yawSpring.pos + dYaw)\r\
	pitchSpring.pos = sanitizeAngle(math.clamp(pitchSpring.pos + dPitch, -PITCH_LIMIT, PITCH_LIMIT))\r\
\r\
	if CameraInput.getRotationActivated() then\r\
		self.lastPanTick = os.clock()\r\
	end\r\
\r\
	local pitchBaseAngle = -math.rad(VehicleCameraConfig.pitchBaseAngle)\r\
	local pitchDeadzoneAngle = math.rad(VehicleCameraConfig.pitchDeadzoneAngle)\r\
\r\
	if os.clock() - self.lastPanTick > VehicleCameraConfig.autocorrectDelay then\r\
		-- adjust autocorrect response based on forward velocity\r\
		local autocorrectResponse = mapClamp(\r\
			vdotz,\r\
			VehicleCameraConfig.autocorrectMinCarSpeed,\r\
			VehicleCameraConfig.autocorrectMaxCarSpeed,\r\
			0,\r\
			VehicleCameraConfig.autocorrectResponse\r\
		)\r\
\r\
		yawSpring.freq = autocorrectResponse\r\
		pitchSpring.freq = autocorrectResponse\r\
		\r\
		-- zero out response under a threshold\r\
		if yawSpring.freq < EPSILON then\r\
			yawSpring.vel = 0\r\
		end\r\
\r\
		if pitchSpring.freq < EPSILON then\r\
			pitchSpring.vel = 0\r\
		end\r\
\r\
		if math.abs(sanitizeAngle(pitchBaseAngle - pitchSpring.pos)) <= pitchDeadzoneAngle then\r\
			-- do nothing within the deadzone\r\
			pitchSpring.goal = pitchSpring.pos\r\
		else\r\
			pitchSpring.goal = pitchBaseAngle\r\
		end\r\
	else\r\
		yawSpring.freq = 0\r\
		yawSpring.vel = 0\r\
\r\
		pitchSpring.freq = 0\r\
		pitchSpring.vel = 0\r\
\r\
		pitchSpring.goal = pitchBaseAngle\r\
	end\r\
\r\
	return CFrame.fromEulerAnglesYXZ(\r\
		pitchSpring:step(dt),\r\
		yawSpring:step(dt),\r\
		0\r\
	)\r\
end\r\
\r\
function VehicleCamera:_GetThirdPersonLocalOffset()\r\
	return self.assemblyOffset + Vector3.new(0, self.assemblyRadius*VehicleCameraConfig.verticalCenterOffset, 0)\r\
end\r\
\r\
function VehicleCamera:_GetFirstPersonLocalOffset(subjectCFrame: CFrame)\r\
	local character = localPlayer.Character\r\
	\r\
	if character and character.Parent then\r\
		local head = character:FindFirstChild(\"Head\")\r\
		\r\
		if head and head:IsA(\"BasePart\") then\r\
			return subjectCFrame:Inverse()*head.Position\r\
		end\r\
	end\r\
	\r\
	return self:_GetThirdPersonLocalOffset()\r\
end\r\
\r\
function VehicleCamera:Update()\r\
	local camera = workspace.CurrentCamera\r\
	local cameraSubject = camera and camera.CameraSubject\r\
	local vehicleCameraCore = self.vehicleCameraCore\r\
	\r\
	assert(camera)\r\
	assert(cameraSubject)\r\
	assert(cameraSubject:IsA(\"VehicleSeat\"))\r\
	\r\
	-- consume the physics solver time delta to account for mismatched physics/render cycles\r\
	local dt = worldDt\r\
	worldDt = 0\r\
	\r\
	-- get subject info\r\
	local subjectCFrame: CFrame = self:GetSubjectCFrame()\r\
	local subjectVel: Vector3 = self:GetSubjectVelocity()\r\
	local subjectRotVel = self:GetSubjectRotVelocity()\r\
	\r\
	-- measure the local-to-world-space forward velocity of the vehicle\r\
	local vDotZ = math.abs(subjectVel:Dot(subjectCFrame.ZVector))\r\
	local yawVel = yawVelocity(subjectRotVel, subjectCFrame)\r\
	local pitchVel = pitchVelocity(subjectRotVel, subjectCFrame)\r\
	\r\
	-- step camera components forward\r\
	local zoom = self:StepZoom()\r\
	local objectRotation = self:_StepRotation(dt, vDotZ)\r\
	\r\
	-- mix third and first person offsets in local space\r\
	local firstPerson = mapClamp(zoom, ZOOM_MINIMUM, self.assemblyRadius, 1, 0)\r\
	\r\
	local tpOffset = self:_GetThirdPersonLocalOffset()\r\
	local fpOffset = self:_GetFirstPersonLocalOffset(subjectCFrame)\r\
	local localOffset = tpOffset:Lerp(fpOffset, firstPerson)\r\
	\r\
	-- step core forward\r\
	vehicleCameraCore:setTransform(subjectCFrame)\r\
	local processedRotation = vehicleCameraCore:step(dt, pitchVel, yawVel, firstPerson)\r\
	\r\
	-- calculate final focus & cframe\r\
	local focus = CFrame.new(subjectCFrame*localOffset)*processedRotation*objectRotation\r\
	local cf = focus*CFrame.new(0, 0, zoom)\r\
\r\
	return cf, focus\r\
end\r\
\r\
function VehicleCamera:ApplyVRTransform()\r\
	-- no-op override; VR transform is not applied in vehicles\r\
end\r\
\r\
return VehicleCamera\r\
" end)
I[267] = Instance.new("ModuleScript")
I[267].Name = "VehicleCameraCore"
set(I[267], "Source", "")
pcall(function() I[267].Source ..= "--!nonstrict\r\
local CameraUtils = require(script.Parent.Parent.CameraUtils)\r\
local VehicleCameraConfig = require(script.Parent.VehicleCameraConfig)\r\
\r\
local map = CameraUtils.map\r\
local mapClamp = CameraUtils.mapClamp\r\
local sanitizeAngle = CameraUtils.sanitizeAngle\r\
\r\
-- extract sanitized yaw from a CFrame rotation\r\
local function getYaw(cf)\r\
	local _, yaw = cf:toEulerAnglesYXZ()\r\
	return sanitizeAngle(yaw)\r\
end\r\
\r\
-- extract sanitized pitch from a CFrame rotation\r\
local function getPitch(cf)\r\
	local pitch = cf:toEulerAnglesYXZ()\r\
	return sanitizeAngle(pitch)\r\
end\r\
\r\
-- step a damped angular spring axis\r\
local function stepSpringAxis(dt, f, g, p, v)\r\
	local offset = sanitizeAngle(p - g)\r\
	local decay = math.exp(-f*dt)\r\
\r\
	local p1 = sanitizeAngle((offset*(1 + f*dt) + v*dt)*decay + g)\r\
	local v1 = (v*(1 - f*dt) - offset*(f*f*dt))*decay\r\
\r\
	return p1, v1\r\
end\r\
\r\
-- value damper with separate response frequencies for rising and falling values\r\
local VariableEdgeSpring = {} do\r\
	VariableEdgeSpring.__index = VariableEdgeSpring\r\
\r\
	function VariableEdgeSpring.new(fRising, fFalling, position)\r\
		return setmetatable({\r\
			fRising = fRising,\r\
			fFalling = fFalling,\r\
			g = position,\r\
			p = position,\r\
			v = position*0,\r\
		}, VariableEdgeSpring)\r\
	end\r\
\r\
	function VariableEdgeSpring:step(dt)\r\
		local fRising = self.fRising\r\
		local fFalling = self.fFalling\r\
		local g = self.g\r\
		local p0 = self.p\r\
		local v0 = self.v\r\
\r\
		local f = 2*math.pi*(v0 > 0 and fRising or fFalling)\r\
\r\
		local offset = p0 - g\r\
		local decay = math.exp(-f*dt)\r\
\r\
		local p1 = (offset*(1 + f*dt) + v0*dt)*decay + g\r\
		local v1 = (v0*(1 - f*dt) - offset*(f*f*dt))*decay\r\
\r\
		self.p = p1\r\
		self.v = v1\r\
\r\
		return p1\r\
	end\r\
end\r\
\r\
-- damps a 3D rotation in Tait-Bryan YXZ space, filtering out Z\r\
local YawPitchSpring = {} do\r\
	YawPitchSpring.__index = YawPitchSpring\r\
\r\
	function YawPitchSpring.new(cf)\r\
		assert(typeof(cf) == \"CFrame\")\r\
		\r\
		return setmetatable({\r\
			yawG = getYaw(cf), -- yaw goal\r\
			yawP = getYaw(cf), -- yaw position\r\
			yawV = 0, -- yaw velocity\r\
\r\
			pitchG = getPitch(cf), -- pitch goal\r\
			pitchP = getPitch(cf), -- pitch position\r\
			pitchV = 0, -- pitch velocity\r\
\r\
			-- yaw/pitch response springs\r\
			fSpringYaw = VariableEdgeSpring.new(\r\
				VehicleCameraConfig.yawReponseDampingRising,\r\
				VehicleCameraConfig.yawResponseDampingFalling,\r\
				0\r\
			),\r\
			fSpringPitch = VariableEdgeSpring.new(\r\
				VehicleCameraConfig.pitchReponseDampingRising,\r\
				VehicleCameraConfig.pitchResponseDampingFalling,\r\
				0\r\
			),\r\
		}, YawPitchSpring)\r\
	end\r\
	\r\
	-- Extract Tait-Bryan angles from a CFrame rotation\r\
	function YawPitchSpring:setGoal(goalCFrame)\r\
		assert(typeof(goalCFrame) == \"CFrame\")\r\
		\r\
		self.yawG = getYaw(goalCFrame)\r\
		self.pitchG = getPitch(goalCFrame)\r\
	end\r\
\r\
	function YawPitchSpring:getCFrame()\r\
		return CFrame.fromEulerAnglesYXZ(self.pitchP, self.yawP, 0)\r\
	end\r\
\r\
	function YawPitchSpring:step(dt, pitchVel, yawVel, firstPerson)\r\
		assert(typeof(dt) == \"number\")\r\
		assert(typeof(yawVel) == \"number\")\r\
		assert(typeof(pitchVel) == \"number\")\r\
		assert(typeof(firstPerson) == \"number\")\r\
		\r\
		local fSpringYaw = self.fSpringYaw\r\
		local fSpringPitch = self.fSpringPitch\r\
		\r\
		-- calculate the frequency spring\r\
		fSpringYaw.g = mapClamp(\r\
			map(firstPerson, 0, 1, yawVel, 0),\r\
			math.rad(VehicleCameraConfig.cutoffMinAngularVelYaw),\r\
			math.rad(VehicleCameraConfig.cutoffMaxAngularVelYaw),\r\
			1, 0\r\
		)\r\
\r\
		fSpringPitch.g = mapClamp(\r\
			map(firstPerson, 0, 1, pitchVel, 0),\r\
			math.rad(VehicleCameraConfig.cutoffMinAngularVelPitch),\r\
			math.rad(VehicleCameraConfig.cutoffMaxAngularVelPitch),\r\
			1, 0\r\
		)\r\
		\r\
		-- calculate final frequencies\r\
		local fYaw = 2*math.pi*VehicleCameraConfig.yawStiffness*fSpringYaw:step(dt)\r\
		local fPitch = 2*math.pi*VehicleCameraConfig.pitchStiffness*fSpringPitch:step(dt)\r\
		\r\
		-- adjust response for first person\r\
		fPitch *= map(firstPerson, 0, 1, 1, VehicleCameraConfig.firstPersonResponseMul)\r\
		fYaw *= map(firstPerson, 0, 1, 1, VehicleCameraConfig.firstPersonResponseMul)\r\
		\r\
		-- step yaw\r\
		self.yawP, self.yawV = stepSpringAxis(\r\
			dt,\r\
			fYaw,\r\
			self.yawG,\r\
			self.yawP,\r\
			self.yawV\r\
		)\r\
		\r\
		-- step pitch\r\
		self.pitchP, self.pitchV = stepSpringAxis(\r\
			dt,\r\
			fPitch,\r\
			self.pitchG,\r\
			self.pitchP,\r\
			self.pitchV\r\
		)\r\
\r\
		return self:getCFrame()\r\
	end\r\
end\r\
\r\
local VehicleCameraCore = {} do\r\
	VehicleCameraCore.__index = VehicleCameraCore\r\
\r\
	function VehicleCameraCore.new(transform)\r\
		return setmetatable({\r\
			vrs = YawPitchSpring.new(transform)\r\
		}, VehicleCameraCore)\r\
	end\r\
\r\
	function VehicleCameraCore:step(dt, pitchVel, yawVel, firstPerson)\r\
		return self.vrs:step(dt, pitchVel, yawVel, firstPerson)\r\
	end\r\
\r\
	function VehicleCameraCore:setTransform(transform)\r\
		self.vrs:setGoal(transform)\r\
	end\r\
end\r\
\r\
return VehicleCameraCore\r\
" end)
I[268] = Instance.new("ModuleScript")
I[268].Name = "VehicleCameraConfig"
set(I[268], "Source", "")
pcall(function() I[268].Source ..= "local VEHICLE_CAMERA_CONFIG = {\r\
	-- (hz) Camera response stiffness along the pitch axis\r\
	pitchStiffness = 0.5,\r\
\r\
	-- (hz) Camera response stiffness along the yaw axis\r\
	yawStiffness = 2.5,\r\
\r\
	-- (s) Delay after use input before the camera can begin autorotating\r\
	autocorrectDelay = 1,\r\
\r\
	-- (studs/s) Minimum vehicle speed before the autocorrect begins to activate\r\
	autocorrectMinCarSpeed = 16,\r\
\r\
	-- (studs/s) Vehicle speed where autocorrect is fully activated\r\
	autocorrectMaxCarSpeed = 32,\r\
\r\
	-- (hz) Autocorrect stiffness/speed\r\
	autocorrectResponse = 0.5,\r\
\r\
	-- (deg/s) Minimum angular yaw velocity before the camera rotation cutoff begins\r\
	cutoffMinAngularVelYaw = 60,\r\
\r\
	-- (deg/s) Maximum angular yaw velocity where the camera rotation cutoff is fully activated\r\
	cutoffMaxAngularVelYaw = 180,\r\
\r\
	-- (deg/s) Minimum angular pitch velocity before the camera rotation cutoff begins\r\
	cutoffMinAngularVelPitch = 15,\r\
\r\
	-- (deg/s) Maximum angular pitch velocity where the camera rotation cutoff is fully activated\r\
	cutoffMaxAngularVelPitch = 60,\r\
\r\
	-- (deg) Default pitch angle relative to the horizon\r\
	pitchBaseAngle = 18,\r\
\r\
	-- (deg) Half-size of the deadzone angle for pitch autocorrect\r\
	pitchDeadzoneAngle = 12,\r\
\r\
	-- (unitless) Multiplier for camera response stiffness in first-person mode\r\
	firstPersonResponseMul = 10,\r\
\r\
	-- (hz) Responsiveness of yaw cutoff to rising angular velocities\r\
	yawReponseDampingRising = 1,\r\
\r\
	-- (hz) Responsiveness of yaw cutoff to falling angular velocities\r\
	yawResponseDampingFalling = 3,\r\
\r\
	-- (hz) Responsiveness of pitch cutoff to rising angular velocities\r\
	pitchReponseDampingRising = 1,\r\
\r\
	-- (hz) Responsiveness of pitch cutoff to falling angular velocities\r\
	pitchResponseDampingFalling = 3,\r\
\r\
	-- (unitless) Vertical third-person camera offset as a fraction of car radius\r\
	verticalCenterOffset = 0.33,\r\
}\r\
\r\
return VEHICLE_CAMERA_CONFIG\r\
" end)
I[269] = Instance.new("ModuleScript")
I[269].Name = "ZoomController"
set(I[269], "Source", "")
pcall(function() I[269].Source ..= "-- Zoom\r\
-- Controls the distance between the focus and the camera.\r\
\r\
local ZOOM_STIFFNESS = 4.5\r\
local ZOOM_DEFAULT = 12.5\r\
local ZOOM_ACCELERATION = 0.0375\r\
\r\
local MIN_FOCUS_DIST = 0.5\r\
local DIST_OPAQUE = 1\r\
\r\
local Popper = require(script:WaitForChild(\"Popper\"))\r\
\r\
local clamp = math.clamp\r\
local exp = math.exp\r\
local min = math.min\r\
local max = math.max\r\
local pi = math.pi\r\
\r\
local cameraMinZoomDistance, cameraMaxZoomDistance do\r\
	local Player = game:GetService(\"Players\").LocalPlayer\r\
	assert(Player)\r\
\r\
	local function updateBounds()\r\
		cameraMinZoomDistance = Player.CameraMinZoomDistance\r\
		cameraMaxZoomDistance = Player.CameraMaxZoomDistance\r\
	end\r\
\r\
	updateBounds()\r\
\r\
	Player:GetPropertyChangedSignal(\"CameraMinZoomDistance\"):Connect(updateBounds)\r\
	Player:GetPropertyChangedSignal(\"CameraMaxZoomDistance\"):Connect(updateBounds)\r\
end\r\
\r\
local ConstrainedSpring = {} do\r\
	ConstrainedSpring.__index = ConstrainedSpring\r\
\r\
	function ConstrainedSpring.new(freq: number, x: number, minValue: number, maxValue: number)\r\
		x = clamp(x, minValue, maxValue)\r\
		return setmetatable({\r\
			freq = freq, -- Undamped frequency (Hz)\r\
			x = x, -- Current position\r\
			v = 0, -- Current velocity\r\
			minValue = minValue, -- Minimum bound\r\
			maxValue = maxValue, -- Maximum bound\r\
			goal = x, -- Goal position\r\
		}, ConstrainedSpring)\r\
	end\r\
\r\
	function ConstrainedSpring:Step(dt: number)\r\
		local freq = self.freq :: number * 2 * pi -- Convert from Hz to rad/s\r\
		local x: number = self.x\r\
		local v: number = self.v\r\
		local minValue: number = self.minValue\r\
		local maxValue: number = self.maxValue\r\
		local goal: number = self.goal\r\
\r\
		-- Solve the spring ODE for position and velocity after time t, assuming critical damping:\r\
		--   2*f*x'[t] + x''[t] = f^2*(g - x[t])\r\
		-- Knowns are x[0] and x'[0].\r\
		-- Solve for x[t] and x'[t].\r\
\r\
		local offset = goal - x\r\
		local step = freq*dt\r\
		local decay = exp(-step)\r\
\r\
		local x1 = goal + (v*dt - offset*(step + 1))*decay\r\
		local v1 = ((offset*freq - v)*step + v)*decay\r\
\r\
		-- Constrain\r\
		if x1 < minValue then\r\
			x1 = minValue\r\
			v1 = 0\r\
		elseif x1 > maxValue then\r\
			x1 = maxValue\r\
			v1 = 0\r\
		end\r\
\r\
		self.x = x1\r\
		self.v = v1\r\
\r\
		return x1\r\
	end\r\
end\r\
\r\
local zoomSpring = ConstrainedSpring.new(ZOOM_STIFFNESS, ZOOM_DEFAULT, MIN_FOCUS_DIST, cameraMaxZoomDistance)\r\
\r\
local function stepTargetZoom(z: number, dz: number, zoomMin: number, zoomMax: number)\r\
	z = clamp(z + dz*(1 + z*ZOOM_ACCELERATION), zoomMin, zoomMax)\r\
	if z < DIST_OPAQUE then\r\
		z = dz <= 0 and zoomMin or DIST_OPAQUE\r\
	end\r\
	return z\r\
end\r\
\r\
local zoomDelta = 0\r\
\r\
local Zoom = {} do\r\
	function Zoom.Update(renderDt: number, focus: CFrame, extrapolation)\r\
		local poppedZoom = math.huge\r\
\r\
		if zoomSpring.goal > DIST_OPAQUE then\r\
			-- Make a pessimistic estimate of zoom distance for this step without accounting for poppercam\r\
			local maxPossibleZoom = max(\r\
				zoomSpring.x,\r\
				stepTargetZoom(zoomSpring.goal, zoomDelta, cameraMinZoomDistance, cameraMaxZoomDistance)\r\
			)\r\
\r\
			-- Run the Popper algorithm on the feasible zoom range, [MIN_FOCUS_DIST, maxPossibleZoom]\r\
			poppedZoom = Popper(\r\
				focus*CFrame.new(0, 0, MIN_FOCUS_DIST),\r\
				maxPossibleZoom - MIN_FOCUS_DIST,\r\
				extrapolation\r\
			) + MIN_FOCUS_DIST\r\
		end\r\
\r\
		zoomSpring.minValue = MIN_FOCUS_DIST\r\
		zoomSpring.maxValue = min(cameraMaxZoomDistance, poppedZoom)\r\
\r\
		return zoomSpring:Step(renderDt)\r\
	end\r\
\r\
	function Zoom.GetZoomRadius()\r\
		return zoomSpring.x\r\
	end\r\
\r\
	function Zoom.SetZoomParameters(targetZoom, newZoomDelta)\r\
		zoomSpring.goal = targetZoom\r\
		zoomDelta = newZoomDelta\r\
	end\r\
\r\
	function Zoom.ReleaseSpring()\r\
		zoomSpring.x = zoomSpring.goal\r\
		zoomSpring.v = 0\r\
	end\r\
end\r\
\r\
return Zoom\r\
" end)
I[270] = Instance.new("ModuleScript")
I[270].Name = "Popper"
set(I[270], "Source", "")
pcall(function() I[270].Source ..= "--!nonstrict\
--------------------------------------------------------------------------------\
-- Popper.lua\
-- Prevents your camera from clipping through walls.\
--------------------------------------------------------------------------------\
\
local Players = game:GetService(\"Players\")\
\
local camera = game.Workspace.CurrentCamera\
\
local min = math.min\
local tan = math.tan\
local rad = math.rad\
local inf = math.huge\
local ray = Ray.new\
\
local function getTotalTransparency(part)\
	return 1 - (1 - part.Transparency)*(1 - part.LocalTransparencyModifier)\
end\
\
local function eraseFromEnd(t, toSize)\
	for i = #t, toSize + 1, -1 do\
		t[i] = nil\
	end\
end\
\
local nearPlaneZ, projX, projY do\
	local function updateProjection()\
		local fov = rad(camera.FieldOfView)\
		local view = camera.ViewportSize\
		local ar = view.X/view.Y\
\
		projY = 0*tan(fov/0)\
		projX = ar*projY\
	end\
\
\
	camera:GetPropertyChangedSignal(\"FieldOfView\"):Connect(updateProjection)\
	camera:GetPropertyChangedSignal(\"ViewportSize\"):Connect(updateProjection)\
\
	updateProjection()\
\
	nearPlaneZ = camera.NearPlaneZ\
	camera:GetPropertyChangedSignal(\"NearPlaneZ\"):Connect(function()\
		nearPlaneZ = camera.NearPlaneZ\
	end)\
end\
\
local blacklist = {} do\
	local charMap = {}\
\
	local function refreshIgnoreList()\
		local n = 1\
		blacklist = {}\
		for _, character in pairs(charMap) do\
			blacklist[n] = character\
			n = n + 1\
		end\
	end\
\
	local function playerAdded(player)\
		local function characterAdded(character)\
			charMap[player] = character\
			refreshIgnoreList()\
		end\
		local function characterRemoving()\
			charMap[player] = nil\
			refreshIgnoreList()\
		end\
\
		player.CharacterAdded:Connect(characterAdded)\
		player.CharacterRemoving:Connect(characterRemoving)\
		if player.Character then\
			characterAdded(player.Character)\
		end\
	end\
\
	local function playerRemoving(player)\
		charMap[player] = nil\
		refreshIgnoreList()\
	end\
\
	Players.PlayerAdded:Connect(playerAdded)\
	Players.PlayerRemoving:Connect(playerRemoving)\
\
	for _, player in ipairs(Players:GetPlayers()) do\
		playerAdded(player)\
	end\
	refreshIgnoreList()\
end\
\
--------------------------------------------------------------------------------------------\
-- Popper uses the level geometry find an upper bound on subject-to-camera distance.\
--\
-- Hard limits are applied immediately and unconditionally. They are generally caused\
-- when level geometry intersects with the near plane (with exceptions, see below).\
--\
-- Soft limits are only applied under certain conditions.\
-- They are caused when level geometry occludes the subject without actually intersecting\
-- with the near plane at the target distance.\
--\
-- Soft limits can be promoted to hard limits and hard limits can be demoted to soft limits.\
-- We usually don\"t want the latter to happen.\
--\
-- A soft limit will be promoted to a hard limit if an obstruction\
-- lies between the current and target camera positions.\
--------------------------------------------------------------------------------------------\
\
local subjectRoot\
local subjectPart\
\
camera:GetPropertyChangedSignal(\"CameraSubject\"):Connect(function()\
	local subject = camera.CameraSubject\
	if subject:IsA(\"Humanoid\") then\
		subjectPart = subject.RootPart\
	elseif subject:IsA(\"BasePart\") then\
		subjectPart = subject\
	else\
		subjectPart = nil\
	end\
end)\
\
local function canOcclude(part)\
	-- Occluders must be:\
	-- 1. Opaque\
	-- 2. Interactable\
	-- 3. Not in the same assembly as the subject\
\
	return\
		getTotalTransparency(part) < 0.25 and\
		part.CanCollide and\
		subjectRoot ~= (part:GetRootPart() or part) and\
		not part:IsA(\"TrussPart\")\
end\
\
-- Offsets for the volume visibility test\
local SCAN_SAMPLE_OFFSETS = {\
	Vector2.new( 0.4, 0.0),\
	Vector2.new(-0.4, 0.0),\
	Vector2.new( 0.0,-0.4),\
	Vector2.new( 0.0, 0.4),\
	Vector2.new( 0.0, 0.2),\
}\
\
-- Maximum number of rays that can be cast \
local QUERY_POINT_CAST_LIMIT = 64\
\
--------------------------------------------------------------------------------\
-- Piercing raycasts\
\
local function getCollisionPoint(origin, dir)\
	local originalSize = #blacklist\
	repeat\
		local hitPart, hitPoint = workspace:FindPartOnRayWithIgnoreList(\
			ray(origin, dir), blacklist, false, true\
		)\
\
		if hitPart then\
			if hitPart.CanCollide then\
				eraseFromEnd(blacklist, originalSize)\
				return hitPoint, true\
			end\
			blacklist[#blacklist + 1] = hitPart\
		end\
	until not hitPart\
\
	eraseFromEnd(blacklist, originalSize)\
	return origin + dir, false\
end\
\
--------------------------------------------------------------------------------\
\
local function queryPoint(origin, unitDir, dist, lastPos)\
	debug.profilebegin(\"queryPoint\")\
\
	local originalSize = #blacklist\
\
	dist = dist + nearPlaneZ\
	local target = origin + unitDir*dist\
\
	local softLimit = inf\
	local hardLimit = inf\
	local movingOrigin = origin\
	\
	local numPierced = 0\
\
	repeat\
		local entryPart, entryPos = workspace:FindPartOnRayWithIgnoreList(ray(movingOrigin, target - movingOrigin), blacklist, false, true)\
		numPierced += 1\
\
		if entryPart then\
			-- forces the current iteration into a hard limit to cap the number of raycasts\
			local earlyAbort = numPierced >= QUERY_POINT_CAST_LIMIT\
			\
			if canOcclude(entryPart) or earlyAbort then\
				local wl = {entryPart}\
				local exitPart = workspace:FindPartOnRayWithWhitelist(ray(target, entryPos - target), wl, true)\
\
				local lim = (entryPos - origin).Magnitude\
\
				if exitPart and not earlyAbort then\
					local promote = false\
					if lastPos then\
						promote =\
							workspace:FindPartOnRayWithWhitelist(ray(lastPos, target - lastPos), wl, true) or\
							workspace:FindPartOnRayWithWhitelist(ray(target, lastPos - target), wl, true)\
					end\
\
					if promote then\
						-- Ostensibly a soft limit, but the camera has passed through it in the last frame, so promote to a hard limit.\
						hardLimit = lim\
					elseif dist < softLimit then\
						-- Trivial soft limit\
						softLimit = lim\
					end\
				else\
					-- Trivial hard limit\
					hardLimit = lim\
				end\
			end\
\
			blacklist[#blacklist + 1] = entryPart\
			movingOrigin = entryPos - unitDir*1e-3\
		end\
	until hardLimit < inf or not entryPart\
\
	eraseFromEnd(blacklist, originalSize)\
\
	debug.profileend()\
	return softLimit - nearPlaneZ, hardLimit - nearPlaneZ\
end\
\
local function queryViewport(focus, dist)\
	debug.profilebegin(\"queryViewport\")\
\
	local fP =  focus.p\
	local fX =  focus.rightVector\
	local fY =  focus.upVector\
	local fZ = -focus.lookVector\
\
	local viewport = camera.ViewportSize\
\
	local hardBoxLimit = inf\
	local softBoxLimit = inf\
\
	-- Center the viewport on the PoI, sweep points on the edge towards the target, and take the minimum limits\
	for viewX = 0, 1 do\
		local worldX = fX*((viewX - 0.5)*projX)\
\
		for viewY = 0, 1 do\
			local worldY = fY*((viewY - 0.5)*projY)\
\
			local origin = fP + nearPlaneZ*(worldX + worldY)\
			local lastPos = camera:ViewportPointToRay(\
				viewport.x*viewX,\
				viewport.y*viewY\
			).Origin\
\
			local softPointLimit, hardPointLimit = queryPoint(origin, fZ, dist, lastPos)\
\
			if hardPointLimit < hardBoxLimit then\
				hardBoxLimit = hardPointLimit\
			end\
			if softPointLimit < softBoxLimit then\
				softBoxLimit = softPointLimit\
			end\
		end\
	end\
	debug.profileend()\
\
	return softBoxLimit, hardBoxLimit\
end\
\
local function testPromotion(focus, dist, focusExtrapolation)\
	debug.profilebegin(\"testPromotion\")\
\
	local fP = focus.p\
	local fX = focus.rightVector\
	local fY = focus.upVector\
	local fZ = -focus.lookVector\
\
	do\
		-- Dead reckoning the camera rotation and focus\
		debug.profilebegin(\"extrapolate\")\
\
		local SAMPLE_DT = 0.0625\
		local SAMPLE_MAX_T = 1.25\
\
		local maxDist = (getCollisionPoint(fP, focusExtrapolation.posVelocity*SAMPLE_MAX_T) - fP).Magnitude\
		-- Metric that decides how many samples to take\
		local combinedSpeed = focusExtrapolation.posVelocity.magnitude\
\
		for dt = 0, min(SAMPLE_MAX_T, focusExtrapolation.rotVelocity.magnitude + maxDist/combinedSpeed), SAMPLE_DT do\
			local cfDt = focusExtrapolation.extrapolate(dt) -- Extrapolated CFrame at time dt\
\
			if queryPoint(cfDt.p, -cfDt.lookVector, dist) >= dist then\
				return false\
			end\
		end\
\
		debug.profileend()\
	end\
\
	do\
		-- Test screen-space offsets from the focus for the presence of soft limits\
		debug.profilebegin(\"testOffsets\")\
\
		for _, offset in ipairs(SCAN_SAMPLE_OFFSETS) do\
			local scaledOffset = offset\
			local pos = getCollisionPoint(fP, fX*scaledOffset.x + fY*scaledOffset.y)\
			if queryPoint(pos, (fP + fZ*dist - pos).Unit, dist) == inf then\
				return false\
			end\
		end\
\
		debug.profileend()\
	end\
\
	debug.profileend()\
	return true\
end\
\
local function Popper(focus, targetDist, focusExtrapolation)\
	debug.profilebegin(\"popper\")\
\
	subjectRoot = subjectPart and subjectPart:GetRootPart() or subjectPart\
\
	local dist = targetDist\
	local soft, hard = queryViewport(focus, targetDist)\
	if hard < dist then\
		dist = hard\
	end\
	if soft < dist and testPromotion(focus, targetDist, focusExtrapolation) then\
		dist = soft\
	end\
\
	subjectRoot = nil\
\
	debug.profileend()\
	return dist\
end\
\
return Popper\
" end)
I[271] = Instance.new("ModuleScript")
I[271].Name = "CameraToggleStateController"
set(I[271], "Source", "")
pcall(function() I[271].Source ..= "local Players = game:GetService(\"Players\")\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local GameSettings = UserSettings():GetService(\"UserGameSettings\")\r\
\r\
local Input = require(script.Parent:WaitForChild(\"CameraInput\"))\r\
local CameraUI = require(script.Parent:WaitForChild(\"CameraUI\"))\r\
local CameraUtils = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
\r\
local lastTogglePan = false\r\
local lastTogglePanChange = tick()\r\
\r\
local CROSS_MOUSE_ICON = \"rbxasset://textures/Cursors/CrossMouseIcon.png\"\r\
\r\
local lockStateDirty = false\r\
local wasTogglePanOnTheLastTimeYouWentIntoFirstPerson = false\r\
local lastFirstPerson = false\r\
\r\
CameraUI.setCameraModeToastEnabled(false)\r\
\r\
return function(isFirstPerson: boolean)\r\
	local togglePan = Input.getTogglePan()\r\
	local toastTimeout = 3\r\
\r\
	if isFirstPerson and togglePan ~= lastTogglePan then\r\
		lockStateDirty = true\r\
	end\r\
\r\
	if lastTogglePan ~= togglePan or tick() - lastTogglePanChange > toastTimeout then\r\
		local doShow = togglePan and tick() - lastTogglePanChange < toastTimeout\r\
\r\
		CameraUI.setCameraModeToastOpen(doShow)\r\
\r\
		if togglePan then\r\
			lockStateDirty = false\r\
		end\r\
		lastTogglePanChange = tick()\r\
		lastTogglePan = togglePan\r\
	end\r\
\r\
	if isFirstPerson ~= lastFirstPerson then\r\
		if isFirstPerson then\r\
			wasTogglePanOnTheLastTimeYouWentIntoFirstPerson = Input.getTogglePan()\r\
			Input.setTogglePan(true)\r\
		elseif not lockStateDirty then\r\
			Input.setTogglePan(wasTogglePanOnTheLastTimeYouWentIntoFirstPerson)\r\
		end\r\
	end\r\
\r\
	if isFirstPerson then\r\
		if Input.getTogglePan() then\r\
			CameraUtils.setMouseIconOverride(CROSS_MOUSE_ICON)\r\
			CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter)\r\
			CameraUtils.setRotationTypeOverride(Enum.RotationType.CameraRelative)\r\
		else\r\
			CameraUtils.restoreMouseIcon()\r\
			CameraUtils.restoreMouseBehavior()\r\
			CameraUtils.setRotationTypeOverride(Enum.RotationType.CameraRelative)\r\
		end\r\
\r\
	elseif Input.getTogglePan() then\r\
		CameraUtils.setMouseIconOverride(CROSS_MOUSE_ICON)\r\
		CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter)\r\
		CameraUtils.setRotationTypeOverride(Enum.RotationType.MovementRelative)\r\
\r\
	elseif Input.getHoldPan() then\r\
		CameraUtils.restoreMouseIcon()\r\
		CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCurrentPosition)\r\
		CameraUtils.setRotationTypeOverride(Enum.RotationType.MovementRelative)\r\
\r\
	else\r\
		CameraUtils.restoreMouseIcon()\r\
		CameraUtils.restoreMouseBehavior()\r\
		CameraUtils.restoreRotationType()\r\
	end\r\
\r\
	lastFirstPerson = isFirstPerson\r\
end\r\
" end)
I[272] = Instance.new("ModuleScript")
I[272].Name = "BaseOcclusion"
set(I[272], "Source", "")
end
return function(I, set, CS, ROOT_PARENT)
pcall(function() I[272].Source ..= "--[[\
	BaseOcclusion - Abstract base class for character occlusion control modules\
	2018 Camera Update - AllYourBlox\
--]]\
\
--[[ The Module ]]--\
local BaseOcclusion: any = {}\
BaseOcclusion.__index = BaseOcclusion\
setmetatable(BaseOcclusion, {\
	__call = function(_, ...)\
		return BaseOcclusion.new(...)\
	end\
})\
\
function BaseOcclusion.new()\
	local self = setmetatable({}, BaseOcclusion)\
	return self\
end\
\
-- Called when character is added\
function BaseOcclusion:CharacterAdded(char: Model, player: Player)\
end\
\
-- Called when character is about to be removed\
function BaseOcclusion:CharacterRemoving(char: Model, player: Player)\
end\
\
function BaseOcclusion:OnCameraSubjectChanged(newSubject)\
end\
\
--[[ Derived classes are required to override and implement all of the following functions ]]--\
function BaseOcclusion:GetOcclusionMode(): Enum.DevCameraOcclusionMode?\
	-- Must be overridden in derived classes to return an Enum.DevCameraOcclusionMode value\
	warn(\"BaseOcclusion GetOcclusionMode must be overridden by derived classes\")\
	return nil\
end\
\
function BaseOcclusion:Enable(enabled: boolean)\
	warn(\"BaseOcclusion Enable must be overridden by derived classes\")\
end\
\
function BaseOcclusion:Update(dt: number, desiredCameraCFrame: CFrame, desiredCameraFocus: CFrame)\
	warn(\"BaseOcclusion Update must be overridden by derived classes\")\
	return desiredCameraCFrame, desiredCameraFocus\
end\
\
return BaseOcclusion\
" end)
I[273] = Instance.new("ModuleScript")
I[273].Name = "TransparencyController"
set(I[273], "Source", "")
pcall(function() I[273].Source ..= "--!nonstrict\r\
--[[\r\
	TransparencyController - Manages transparency of player character at close camera-to-subject distances\r\
	2018 Camera Update - AllYourBlox\r\
--]]\r\
local MAX_TWEEN_RATE = 2.8 -- per second\r\
\r\
local Util = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
\r\
--[[ The Module ]]--\r\
local TransparencyController = {}\r\
TransparencyController.__index = TransparencyController\r\
\r\
function TransparencyController.new()\r\
	local self = setmetatable({}, TransparencyController)\r\
\r\
	self.transparencyDirty = false\r\
	self.enabled = false\r\
	self.lastTransparency = nil\r\
\r\
	self.descendantAddedConn, self.descendantRemovingConn = nil, nil\r\
	self.toolDescendantAddedConns = {}\r\
	self.toolDescendantRemovingConns = {}\r\
	self.cachedParts = {}\r\
\r\
	return self\r\
end\r\
\r\
\r\
function TransparencyController:HasToolAncestor(object: Instance)\r\
	if object.Parent == nil then return false end\r\
	assert(object.Parent, \"\")\r\
	return object.Parent:IsA('Tool') or self:HasToolAncestor(object.Parent)\r\
end\r\
\r\
function TransparencyController:IsValidPartToModify(part: BasePart)\r\
	if part:IsA('BasePart') or part:IsA('Decal') then\r\
		return not self:HasToolAncestor(part)\r\
	end\r\
	return false\r\
end\r\
\r\
function TransparencyController:CachePartsRecursive(object)\r\
	if object then\r\
		if self:IsValidPartToModify(object) then\r\
			self.cachedParts[object] = true\r\
			self.transparencyDirty = true\r\
		end\r\
		for _, child in pairs(object:GetChildren()) do\r\
			self:CachePartsRecursive(child)\r\
		end\r\
	end\r\
end\r\
\r\
function TransparencyController:TeardownTransparency()\r\
	for child, _ in pairs(self.cachedParts) do\r\
		child.LocalTransparencyModifier = 0\r\
	end\r\
	self.cachedParts = {}\r\
	self.transparencyDirty = true\r\
	self.lastTransparency = nil\r\
\r\
	if self.descendantAddedConn then\r\
		self.descendantAddedConn:disconnect()\r\
		self.descendantAddedConn = nil\r\
	end\r\
	if self.descendantRemovingConn then\r\
		self.descendantRemovingConn:disconnect()\r\
		self.descendantRemovingConn = nil\r\
	end\r\
	for object, conn in pairs(self.toolDescendantAddedConns) do\r\
		conn:Disconnect()\r\
		self.toolDescendantAddedConns[object] = nil\r\
	end\r\
	for object, conn in pairs(self.toolDescendantRemovingConns) do\r\
		conn:Disconnect()\r\
		self.toolDescendantRemovingConns[object] = nil\r\
	end\r\
end\r\
\r\
function TransparencyController:SetupTransparency(character)\r\
	self:TeardownTransparency()\r\
\r\
	if self.descendantAddedConn then self.descendantAddedConn:disconnect() end\r\
	self.descendantAddedConn = character.DescendantAdded:Connect(function(object)\r\
		-- This is a part we want to invisify\r\
		if self:IsValidPartToModify(object) then\r\
			self.cachedParts[object] = true\r\
			self.transparencyDirty = true\r\
		-- There is now a tool under the character\r\
		elseif object:IsA('Tool') then\r\
			if self.toolDescendantAddedConns[object] then self.toolDescendantAddedConns[object]:Disconnect() end\r\
			self.toolDescendantAddedConns[object] = object.DescendantAdded:Connect(function(toolChild)\r\
				self.cachedParts[toolChild] = nil\r\
				if toolChild:IsA('BasePart') or toolChild:IsA('Decal') then\r\
					-- Reset the transparency\r\
					toolChild.LocalTransparencyModifier = 0\r\
				end\r\
			end)\r\
			if self.toolDescendantRemovingConns[object] then self.toolDescendantRemovingConns[object]:disconnect() end\r\
			self.toolDescendantRemovingConns[object] = object.DescendantRemoving:Connect(function(formerToolChild)\r\
				wait() -- wait for new parent\r\
				if character and formerToolChild and formerToolChild:IsDescendantOf(character) then\r\
					if self:IsValidPartToModify(formerToolChild) then\r\
						self.cachedParts[formerToolChild] = true\r\
						self.transparencyDirty = true\r\
					end\r\
				end\r\
			end)\r\
		end\r\
	end)\r\
	if self.descendantRemovingConn then self.descendantRemovingConn:disconnect() end\r\
	self.descendantRemovingConn = character.DescendantRemoving:connect(function(object)\r\
		if self.cachedParts[object] then\r\
			self.cachedParts[object] = nil\r\
			-- Reset the transparency\r\
			object.LocalTransparencyModifier = 0\r\
		end\r\
	end)\r\
	self:CachePartsRecursive(character)\r\
end\r\
\r\
\r\
function TransparencyController:Enable(enable: boolean)\r\
	if self.enabled ~= enable then\r\
		self.enabled = enable\r\
	end\r\
end\r\
\r\
function TransparencyController:SetSubject(subject)\r\
	local character = nil\r\
	if subject and subject:IsA(\"Humanoid\") then\r\
		character = subject.Parent\r\
	end\r\
	if subject and subject:IsA(\"VehicleSeat\") and subject.Occupant then\r\
		character = subject.Occupant.Parent\r\
	end\r\
	if character then\r\
		self:SetupTransparency(character)\r\
	else\r\
		self:TeardownTransparency()\r\
	end\r\
end\r\
\r\
function TransparencyController:Update(dt)\r\
	local currentCamera = workspace.CurrentCamera\r\
\r\
	if currentCamera and self.enabled then\r\
		-- calculate goal transparency based on distance\r\
		local distance = (currentCamera.Focus.p - currentCamera.CoordinateFrame.p).magnitude\r\
		local transparency = (distance<2) and (1.0-(distance-0.5)/1.5) or 0 -- (7 - distance) / 5\r\
		if transparency < 0.5 then -- too far, don't control transparency\r\
			transparency = 0\r\
		end\r\
\r\
		-- tween transparency if the goal is not fully transparent and the subject was not fully transparent last frame\r\
		if self.lastTransparency and transparency < 1 and self.lastTransparency < 0.95 then\r\
			local deltaTransparency = transparency - self.lastTransparency\r\
			local maxDelta = MAX_TWEEN_RATE * dt\r\
			deltaTransparency = math.clamp(deltaTransparency, -maxDelta, maxDelta)\r\
			transparency = self.lastTransparency + deltaTransparency\r\
		else\r\
			self.transparencyDirty = true\r\
		end\r\
\r\
		transparency = math.clamp(Util.Round(transparency, 2), 0, 1)\r\
\r\
		-- update transparencies \r\
		if self.transparencyDirty or self.lastTransparency ~= transparency then\r\
			for child, _ in pairs(self.cachedParts) do\r\
				child.LocalTransparencyModifier = transparency\r\
			end\r\
			self.transparencyDirty = false\r\
			self.lastTransparency = transparency\r\
		end\r\
	end\r\
end\r\
\r\
return TransparencyController\r\
" end)
I[274] = Instance.new("ModuleScript")
I[274].Name = "CameraInput"
set(I[274], "Source", "")
pcall(function() I[274].Source ..= "--!nonstrict\r\
local ContextActionService = game:GetService(\"ContextActionService\")\r\
local UserInputService = game:GetService(\"UserInputService\")\r\
local Players = game:GetService(\"Players\")\r\
local RunService = game:GetService(\"RunService\")\r\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\r\
local VRService = game:GetService(\"VRService\")\r\
local StarterGui = game:GetService(\"StarterGui\")\r\
\r\
local player = Players.LocalPlayer\r\
\r\
local CAMERA_INPUT_PRIORITY = Enum.ContextActionPriority.Medium.Value\r\
local MB_TAP_LENGTH = 0.3 -- (s) length of time for a short mouse button tap to be registered\r\
\r\
local ROTATION_SPEED_KEYS = math.rad(120) -- (rad/s)\r\
local ROTATION_SPEED_MOUSE = Vector2.new(1, 0.77)*math.rad(0.5) -- (rad/s)\r\
local ROTATION_SPEED_POINTERACTION = Vector2.new(1, 0.77)*math.rad(7) -- (rad/s)\r\
local ROTATION_SPEED_TOUCH = Vector2.new(1, 0.66)*math.rad(1) -- (rad/s)\r\
local ROTATION_SPEED_GAMEPAD = Vector2.new(1, 0.77)*math.rad(4) -- (rad/s)\r\
\r\
local ZOOM_SPEED_MOUSE = 1 -- (scaled studs/wheel click)\r\
local ZOOM_SPEED_KEYS = 0.1 -- (studs/s)\r\
local ZOOM_SPEED_TOUCH = 0.04 -- (scaled studs/DIP %)\r\
\r\
local MIN_TOUCH_SENSITIVITY_FRACTION = 0.25 -- 25% sensitivity at 90°\r\
\r\
local FFlagUserResetTouchStateOnMenuOpen\r\
do\r\
	local success, result = pcall(function()\r\
		return UserSettings():IsUserFeatureEnabled(\"UserResetTouchStateOnMenuOpen\")\r\
	end)\r\
	FFlagUserResetTouchStateOnMenuOpen = success and result\r\
end\r\
\r\
-- right mouse button up & down events\r\
local rmbDown, rmbUp do\r\
	local rmbDownBindable = Instance.new(\"BindableEvent\")\r\
	local rmbUpBindable = Instance.new(\"BindableEvent\")\r\
\r\
	rmbDown = rmbDownBindable.Event\r\
	rmbUp = rmbUpBindable.Event\r\
\r\
	UserInputService.InputBegan:Connect(function(input, gpe)\r\
		if not gpe and input.UserInputType == Enum.UserInputType.MouseButton2 then\r\
			rmbDownBindable:Fire()\r\
		end\r\
	end)\r\
\r\
	UserInputService.InputEnded:Connect(function(input, gpe)\r\
		if input.UserInputType == Enum.UserInputType.MouseButton2 then\r\
			rmbUpBindable:Fire()\r\
		end\r\
	end)\r\
end\r\
\r\
local thumbstickCurve do\r\
	local K_CURVATURE = 2 -- amount of upwards curvature (0 is flat)\r\
	local K_DEADZONE = 0.1 -- deadzone\r\
\r\
	function thumbstickCurve(x)\r\
		-- remove sign, apply linear deadzone\r\
		local fDeadzone = (math.abs(x) - K_DEADZONE)/(1 - K_DEADZONE)\r\
		\r\
		-- apply exponential curve and scale to fit in [0, 1]\r\
		local fCurve = (math.exp(K_CURVATURE*fDeadzone) - 1)/(math.exp(K_CURVATURE) - 1)\r\
		\r\
		-- reapply sign and clamp\r\
		return math.sign(x)*math.clamp(fCurve, 0, 1)\r\
	end\r\
end\r\
\r\
-- Adjust the touch sensitivity so that sensitivity is reduced when swiping up\r\
-- or down, but stays the same when swiping towards the middle of the screen\r\
local function adjustTouchPitchSensitivity(delta: Vector2): Vector2\r\
	local camera = workspace.CurrentCamera\r\
\r\
	if not camera then\r\
		return delta\r\
	end\r\
	\r\
	-- get the camera pitch in world space\r\
	local pitch = camera.CFrame:ToEulerAnglesYXZ()\r\
	\r\
	if delta.Y*pitch >= 0 then\r\
		-- do not reduce sensitivity when pitching towards the horizon\r\
		return delta\r\
	end\r\
	\r\
	-- set up a line to fit:\r\
	-- 1 = f(0)\r\
	-- 0 = f(±pi/2)\r\
	local curveY = 1 - (2*math.abs(pitch)/math.pi)^0.75\r\
\r\
	-- remap curveY from [0, 1] -> [MIN_TOUCH_SENSITIVITY_FRACTION, 1]\r\
	local sensitivity = curveY*(1 - MIN_TOUCH_SENSITIVITY_FRACTION) + MIN_TOUCH_SENSITIVITY_FRACTION\r\
\r\
	return Vector2.new(1, sensitivity)*delta\r\
end\r\
\r\
local function isInDynamicThumbstickArea(pos: Vector3): boolean\r\
	local playerGui = player:FindFirstChildOfClass(\"PlayerGui\")\r\
	local touchGui = playerGui and playerGui:FindFirstChild(\"TouchGui\")\r\
	local touchFrame = touchGui and touchGui:FindFirstChild(\"TouchControlFrame\")\r\
	local thumbstickFrame = touchFrame and touchFrame:FindFirstChild(\"DynamicThumbstickFrame\")\r\
\r\
	if not thumbstickFrame then\r\
		return false\r\
	end\r\
	\r\
	if not touchGui.Enabled then\r\
		return false\r\
	end\r\
\r\
	local posTopLeft = thumbstickFrame.AbsolutePosition\r\
	local posBottomRight = posTopLeft + thumbstickFrame.AbsoluteSize\r\
\r\
	return\r\
		pos.X >= posTopLeft.X and\r\
		pos.Y >= posTopLeft.Y and\r\
		pos.X <= posBottomRight.X and\r\
		pos.Y <= posBottomRight.Y\r\
end\r\
\r\
local worldDt = 1/60\r\
RunService.Stepped:Connect(function(_, _worldDt)\r\
	worldDt = _worldDt\r\
end)\r\
\r\
local CameraInput = {}\r\
\r\
do\r\
	local connectionList = {}\r\
	local panInputCount = 0\r\
\r\
	local function incPanInputCount()\r\
		panInputCount = math.max(0, panInputCount + 1)\r\
	end\r\
\r\
	local function decPanInputCount()\r\
		panInputCount = math.max(0, panInputCount - 1)\r\
	end\r\
\r\
	local function resetPanInputCount()\r\
		panInputCount = 0\r\
	end\r\
\r\
	local touchPitchSensitivity = 1\r\
	local gamepadState = {\r\
		Thumbstick2 = Vector2.new(),\r\
	}\r\
	local keyboardState = {\r\
		Left = 0,\r\
		Right = 0,\r\
		I = 0,\r\
		O = 0\r\
	}\r\
	local mouseState = {\r\
		Movement = Vector2.new(),\r\
		Wheel = 0, -- PointerAction\r\
		Pan = Vector2.new(), -- PointerAction\r\
		Pinch = 0, -- PointerAction\r\
	}\r\
	local touchState = {\r\
		Move = Vector2.new(),\r\
		Pinch = 0,\r\
	}\r\
	\r\
	local gamepadZoomPressBindable = Instance.new(\"BindableEvent\")\r\
	CameraInput.gamepadZoomPress = gamepadZoomPressBindable.Event\r\
\r\
	local gamepadResetBindable = VRService.VREnabled and Instance.new(\"BindableEvent\") or nil\r\
	if VRService.VREnabled then\r\
		CameraInput.gamepadReset = gamepadResetBindable.Event\r\
	end\r\
	\r\
	function CameraInput.getRotationActivated(): boolean\r\
		return panInputCount > 0 or gamepadState.Thumbstick2.Magnitude > 0\r\
	end\r\
	\r\
	function CameraInput.getRotation(disableKeyboardRotation: boolean?): Vector2\r\
		local inversionVector = Vector2.new(1, UserGameSettings:GetCameraYInvertValue())\r\
\r\
		-- keyboard input is non-coalesced, so must account for time delta\r\
		local kKeyboard = Vector2.new(keyboardState.Right - keyboardState.Left, 0)*worldDt\r\
		local kGamepad = gamepadState.Thumbstick2\r\
		local kMouse = mouseState.Movement\r\
		local kPointerAction = mouseState.Pan\r\
		local kTouch = adjustTouchPitchSensitivity(touchState.Move)\r\
\r\
		if disableKeyboardRotation then\r\
			kKeyboard = Vector2.new()\r\
		end\r\
\r\
		local result =\r\
			kKeyboard*ROTATION_SPEED_KEYS +\r\
			kGamepad*ROTATION_SPEED_GAMEPAD +\r\
			kMouse*ROTATION_SPEED_MOUSE +\r\
			kPointerAction*ROTATION_SPEED_POINTERACTION +\r\
			kTouch*ROTATION_SPEED_TOUCH\r\
\r\
		return result*inversionVector\r\
	end\r\
	\r\
	function CameraInput.getZoomDelta(): number\r\
		local kKeyboard = keyboardState.O - keyboardState.I\r\
		local kMouse = -mouseState.Wheel + mouseState.Pinch\r\
		local kTouch = -touchState.Pinch\r\
		return kKeyboard*ZOOM_SPEED_KEYS + kMouse*ZOOM_SPEED_MOUSE + kTouch*ZOOM_SPEED_TOUCH\r\
	end\r\
\r\
	do\r\
		local function thumbstick(action, state, input)\r\
			local position = input.Position\r\
			gamepadState[input.KeyCode.Name] = Vector2.new(thumbstickCurve(position.X), -thumbstickCurve(position.Y))\r\
			return Enum.ContextActionResult.Pass\r\
		end\r\
\r\
		local function mouseMovement(input)\r\
			local delta = input.Delta\r\
			mouseState.Movement = Vector2.new(delta.X, delta.Y)\r\
		end\r\
		\r\
		local function mouseWheel(action, state, input)\r\
			mouseState.Wheel = input.Position.Z\r\
			return Enum.ContextActionResult.Pass\r\
		end\r\
		\r\
		local function keypress(action, state, input)\r\
			keyboardState[input.KeyCode.Name] = state == Enum.UserInputState.Begin and 1 or 0\r\
		end\r\
		\r\
		local function gamepadZoomPress(action, state, input)\r\
			if state == Enum.UserInputState.Begin then\r\
				gamepadZoomPressBindable:Fire()\r\
			end\r\
		end\r\
\r\
		local function gamepadReset(action, state, input)\r\
			if state == Enum.UserInputState.Begin then\r\
				gamepadResetBindable:Fire()\r\
			end\r\
		end\r\
		\r\
		local function resetInputDevices()\r\
			for _, device in pairs({\r\
				gamepadState,\r\
				keyboardState,\r\
				mouseState,\r\
				touchState,\r\
			}) do\r\
				for k, v in pairs(device) do\r\
					if type(v) == \"boolean\" then\r\
						device[k] = false\r\
					else\r\
						device[k] *= 0 -- Mul by zero to preserve vector types\r\
					end\r\
				end\r\
			end\r\
		end\r\
\r\
		local touchBegan, touchChanged, touchEnded, resetTouchState do\r\
			-- Use TouchPan & TouchPinch when they work in the Studio emulator\r\
\r\
			local touches: {[InputObject]: boolean?} = {} -- {[InputObject] = sunk}\r\
			local dynamicThumbstickInput: InputObject? -- Special-cased \r\
			local lastPinchDiameter: number?\r\
\r\
			function touchBegan(input: InputObject, sunk: boolean)\r\
				assert(input.UserInputType == Enum.UserInputType.Touch)\r\
				assert(input.UserInputState == Enum.UserInputState.Begin)\r\
				\r\
				if dynamicThumbstickInput == nil and isInDynamicThumbstickArea(input.Position) and not sunk then\r\
					-- any finger down starting in the dynamic thumbstick area should always be\r\
					-- ignored for camera purposes. these must be handled specially from all other\r\
					-- inputs, as the DT does not sink inputs by itself\r\
					dynamicThumbstickInput = input\r\
					return\r\
				end\r\
				\r\
				if not sunk then\r\
					incPanInputCount()\r\
				end\r\
				\r\
				-- register the finger\r\
				touches[input] = sunk\r\
			end\r\
\r\
			function touchEnded(input: InputObject, sunk: boolean)\r\
				assert(input.UserInputType == Enum.UserInputType.Touch)\r\
				assert(input.UserInputState == Enum.UserInputState.End)\r\
				\r\
				-- reset the DT input\r\
				if input == dynamicThumbstickInput then\r\
					dynamicThumbstickInput = nil\r\
				end\r\
				\r\
				-- reset pinch state if one unsunk finger lifts\r\
				if touches[input] == false then\r\
					lastPinchDiameter = nil\r\
					decPanInputCount()\r\
				end\r\
				\r\
				-- unregister input\r\
				touches[input] = nil\r\
			end\r\
\r\
			function touchChanged(input, sunk)\r\
				assert(input.UserInputType == Enum.UserInputType.Touch)\r\
				assert(input.UserInputState == Enum.UserInputState.Change)\r\
				\r\
				-- ignore movement from the DT finger\r\
				if input == dynamicThumbstickInput then\r\
					return\r\
				end\r\
				\r\
				-- fixup unknown touches\r\
				if touches[input] == nil then\r\
					touches[input] = sunk\r\
				end\r\
				\r\
				-- collect unsunk touches\r\
				local unsunkTouches = {}\r\
				for touch, sunk in pairs(touches) do\r\
					if not sunk then\r\
						table.insert(unsunkTouches, touch)\r\
					end\r\
				end\r\
				\r\
				-- 1 finger: pan\r\
				if #unsunkTouches == 1 then\r\
					if touches[input] == false then\r\
						local delta = input.Delta\r\
						touchState.Move += Vector2.new(delta.X, delta.Y) -- total touch pan movement (reset at end of frame)\r\
					end\r\
				end\r\
				\r\
				-- 2 fingers: pinch\r\
				if #unsunkTouches == 2 then\r\
					local pinchDiameter = (unsunkTouches[1].Position - unsunkTouches[2].Position).Magnitude\r\
					\r\
					if lastPinchDiameter then\r\
						touchState.Pinch += pinchDiameter - lastPinchDiameter\r\
					end\r\
					\r\
					lastPinchDiameter = pinchDiameter\r\
				else\r\
					lastPinchDiameter = nil\r\
				end\r\
			end\r\
\r\
			function resetTouchState()\r\
				touches = {}\r\
				dynamicThumbstickInput = nil\r\
				lastPinchDiameter = nil\r\
				if FFlagUserResetTouchStateOnMenuOpen then\r\
					resetPanInputCount()\r\
				end\r\
			end\r\
		end\r\
\r\
		local function pointerAction(wheel, pan, pinch, gpe)\r\
			if not gpe then\r\
				mouseState.Wheel = wheel\r\
				mouseState.Pan = pan\r\
				mouseState.Pinch = -pinch\r\
			end\r\
		end\r\
\r\
		local function inputBegan(input, sunk)\r\
			if input.UserInputType == Enum.UserInputType.Touch then\r\
				touchBegan(input, sunk)\r\
\r\
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 and not sunk then\r\
				incPanInputCount()\r\
			end\r\
		end\r\
\r\
		local function inputChanged(input, sunk)\r\
			if input.UserInputType == Enum.UserInputType.Touch then\r\
				touchChanged(input, sunk)\r\
\r\
			elseif input.UserInputType == Enum.UserInputType.MouseMovement then\r\
				mouseMovement(input)\r\
			end\r\
		end\r\
\r\
		local function inputEnded(input, sunk)\r\
			if input.UserInputType == Enum.UserInputType.Touch then\r\
				touchEnded(input, sunk)\r\
\r\
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 then\r\
				decPanInputCount()\r\
			end\r\
		end\r\
\r\
		local inputEnabled = false\r\
\r\
		function CameraInput.setInputEnabled(_inputEnabled)\r\
			if inputEnabled == _inputEnabled then\r\
				return\r\
			end\r\
			inputEnabled = _inputEnabled\r\
\r\
			resetInputDevices()\r\
			resetTouchState()\r\
\r\
			if inputEnabled then -- enable\r\
				ContextActionService:BindActionAtPriority(\r\
					\"RbxCameraThumbstick\",\r\
					thumbstick,\r\
					false,\r\
					CAMERA_INPUT_PRIORITY,\r\
					Enum.KeyCode.Thumbstick2\r\
				)\r\
\r\
				ContextActionService:BindActionAtPriority(\r\
					\"RbxCameraKeypress\",\r\
					keypress,\r\
					false,\r\
					CAMERA_INPUT_PRIORITY,\r\
					Enum.KeyCode.Left,\r\
					Enum.KeyCode.Right,\r\
					Enum.KeyCode.I,\r\
					Enum.KeyCode.O\r\
				)\r\
\r\
				if VRService.VREnabled then\r\
					ContextActionService:BindAction(\r\
						\"RbxCameraGamepadReset\",\r\
						gamepadReset,\r\
						false,\r\
						Enum.KeyCode.ButtonL3\r\
					)\r\
				end\r\
				\r\
				ContextActionService:BindAction(\r\
					\"RbxCameraGamepadZoom\",\r\
					gamepadZoomPress,\r\
					false,\r\
					Enum.KeyCode.ButtonR3\r\
				)\r\
				\r\
				table.insert(connectionList, UserInputService.InputBegan:Connect(inputBegan))\r\
				table.insert(connectionList, UserInputService.InputChanged:Connect(inputChanged))\r\
				table.insert(connectionList, UserInputService.InputEnded:Connect(inputEnded))\r\
				table.insert(connectionList, UserInputService.PointerAction:Connect(pointerAction))\r\
				if FFlagUserResetTouchStateOnMenuOpen then\r\
					local GuiService = game:GetService(\"GuiService\")\r\
					table.insert(connectionList, GuiService.MenuOpened:connect(resetTouchState))\r\
				end\r\
\r\
			else -- disable\r\
				ContextActionService:UnbindAction(\"RbxCameraThumbstick\")\r\
				ContextActionService:UnbindAction(\"RbxCameraMouseMove\")\r\
				ContextActionService:UnbindAction(\"RbxCameraMouseWheel\")\r\
				ContextActionService:UnbindAction(\"RbxCameraKeypress\")\r\
\r\
				ContextActionService:UnbindAction(\"RbxCameraGamepadZoom\")\r\
				if VRService.VREnabled then\r\
					ContextActionService:UnbindAction(\"RbxCameraGamepadReset\")\r\
				end \r\
\r\
				for _, conn in pairs(connectionList) do\r\
					conn:Disconnect()\r\
				end\r\
				connectionList = {}\r\
			end\r\
		end\r\
\r\
		function CameraInput.getInputEnabled()\r\
			return inputEnabled\r\
		end\r\
		\r\
		function CameraInput.resetInputForFrameEnd()\r\
			mouseState.Movement = Vector2.new()\r\
			touchState.Move = Vector2.new()\r\
			touchState.Pinch = 0\r\
\r\
			mouseState.Wheel = 0 -- PointerAction\r\
			mouseState.Pan = Vector2.new() -- PointerAction\r\
			mouseState.Pinch = 0 -- PointerAction\r\
		end\r\
\r\
		UserInputService.WindowFocused:Connect(resetInputDevices)\r\
		UserInputService.WindowFocusReleased:Connect(resetInputDevices)\r\
	end\r\
end\r\
\r\
-- Toggle pan\r\
do\r\
	local holdPan = false\r\
	local togglePan = false\r\
	local lastRmbDown = 0 -- tick() timestamp of the last right mouse button down event\r\
	\r\
	function CameraInput.getHoldPan(): boolean\r\
		return holdPan\r\
	end\r\
	\r\
	function CameraInput.getTogglePan(): boolean\r\
		return togglePan\r\
	end\r\
	\r\
	function CameraInput.getPanning(): boolean\r\
		return togglePan or holdPan\r\
	end\r\
	\r\
	function CameraInput.setTogglePan(value: boolean)\r\
		togglePan = value\r\
	end\r\
	\r\
	local cameraToggleInputEnabled = false\r\
	local rmbDownConnection\r\
	local rmbUpConnection\r\
	\r\
	function CameraInput.enableCameraToggleInput()\r\
		if cameraToggleInputEnabled then\r\
			return\r\
		end\r\
		cameraToggleInputEnabled = true\r\
	\r\
		holdPan = false\r\
		togglePan = false\r\
	\r\
		if rmbDownConnection then\r\
			rmbDownConnection:Disconnect()\r\
		end\r\
	\r\
		if rmbUpConnection then\r\
			rmbUpConnection:Disconnect()\r\
		end\r\
	\r\
		rmbDownConnection = rmbDown:Connect(function()\r\
			holdPan = true\r\
			lastRmbDown = tick()\r\
		end)\r\
	\r\
		rmbUpConnection = rmbUp:Connect(function()\r\
			holdPan = false\r\
			if tick() - lastRmbDown < MB_TAP_LENGTH and (togglePan or UserInputService:GetMouseDelta().Magnitude < 2) then\r\
				togglePan = not togglePan\r\
			end\r\
		end)\r\
	end\r\
	\r\
	function CameraInput.disableCameraToggleInput()\r\
		if not cameraToggleInputEnabled then\r\
			return\r\
		end\r\
		cameraToggleInputEnabled = false\r\
	\r\
		if rmbDownConnection then\r\
			rmbDownConnection:Disconnect()\r\
			rmbDownConnection = nil\r\
		end\r\
		\r\
		if rmbUpConnection then\r\
			rmbUpConnection:Disconnect()\r\
			rmbUpConnection = nil\r\
		end\r\
	end\r\
end\r\
\r\
return CameraInput" end)
I[275] = Instance.new("ModuleScript")
I[275].Name = "VRVehicleCamera"
set(I[275], "Source", "")
pcall(function() I[275].Source ..= "--!nonstrict\r\
--[[\r\
	VRVehicleCamera - Roblox VR vehicle camera control module\r\
	2021 Roblox VR\r\
--]]\r\
\r\
local FFlagUserVRVehicleCamera\r\
do\r\
	local success, result = pcall(function()\r\
		return UserSettings():IsUserFeatureEnabled(\"UserVRVehicleCamera2\")\r\
	end)\r\
	FFlagUserVRVehicleCamera = success and result\r\
end\r\
\r\
local EPSILON = 1e-3\r\
local MIN_ASSEMBLY_RADIUS = 5\r\
local PITCH_LIMIT = math.rad(80)\r\
local YAW_DEFAULT = math.rad(0)\r\
local ZOOM_MINIMUM = 0.5\r\
local ZOOM_SENSITIVITY_CURVATURE = 0.5\r\
local TP_FOLLOW_DIST = 200\r\
local TP_FOLLOW_ANGLE_DOT = 0.56\r\
-- assume an assembly radius of 10\r\
local DEFAULT_GAMEPAD_ZOOM_LEVELS = {0, 30}\r\
\r\
local UserGameSettings = UserSettings():GetService(\"UserGameSettings\")\r\
\r\
local VRBaseCamera = require(script.Parent:WaitForChild(\"VRBaseCamera\"))\r\
local CameraInput = require(script.Parent:WaitForChild(\"CameraInput\"))\r\
local CameraUtils = require(script.Parent:WaitForChild(\"CameraUtils\"))\r\
local VehicleCamera = require(script.Parent:WaitForChild(\"VehicleCamera\"))\r\
local VehicleCameraCore =  require(script.Parent.VehicleCamera:FindFirstChild(\"VehicleCameraCore\")) :: any\r\
local VehicleCameraConfig = require(script.Parent.VehicleCamera:FindFirstChild(\"VehicleCameraConfig\")) :: any\r\
local Players = game:GetService(\"Players\")\r\
local RunService = game:GetService(\"RunService\")\r\
local VRService = game:GetService(\"VRService\")\r\
\r\
local localPlayer = Players.LocalPlayer\r\
local Spring = CameraUtils.Spring\r\
local mapClamp = CameraUtils.mapClamp\r\
local sanitizeAngle = CameraUtils.sanitizeAngle\r\
\r\
local ZERO_VECTOR3 = Vector3.new(0,0,0)\r\
\r\
-- pitch-axis rotational velocity of a part with a given CFrame and total RotVelocity\r\
local function pitchVelocity(rotVel, cf)\r\
	return math.abs(cf.XVector:Dot(rotVel))\r\
end\r\
\r\
-- yaw-axis rotational velocity of a part with a given CFrame and total RotVelocity\r\
local function yawVelocity(rotVel, cf)\r\
	return math.abs(cf.YVector:Dot(rotVel))\r\
end\r\
\r\
local worldDt = 1/60\r\
local VRVehicleCamera = setmetatable({}, VRBaseCamera)\r\
VRVehicleCamera.__index = VRVehicleCamera\r\
\r\
function VRVehicleCamera.new()\r\
	local self = setmetatable(VRBaseCamera.new(), VRVehicleCamera)\r\
	self:Reset()\r\
\r\
	-- track physics solver time delta separately from the render loop to correctly synchronize time delta\r\
	RunService.Stepped:Connect(function(_, _worldDt)\r\
		worldDt = _worldDt\r\
	end)\r\
\r\
	return self\r\
end\r\
\r\
-- Reset member function is for initialization, not for camera snaps or transitions \r\
function VRVehicleCamera:Reset()\r\
	self.vehicleCameraCore = VehicleCameraCore.new(self:GetSubjectCFrame())\r\
	if FFlagUserVRVehicleCamera then\r\
		self.pitchSpring = Spring.new(0, 0)\r\
	else\r\
		self.pitchSpring = Spring.new(0, -math.rad(VehicleCameraConfig.pitchBaseAngle))\r\
	end\r\
	self.yawSpring = Spring.new(0, YAW_DEFAULT)\r\
\r\
	if FFlagUserVRVehicleCamera then\r\
		self.lastPanTick = 0\r\
		self.currentDriftAngle = 0\r\
		self.needsReset = true\r\
	end\r\
\r\
	local camera = workspace.CurrentCamera\r\
	local cameraSubject = camera and camera.CameraSubject\r\
\r\
	assert(camera, \"VRVehicleCamera initialization error\")\r\
	assert(cameraSubject)\r\
	assert(cameraSubject:IsA(\"VehicleSeat\"))\r\
\r\
	local assemblyParts = cameraSubject:GetConnectedParts(true) -- passing true to recursively get all assembly parts\r\
	local assemblyPosition, assemblyRadius = CameraUtils.getLooseBoundingSphere(assemblyParts)\r\
\r\
	-- limit min assembly radius to 5 to prevent extremely small zooms\r\
	assemblyRadius = math.max(assemblyRadius, MIN_ASSEMBLY_RADIUS)\r\
\r\
	self.assemblyRadius = assemblyRadius\r\
	self.assemblyOffset = cameraSubject.CFrame:Inverse()*assemblyPosition -- seat-space offset of the assembly bounding sphere center\r\
\r\
	-- scale zoom levels by car radius and headscale\r\
	self.gamepadZoomLevels = {}\r\
	for i, zoom in DEFAULT_GAMEPAD_ZOOM_LEVELS do\r\
		table.insert(self.gamepadZoomLevels, zoom * self.headScale * self.assemblyRadius / 10)\r\
	end\r\
	self.lastCameraFocus = nil\r\
	self:SetCameraToSubjectDistance(self.gamepadZoomLevels[#self.gamepadZoomLevels])\r\
end\r\
\r\
function VRVehicleCamera:_StepRotation(dt, vdotz): CFrame\r\
	local yawSpring = self.yawSpring\r\
	local pitchSpring = self.pitchSpring\r\
\r\
	local rotationInput = self:getRotation(dt)\r\
	local dYaw = -rotationInput\r\
\r\
	yawSpring.pos = sanitizeAngle(yawSpring.pos + dYaw)\r\
	pitchSpring.pos = sanitizeAngle(math.clamp(pitchSpring.pos, -PITCH_LIMIT, PITCH_LIMIT))\r\
\r\
	if CameraInput.getRotationActivated() then\r\
		self.lastPanTick = os.clock()\r\
	end\r\
\r\
	local pitchBaseAngle = 0\r\
	local pitchDeadzoneAngle = math.rad(VehicleCameraConfig.pitchDeadzoneAngle)\r\
\r\
	if os.clock() - self.lastPanTick > VehicleCameraConfig.autocorrectDelay then\r\
		-- adjust autocorrect response based on forward velocity\r\
		local autocorrectResponse = mapClamp(\r\
			vdotz,\r\
			VehicleCameraConfig.autocorrectMinCarSpeed,\r\
			VehicleCameraConfig.autocorrectMaxCarSpeed,\r\
			0,\r\
			VehicleCameraConfig.autocorrectResponse\r\
		)\r\
\r\
		yawSpring.freq = autocorrectResponse\r\
		pitchSpring.freq = autocorrectResponse\r\
\r\
		-- zero out response under a threshold\r\
		if yawSpring.freq < EPSILON then\r\
			yawSpring.vel = 0\r\
		end\r\
\r\
		if pitchSpring.freq < EPSILON then\r\
			pitchSpring.vel = 0\r\
		end\r\
\r\
		if math.abs(sanitizeAngle(pitchBaseAngle - pitchSpring.pos)) <= pitchDeadzoneAngle then\r\
			-- do nothing within the deadzone\r\
			pitchSpring.goal = pitchSpring.pos\r\
		else\r\
			pitchSpring.goal = pitchBaseAngle\r\
		end\r\
	else\r\
		yawSpring.freq = 0\r\
		yawSpring.vel = 0\r\
\r\
		pitchSpring.freq = 0\r\
		pitchSpring.vel = 0\r\
\r\
		pitchSpring.goal = pitchBaseAngle\r\
	end\r\
\r\
	return CFrame.fromEulerAnglesYXZ(\r\
		pitchSpring:step(dt),\r\
		yawSpring:step(dt),\r\
		0\r\
	)\r\
end\r\
\r\
-- offset from the subject which describes where on the vehicle should be focused. This is not the offset of the camera\r\
-- from the vehicle subject position.\r\
function VRVehicleCamera:_GetThirdPersonLocalOffset()\r\
	return self.assemblyOffset + Vector3.new(0, self.assemblyRadius*VehicleCameraConfig.verticalCenterOffset, 0)\r\
end\r\
\r\
function VRVehicleCamera:_GetFirstPersonLocalOffset(subjectCFrame: CFrame)\r\
	local character = localPlayer.Character\r\
\r\
	if character and character.Parent then\r\
		local head = character:FindFirstChild(\"Head\")\r\
\r\
		if head and head:IsA(\"BasePart\") then\r\
			return subjectCFrame:Inverse() * head.Position\r\
		end\r\
	end\r\
\r\
	return self:_GetThirdPersonLocalOffset()\r\
end\r\
\r\
function VRVehicleCamera:Update()\r\
\r\
	if FFlagUserVRVehicleCamera then\r\
		local dt = worldDt\r\
		worldDt = 0\r\
\r\
		-- update fade from black\r\
		self:UpdateFadeFromBlack(dt)\r\
		self:UpdateEdgeBlur(localPlayer, dt)\r\
\r\
		local camera, focus\r\
		if VRService.ThirdPersonFollowCamEnabled then\r\
			camera, focus = self:UpdateStepRotation(dt)\r\
		else\r\
			camera, focus = self:UpdateComfortCamera(dt)\r\
		end\r\
\r\
		return camera, focus\r\
	else\r\
		return self:UpdateComfortCamera()\r\
	end\r\
end\r\
\r\
function VRVehicleCamera:addDrift(currentCamera, focus)\r\
	local function NormalizeAngle(angle): number\r\
		angle = (angle + math.pi*4) % (math.pi*2)\r\
		if angle > math.pi then\r\
			angle = angle - math.pi*2\r\
		end\r\
		return angle\r\
	end\r\
\r\
\r\
	local camera = workspace.CurrentCamera\r\
\r\
	local zoom = self:GetCameraToSubjectDistance()\r\
	local subjectVel: Vector3 = self:GetSubjectVelocity()\r\
	local subjectCFrame: CFrame = self:GetSubjectCFrame()\r\
	local controlModule = require(localPlayer:WaitForChild(\"PlayerScripts\").PlayerModule:WaitForChild(\"ControlModule\"))\r\
\r\
	-- while moving, slowly adjust camera so the avatar is in front of your head\r\
	if subjectVel.Magnitude > 0.1 then -- is the subject moving?\r\
\r\
		local headOffset = VRService:GetUserCFrame(Enum.UserCFrame.Head)\r\
		--local headOffset = controlModule:GetEstimatedVRTorsoFrame()\r\
\r\
		-- account for headscale\r\
		headOffset = headOffset.Rotation + headOffset.Position * camera.HeadScale\r\
		local headCframe = camera.CFrame * headOffset\r\
\r\
		local _, headAngle, _ = headCframe:ToEulerAnglesYXZ()\r\
		local _, carAngle, _ = subjectCFrame:ToEulerAnglesYXZ()\r\
		local headAngleRelativeToCurrentAngle = NormalizeAngle(headAngle - self.currentDriftAngle)\r\
        local carAngleRelativeToCurrentAngle = NormalizeAngle(carAngle - self.currentDriftAngle)\r\
\r\
        local minimumValidAngle = math.min(carAngleRelativeToCurrentAngle, headAngleRelativeToCurrentAngle)\r\
        local maximumValidAngle = math.max(carAngleRelativeToCurrentAngle, headAngleRelativeToCurrentAngle)\r\
\r\
        local relativeAngleToUse = 0\r\
        if minimumValidAngle > 0 then\r\
            relativeAngleToUse = minimumValidAngle\r\
        elseif maximumValidAngle < 0 then\r\
            relativeAngleToUse = maximumValidAngle\r\
        end\r\
\r\
        self.currentDriftAngle = relativeAngleToUse + self.currentDriftAngle\r\
		local angleCFrame = CFrame.fromEulerAnglesYXZ(0, self.currentDriftAngle, 0)\r\
		local angleLook = angleCFrame.LookVector\r\
\r\
		local headVectorDirection = Vector3.new(angleLook.X, 0, angleLook.Z).Unit * zoom\r\
		local goalHeadPosition = focus.Position - headVectorDirection\r\
		\r\
		-- place the camera at currentposition + difference between goalHead and currentHead \r\
		local moveGoalCameraCFrame = CFrame.new(camera.CFrame.Position + goalHeadPosition - headCframe.Position) * camera.CFrame.Rotation \r\
\r\
		currentCamera = currentCamera:Lerp(moveGoalCameraCFrame, 0.01)\r\
	end\r\
\r\
	return currentCamera, focus\r\
end\r\
\r\
function VRVehicleCamera:UpdateRotationCamera(dt)\r\
	local camera = workspace.CurrentCamera\r\
	local cameraSubject = camera and camera.CameraSubject\r\
	local vehicleCameraCore = self.vehicleCameraCore\r\
\r\
	assert(camera)\r\
	assert(cameraSubject)\r\
	assert(cameraSubject:IsA(\"VehicleSeat\"))\r\
\r\
	-- consume the physics solver time delta to account for mismatched physics/render cycles\r\
	-- get subject info\r\
	local subjectCFrame: CFrame = self:GetSubjectCFrame()\r\
	local subjectVel: Vector3 = self:GetSubjectVelocity()\r\
	local subjectRotVel = self:GetSubjectRotVelocity()\r\
\r\
	-- measure the local-to-world-space forward velocity of the vehicle\r\
	local vDotZ = math.abs(subjectVel:Dot(subjectCFrame.ZVector))\r\
	local yawVel = yawVelocity(subjectRotVel, subjectCFrame)\r\
	local pitchVel = pitchVelocity(subjectRotVel, subjectCFrame)\r\
\r\
	local zoom = self:GetCameraToSubjectDistance()\r\
\r\
	-- mix third and first person offsets in local space\r\
	local firstPerson = mapClamp(zoom, ZOOM_MINIMUM, self.assemblyRadius, 1, 0)\r\
\r\
	local tpOffset = self:_GetThirdPersonLocalOffset()\r\
	local fpOffset = self:_GetFirstPersonLocalOffset(subjectCFrame)\r\
	local localOffset = tpOffset:Lerp(fpOffset, firstPerson)\r\
\r\
	-- step core forward\r\
	vehicleCameraCore:setTransform(subjectCFrame)\r\
	local processedRotation = vehicleCameraCore:step(dt, pitchVel, yawVel, firstPerson)\r\
\r\
\r\
	local objectRotation = self:_StepRotation(dt, vDotZ)\r\
\r\
	local focus = self:GetVRFocus(subjectCFrame*localOffset, dt)*processedRotation*objectRotation\r\
	local cf = focus*CFrame.new(0, 0, zoom)\r\
\r\
	-- vignette\r\
	if subjectVel.Magnitude > 0.1 then\r\
		self:StartVREdgeBlur(localPlayer)\r\
	end\r\
\r\
	return cf, focus\r\
end\r\
\r\
function VRVehicleCamera:UpdateStepRotation(dt)\r\
	local cf, focus\r\
\r\
	local camera = workspace.CurrentCamera\r\
\r\
	-- get subject info\r\
	local lastSubjectCFrame = self.lastSubjectCFrame\r\
	local subjectCFrame: CFrame = self:GetSubjectCFrame()\r\
	local subjectVel: Vector3 = self:GetSubjectVelocity()\r\
\r\
	local zoom = self:GetCameraToSubjectDistance()\r\
\r\
	-- mix third and first person offsets in local space\r\
	local firstPerson = mapClamp(zoom, ZOOM_MINIMUM, self.assemblyRadius, 1, 0)\r\
\r\
	local tpOffset = self:_GetThirdPersonLocalOffset()\r\
	local fpOffset = self:_GetFirstPersonLocalOffset(subjectCFrame)\r\
	local localOffset = tpOffset:Lerp(fpOffset, firstPerson)\r\
	local offsetSubject = subjectCFrame * localOffset\r\
\r\
	focus = self:GetVRFocus(offsetSubject, dt)\r\
\r\
	-- maintain the offset of the camera from the subject (ignoring subject rotation)\r\
	cf = focus:ToWorldSpace(self:GetVRFocus(lastSubjectCFrame * localOffset, dt):ToObjectSpace(camera.CFrame))\r\
\r\
	cf, focus = self:addDrift(cf, focus)\r\
\r\
	local yawDelta = self:getRotation(dt)\r\
	if math.abs(yawDelta) > 0 then\r\
\r\
		local cameraOffset = focus:ToObjectSpace(cf)\r\
		local rotatedCamera = focus * CFrame.Angles(0, -yawDelta, 0)* cameraOffset\r\
\r\
		-- when using step rotation, the snapping should lock the VR player's head to the car's forward\r\
		if not UserGameSettings.VRSmoothRotationEnabled then\r\
			-- get the head's location in world space\r\
			local headOffset = VRService:GetUserCFrame(Enum.UserCFrame.Head)\r\
\r\
			-- account for headscale\r\
			headOffset = headOffset.Rotation + headOffset.Position * camera.HeadScale\r\
			local focusWithRotation = focus * subjectCFrame.Rotation\r\
\r\
			local headOffsetCurrent = focusWithRotation:ToObjectSpace(cf * headOffset) -- current offset without rotation applied\r\
			local currentVector = Vector3.new(headOffsetCurrent.X, 0, headOffsetCurrent.Z).Unit -- don't care about Y angle\r\
			local currentAngleFromBack = math.acos(currentVector:Dot(Vector3.new(0, 0, 1)))\r\
\r\
			local headOffsetRotated = focusWithRotation:ToObjectSpace(rotatedCamera * headOffset) -- where the head would be after rotation\r\
			local rotatedVector = Vector3.new(headOffsetRotated.X, 0, headOffsetRotated.Z).Unit -- don't care about Y angle\r\
			local rotatedAngleFromBack = math.acos(rotatedVector:Dot(Vector3.new(0, 0, 1)))\r\
\r\
			-- if the player is rotating towards the back of the car\r\
			if rotatedAngleFromBack < currentAngleFromBack then\r\
				if yawDelta < 0 then\r\
					currentAngleFromBack *= -1\r\
				end\r\
				rotatedCamera = focus * CFrame.Angles(0, -currentAngleFromBack, 0) * cameraOffset\r\
			end\r\
\r\
		end\r\
\r\
		cf = rotatedCamera\r\
	end\r\
\r\
	-- vignette\r\
	if subjectVel.Magnitude > 0.1 then\r\
		self:StartVREdgeBlur(localPlayer)\r\
	end\r\
\r\
	if self.needsReset then\r\
\r\
		self.needsReset = false\r\
		VRService:RecenterUserHeadCFrame()\r\
		self:StartFadeFromBlack()\r\
		self:ResetZoom()\r\
	end\r\
	\r\
	if self.recentered then\r\
		focus *= subjectCFrame.Rotation\r\
		cf = focus * CFrame.new(0, 0, zoom)\r\
\r\
		self.recentered = false\r\
	end\r\
\r\
	return cf, cf * CFrame.new(0, 0, -zoom)\r\
end\r\
\r\
function VRVehicleCamera:UpdateComfortCamera(dt)\r\
	local camera = workspace.CurrentCamera\r\
	local cameraSubject = camera and camera.CameraSubject\r\
	local vehicleCameraCore = self.vehicleCameraCore\r\
\r\
	assert(camera)\r\
	assert(cameraSubject)\r\
	assert(cameraSubject:IsA(\"VehicleSeat\"))\r\
\r\
	if not FFlagUserVRVehicleCamera then\r\
		-- consume the physics solver time delta to account for mismatched physics/render cycles\r\
		dt = worldDt\r\
		worldDt = 0\r\
	end\r\
\r\
	-- get subject info\r\
	local subjectCFrame: CFrame = self:GetSubjectCFrame()\r\
	local subjectVel: Vector3 = self:GetSubjectVelocity()\r\
	local subjectRotVel = self:GetSubjectRotVelocity()\r\
\r\
	-- measure the local-to-world-space forward velocity of the vehicle\r\
	local vDotZ = math.abs(subjectVel:Dot(subjectCFrame.ZVector))\r\
	local yawVel = yawVelocity(subjectRotVel, subjectCFrame)\r\
	local pitchVel = pitchVelocity(subjectRotVel, subjectCFrame)\r\
\r\
	-- step camera components forward\r\
	local zoom = self:StepZoom()\r\
\r\
	-- mix third and first person offsets in local space\r\
	local firstPerson = mapClamp(zoom, ZOOM_MINIMUM, self.assemblyRadius, 1, 0)\r\
\r\
	local tpOffset = self:_GetThirdPersonLocalOffset()\r\
	local fpOffset = self:_GetFirstPersonLocalOffset(subjectCFrame)\r\
	local localOffset = tpOffset:Lerp(fpOffset, firstPerson)\r\
\r\
	-- step core forward\r\
	vehicleCameraCore:setTransform(subjectCFrame)\r\
	local processedRotation = vehicleCameraCore:step(dt, pitchVel, yawVel, firstPerson)\r\
\r\
	-- end product of this function\r\
	local focus = nil\r\
	local cf = nil\r\
\r\
	if not FFlagUserVRVehicleCamera then\r\
		-- update fade from black\r\
		self:UpdateFadeFromBlack(dt)\r\
	end\r\
\r\
	if not self:IsInFirstPerson() then\r\
		-- third person comfort camera\r\
		focus = CFrame.new(subjectCFrame * localOffset) * processedRotation\r\
		cf = focus * CFrame.new(0, 0, zoom)\r\
\r\
		if not self.lastCameraFocus then\r\
			self.lastCameraFocus = focus\r\
			self.needsReset = true\r\
		end\r\
\r\
		local curCameraDir = focus.Position - camera.CFrame.Position\r\
		local curCameraDist = curCameraDir.magnitude\r\
		curCameraDir = curCameraDir.Unit\r\
		local cameraDot = curCameraDir:Dot(camera.CFrame.LookVector)\r\
		if cameraDot > TP_FOLLOW_ANGLE_DOT and curCameraDist < TP_FOLLOW_DIST and not self.needsReset then -- vehicle in view\r\
			-- keep old focus\r\
			focus = self.lastCameraFocus\r\
\r\
			-- new cf result\r\
			local cameraFocusP = focus.p\r\
			local cameraLookVector = self:GetCameraLookVector()\r\
			cameraLookVector = Vector3.new(cameraLookVector.X, 0, cameraLookVector.Z).Unit\r\
			local newLookVector = self:CalculateNewLookVectorFromArg(cameraLookVector, Vector2.new(0, 0))\r\
			cf = CFrame.new(cameraFocusP - (zoom * newLookVector), cameraFocusP)\r\
		else\r\
			-- new focus / teleport\r\
			self.lastCameraFocus = self:GetVRFocus(subjectCFrame.Position, dt)\r\
			self.needsReset = false\r\
			self:StartFadeFromBlack()\r\
			self:ResetZoom()\r\
		end\r\
\r\
		if not FFlagUserVRVehicleCamera then\r\
			self:UpdateEdgeBlur(localPlayer, dt)\r\
		end\r\
\r\
	else\r\
		-- first person in vehicle : lock orientation for stable camera\r\
		local dir = Vector3.new(processedRotation.LookVector.X, 0, processedRotation.LookVector.Z).Unit\r\
		local planarRotation = CFrame.new(processedRotation.Position, dir)\r\
\r\
		-- this removes the pitch to reduce motion sickness\r\
		focus = CFrame.new(subjectCFrame * localOffset) * planarRotation\r\
		cf = focus * CFrame.new(0, 0, zoom)\r\
\r\
		if FFlagUserVRVehicleCamera then\r\
			if subjectVel.Magnitude > 0.1 then\r\
				self:StartVREdgeBlur(localPlayer)\r\
			end\r\
		else\r\
				self:StartVREdgeBlur(localPlayer)\r\
		end\r\
	end\r\
\r\
	return cf, focus\r\
end\r\
\r\
return VRVehicleCamera\r\
" end)
I[276] = Instance.new("ModuleScript")
I[276].Name = "CameraUI"
set(I[276], "Source", "")
pcall(function() I[276].Source ..= "--!nonstrict\r\
local StarterGui = game:GetService(\"StarterGui\")\r\
\r\
local initialized = false\r\
\r\
local CameraUI: any = {}\r\
\r\
do\r\
	-- Instantaneously disable the toast or enable for opening later on. Used when switching camera modes.\r\
	function CameraUI.setCameraModeToastEnabled(enabled: boolean)\r\
		if not enabled and not initialized then\r\
			return\r\
		end\r\
\r\
		if not initialized then\r\
			initialized = true\r\
		end\r\
		\r\
		if not enabled then\r\
			CameraUI.setCameraModeToastOpen(false)\r\
		end\r\
	end\r\
\r\
	function CameraUI.setCameraModeToastOpen(open: boolean)\r\
		assert(initialized)\r\
\r\
		if open then\r\
			StarterGui:SetCore(\"SendNotification\", {\r\
				Title = \"Camera Control Enabled\",\r\
				Text = \"Right click to toggle\",\r\
				Duration = 3,\r\
			})\r\
		end\r\
	end\r\
end\r\
\r\
return CameraUI\r\
" end)
I[277] = Instance.new("Part")
I[277].Name = "Torso"
set(I[277], "BrickColor", BrickColor.new(199))
set(I[277], "CFrame", CFrame.new(-84.09099, 3.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[277], "Color", Color3.new(0.3882353, 0.37254903, 0.38431373))
set(I[277], "EnableFluidForces", false)
set(I[277], "LeftSurface", Enum.SurfaceType.Weld)
set(I[277], "RightSurface", Enum.SurfaceType.Weld)
set(I[277], "Size", Vector3.new(2, 2, 1))
I[278] = Instance.new("Attachment")
I[278].Name = "WaistCenterAttachment"
set(I[278], "CFrame", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[278], "Position", Vector3.new(0, -1, 0))
set(I[278], "WorldCFrame", CFrame.new(-84.09099, 2.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[278], "WorldPosition", Vector3.new(-84.09099, 2.546466, -22.171576))
I[279] = Instance.new("Attachment")
I[279].Name = "WaistFrontAttachment"
set(I[279], "CFrame", CFrame.new(0, -1, -0.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[279], "Position", Vector3.new(0, -1, -0.5))
set(I[279], "WorldCFrame", CFrame.new(-84.09099, 2.546466, -22.671576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[279], "WorldPosition", Vector3.new(-84.09099, 2.546466, -22.671576))
I[280] = Instance.new("Motor6D")
I[280].Name = "Right Shoulder"
set(I[280], "MaxVelocity", 0.1)
set(I[280], "C0", CFrame.new(1, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0))
set(I[280], "C1", CFrame.new(-0.5, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0))
I[281] = Instance.new("Motor6D")
I[281].Name = "Right Hip"
set(I[281], "MaxVelocity", 0.1)
set(I[281], "C0", CFrame.new(1, -1, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0))
set(I[281], "C1", CFrame.new(0.5, 1, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0))
I[282] = Instance.new("Attachment")
I[282].Name = "WaistBackAttachment"
set(I[282], "CFrame", CFrame.new(0, -1, 0.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[282], "Position", Vector3.new(0, -1, 0.5))
set(I[282], "WorldCFrame", CFrame.new(-84.09099, 2.546466, -21.671576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[282], "WorldPosition", Vector3.new(-84.09099, 2.546466, -21.671576))
I[283] = Instance.new("Attachment")
I[283].Name = "RightCollarAttachment"
set(I[283], "CFrame", CFrame.new(1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[283], "Position", Vector3.new(1, 1, 0))
set(I[283], "WorldCFrame", CFrame.new(-83.09099, 4.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[283], "WorldPosition", Vector3.new(-83.09099, 4.546466, -22.171576))
I[284] = Instance.new("Attachment")
I[284].Name = "NeckAttachment"
set(I[284], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[284], "Position", Vector3.new(0, 1, 0))
set(I[284], "WorldCFrame", CFrame.new(-84.09099, 4.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[284], "WorldPosition", Vector3.new(-84.09099, 4.546466, -22.171576))
I[285] = Instance.new("Motor6D")
I[285].Name = "Left Hip"
set(I[285], "MaxVelocity", 0.1)
set(I[285], "C0", CFrame.new(-1, -1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0))
set(I[285], "C1", CFrame.new(-0.5, 1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0))
I[286] = Instance.new("Attachment")
I[286].Name = "LeftCollarAttachment"
set(I[286], "CFrame", CFrame.new(-1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[286], "Position", Vector3.new(-1, 1, 0))
set(I[286], "WorldCFrame", CFrame.new(-85.09099, 4.546466, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[286], "WorldPosition", Vector3.new(-85.09099, 4.546466, -22.171576))
I[287] = Instance.new("Motor6D")
I[287].Name = "Neck"
set(I[287], "MaxVelocity", 0.1)
set(I[287], "C0", CFrame.new(0, 1, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0))
set(I[287], "C1", CFrame.new(0, -0.5, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0))
I[288] = Instance.new("Attachment")
I[288].Name = "BodyFrontAttachment"
set(I[288], "CFrame", CFrame.new(0, 0, -0.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[288], "Position", Vector3.new(0, 0, -0.5))
set(I[288], "WorldCFrame", CFrame.new(-84.09099, 3.546466, -22.671576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[288], "WorldPosition", Vector3.new(-84.09099, 3.546466, -22.671576))
I[289] = Instance.new("Attachment")
I[289].Name = "BodyBackAttachment"
set(I[289], "CFrame", CFrame.new(0, 0, 0.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[289], "Position", Vector3.new(0, 0, 0.5))
set(I[289], "WorldCFrame", CFrame.new(-84.09099, 3.546466, -21.671576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[289], "WorldPosition", Vector3.new(-84.09099, 3.546466, -21.671576))
I[290] = Instance.new("Motor6D")
I[290].Name = "Left Shoulder"
set(I[290], "MaxVelocity", 0.1)
set(I[290], "C0", CFrame.new(-1, 0.5, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0))
set(I[290], "C1", CFrame.new(0.5, 0.5, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0))
I[291] = Instance.new("Part")
I[291].Name = "Left Leg"
set(I[291], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[291], "CFrame", CFrame.new(-84.59099, 1.5464661, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[291], "CanCollide", false)
set(I[291], "EnableFluidForces", false)
set(I[291], "Size", Vector3.new(1, 2, 1))
I[292] = Instance.new("Attachment")
I[292].Name = "LeftFootAttachment"
set(I[292], "CFrame", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[292], "Position", Vector3.new(0, -1, 0))
set(I[292], "WorldCFrame", CFrame.new(-84.59099, 0.5464661, -22.171576, 1, 0, 0, 0, 1, 0, 0, 0, 1))
set(I[292], "WorldPosition", Vector3.new(-84.59099, 0.5464661, -22.171576))
I[293] = Instance.new("Tool")
I[293].Name = "M/75"
set(I[293], "CanBeDropped", false)
set(I[293], "Grip", CFrame.new(-0.38691354, 0.39765084, 0.14681983, 0.0013617387, 0.17217033, 0.9850663, 0.99996877, -0.007906371, -4.604226e-07, 0.0077882204, 0.9850355, -0.17217572))
set(I[293], "GripForward", Vector3.new(-0.9850663, 4.604226e-07, 0.17217572))
set(I[293], "GripPos", Vector3.new(-0.38691354, 0.39765084, 0.14681983))
set(I[293], "GripRight", Vector3.new(0.0013617387, 0.99996877, 0.0077882204))
set(I[293], "GripUp", Vector3.new(0.17217033, -0.007906371, 0.9850355))
set(I[293], "WorldPivot", CFrame.new(-83.22098, 7.004064, -22.356638, 1, 1.9041912e-07, -5.7127124e-07, -5.7127124e-07, -1.651877e-07, 1, -1.9041912e-07, -1, 1.651877e-07))
I[294] = Instance.new("Folder")
I[294].Name = "Animations"
I[295] = Instance.new("KeyframeSequence")
I[295].Name = "Kickback3"
set(I[295], "Loop", false)
I[296] = Instance.new("Keyframe")
I[296].Name = "Keyframe"
set(I[296], "Time", 0.05)
I[297] = Instance.new("Pose")
I[297].Name = "HumanoidRootPart"
set(I[297], "Weight", 0)
I[298] = Instance.new("Pose")
I[298].Name = "Torso"
set(I[298], "Weight", 0)
I[299] = Instance.new("Pose")
I[299].Name = "Left Arm"
set(I[299], "CFrame", CFrame.new(-1.3534656, -0.51203406, -1.684131, -0.26129478, 0.8289183, -0.49459004, -0.5228014, -0.5522609, -0.64937395, -0.8114208, 0.08889438, 0.57766265))
I[300] = Instance.new("Pose")
I[300].Name = "Right Arm"
set(I[300], "CFrame", CFrame.new(-0.1906755, -0.82510793, -0.4096275, -0.27599037, -0.9583129, -0.07393102, 0.82850814, -0.27618766, 0.48712927, -0.4872411, 0.07319054, 0.8701949))
I[301] = Instance.new("Pose")
I[301].Name = "Handle"
set(I[301], "Weight", 0)
I[302] = Instance.new("Pose")
I[302].Name = "Bolt"
set(I[302], "CFrame", CFrame.new(0.3094278, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[303] = Instance.new("IntValue")
I[303].Name = "Null"
I[304] = Instance.new("IntValue")
I[304].Name = "Null"
I[305] = Instance.new("IntValue")
I[305].Name = "Null"
I[306] = Instance.new("Keyframe")
I[306].Name = "Keyframe"
set(I[306], "Time", 0.11666667)
I[307] = Instance.new("Pose")
I[307].Name = "HumanoidRootPart"
set(I[307], "Weight", 0)
I[308] = Instance.new("Pose")
I[308].Name = "Torso"
set(I[308], "Weight", 0)
I[309] = Instance.new("Pose")
I[309].Name = "Left Arm"
set(I[309], "CFrame", CFrame.new(-1.8381724, -0.73184574, -1.532933, -0.050543256, 0.94913214, -0.310795, -0.708336, -0.2534474, -0.65880543, -0.7040636, 0.18684915, 0.6851145))
I[310] = Instance.new("Pose")
I[310].Name = "Right Arm"
set(I[310], "CFrame", CFrame.new(0.2940097, -0.8251287, -0.40966827, -0.07793807, -0.99695134, -0.0037278906, 0.9407049, -0.07477819, 0.33088177, -0.33015174, 0.022281446, 0.9436648))
I[311] = Instance.new("IntValue")
I[311].Name = "Null"
I[312] = Instance.new("IntValue")
I[312].Name = "Null"
I[313] = Instance.new("Keyframe")
I[313].Name = "Keyframe"
set(I[313], "Time", 0.15)
I[314] = Instance.new("Pose")
I[314].Name = "HumanoidRootPart"
set(I[314], "Weight", 0)
I[315] = Instance.new("Pose")
I[315].Name = "Torso"
set(I[315], "Weight", 0)
I[316] = Instance.new("Pose")
I[316].Name = "Right Arm"
set(I[316], "CFrame", CFrame.new(0.13103288, -0.8251349, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[317] = Instance.new("Pose")
I[317].Name = "Left Arm"
set(I[317], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[318] = Instance.new("IntValue")
I[318].Name = "Null"
I[319] = Instance.new("IntValue")
I[319].Name = "Null"
I[320] = Instance.new("Keyframe")
I[320].Name = "Keyframe"
I[321] = Instance.new("Pose")
I[321].Name = "HumanoidRootPart"
set(I[321], "Weight", 0)
I[322] = Instance.new("IntValue")
I[322].Name = "Null"
I[323] = Instance.new("Pose")
I[323].Name = "Torso"
set(I[323], "Weight", 0)
I[324] = Instance.new("IntValue")
I[324].Name = "Null"
I[325] = Instance.new("Pose")
I[325].Name = "Right Arm"
set(I[325], "CFrame", CFrame.new(0.13103288, -0.8251349, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[326] = Instance.new("Pose")
I[326].Name = "Handle"
set(I[326], "Weight", 0)
I[327] = Instance.new("IntValue")
I[327].Name = "Null"
I[328] = Instance.new("Pose")
I[328].Name = "Bolt"
I[329] = Instance.new("Pose")
I[329].Name = "Left Arm"
set(I[329], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[330] = Instance.new("Keyframe")
I[330].Name = "Keyframe"
set(I[330], "Time", 0.18333334)
I[331] = Instance.new("Pose")
I[331].Name = "HumanoidRootPart"
set(I[331], "Weight", 0)
I[332] = Instance.new("IntValue")
I[332].Name = "Null"
I[333] = Instance.new("Pose")
I[333].Name = "Torso"
set(I[333], "Weight", 0)
I[334] = Instance.new("IntValue")
I[334].Name = "Null"
I[335] = Instance.new("Pose")
I[335].Name = "Left Arm"
set(I[335], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[336] = Instance.new("Pose")
I[336].Name = "Right Arm"
set(I[336], "CFrame", CFrame.new(0.13103288, -0.8251349, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[337] = Instance.new("KeyframeSequence")
I[337].Name = "Sprint"
I[338] = Instance.new("Keyframe")
I[338].Name = "Keyframe"
I[339] = Instance.new("Pose")
I[339].Name = "HumanoidRootPart"
set(I[339], "Weight", 0)
I[340] = Instance.new("IntValue")
I[340].Name = "Null"
I[341] = Instance.new("Pose")
I[341].Name = "Torso"
set(I[341], "Weight", 0)
I[342] = Instance.new("IntValue")
I[342].Name = "Null"
I[343] = Instance.new("Pose")
I[343].Name = "Left Arm"
set(I[343], "CFrame", CFrame.new(3.0741096e-05, -0.159347, 1.9609928e-05, 0.54771304, 0.72468543, 0.4181406, -0.47656786, 0.68099403, -0.55599487, -0.68767256, 0.10525329, 0.71835107))
I[344] = Instance.new("Pose")
I[344].Name = "Right Arm"
set(I[344], "CFrame", CFrame.new(0.46493608, -0.38037574, 0.41010028, -0.14223711, -0.26181185, 0.95458007, 0.8974152, 0.37278363, 0.23596232, -0.41762957, 0.8902173, 0.18193026))
I[345] = Instance.new("KeyframeSequence")
I[345].Name = "Reload"
set(I[345], "Loop", false)
I[346] = Instance.new("Keyframe")
I[346].Name = "Keyframe"
set(I[346], "Time", 1.0666667)
I[347] = Instance.new("Pose")
I[347].Name = "HumanoidRootPart"
set(I[347], "Weight", 0)
I[348] = Instance.new("IntValue")
I[348].Name = "Null"
I[349] = Instance.new("Pose")
I[349].Name = "Torso"
set(I[349], "Weight", 0)
I[350] = Instance.new("IntValue")
I[350].Name = "Null"
I[351] = Instance.new("Pose")
I[351].Name = "Right Arm"
set(I[351], "Weight", 0)
I[352] = Instance.new("IntValue")
I[352].Name = "Null"
I[353] = Instance.new("Pose")
I[353].Name = "Handle"
set(I[353], "Weight", 0)
I[354] = Instance.new("IntValue")
I[354].Name = "Null"
I[355] = Instance.new("Pose")
I[355].Name = "Mag"
I[356] = Instance.new("Pose")
I[356].Name = "Left Arm"
set(I[356], "CFrame", CFrame.new(-1.3756874, -1.1524806, -0.5890493, -0.26628104, 0.31939274, -0.9094409, -0.89833915, -0.4242431, 0.1140377, -0.3494012, 0.84735245, 0.39989093))
I[357] = Instance.new("Keyframe")
I[357].Name = "Keyframe"
set(I[357], "Time", 0.8666667)
I[358] = Instance.new("Pose")
I[358].Name = "HumanoidRootPart"
set(I[358], "Weight", 0)
I[359] = Instance.new("IntValue")
I[359].Name = "Null"
I[360] = Instance.new("Pose")
I[360].Name = "Torso"
set(I[360], "Weight", 0)
I[361] = Instance.new("IntValue")
I[361].Name = "Null"
I[362] = Instance.new("Pose")
I[362].Name = "Left Arm"
set(I[362], "CFrame", CFrame.new(-1.7133081, -1.7799966, -0.68697417, -0.42956218, 0.31939274, -0.8446683, -0.861857, -0.4242431, 0.27788544, -0.26959014, 0.84735245, 0.4575097))
I[363] = Instance.new("Pose")
I[363].Name = "Right Arm"
set(I[363], "Weight", 0)
I[364] = Instance.new("IntValue")
I[364].Name = "Null"
I[365] = Instance.new("Pose")
I[365].Name = "Handle"
set(I[365], "Weight", 0)
I[366] = Instance.new("IntValue")
I[366].Name = "Null"
I[367] = Instance.new("Pose")
I[367].Name = "Mag"
set(I[367], "CFrame", CFrame.new(-0.04504156, -0.5351766, 0.12521356, 0.9808207, 0.19491246, 0, -0.19491246, 0.98082066, -1.1129302e-07, -2.16924e-08, 1.0915849e-07, 1))
I[368] = Instance.new("Keyframe")
I[368].Name = "Keyframe"
set(I[368], "Time", 0.16666667)
I[369] = Instance.new("Pose")
I[369].Name = "HumanoidRootPart"
set(I[369], "Weight", 0)
I[370] = Instance.new("IntValue")
I[370].Name = "Null"
I[371] = Instance.new("Pose")
I[371].Name = "Torso"
set(I[371], "Weight", 0)
I[372] = Instance.new("IntValue")
I[372].Name = "Null"
I[373] = Instance.new("Pose")
I[373].Name = "Right Arm"
set(I[373], "CFrame", CFrame.new(0.60766804, -1.2405857, -0.24661888, -0.32678604, -0.9444067, -0.036152866, 0.8884787, -0.32002515, 0.3289219, -0.3222058, 0.07536603, 0.9436648))
I[374] = Instance.new("Pose")
I[374].Name = "Handle"
set(I[374], "Weight", 0)
I[375] = Instance.new("IntValue")
I[375].Name = "Null"
I[376] = Instance.new("Pose")
I[376].Name = "Mag"
I[377] = Instance.new("Pose")
I[377].Name = "Left Arm"
set(I[377], "CFrame", CFrame.new(-1.658119, -1.3473668, -0.5889999, -0.26628104, 0.31939274, -0.9094409, -0.89833915, -0.4242431, 0.1140377, -0.3494012, 0.84735245, 0.39989093))
I[378] = Instance.new("Keyframe")
I[378].Name = "Keyframe"
set(I[378], "Time", 0.51666665)
I[379] = Instance.new("Pose")
I[379].Name = "HumanoidRootPart"
set(I[379], "Weight", 0)
I[380] = Instance.new("Pose")
I[380].Name = "Torso"
set(I[380], "Weight", 0)
I[381] = Instance.new("Pose")
I[381].Name = "Right Arm"
set(I[381], "CFrame", CFrame.new(0.6076683, -1.2405857, -0.24661893, -0.3834604, -0.92129105, -0.06466137, 0.83924854, -0.3768254, 0.3920008, -0.38551277, 0.096049786, 0.9176896))
I[382] = Instance.new("IntValue")
I[382].Name = "Null"
I[383] = Instance.new("IntValue")
I[383].Name = "Null"
I[384] = Instance.new("Keyframe")
I[384].Name = "Keyframe"
I[385] = Instance.new("Pose")
I[385].Name = "HumanoidRootPart"
set(I[385], "Weight", 0)
I[386] = Instance.new("Pose")
I[386].Name = "Torso"
set(I[386], "Weight", 0)
I[387] = Instance.new("Pose")
I[387].Name = "Right Arm"
set(I[387], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[388] = Instance.new("Pose")
I[388].Name = "Handle"
set(I[388], "Weight", 0)
I[389] = Instance.new("IntValue")
I[389].Name = "Null"
I[390] = Instance.new("Pose")
I[390].Name = "Mag"
I[391] = Instance.new("Pose")
I[391].Name = "Left Arm"
set(I[391], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[392] = Instance.new("IntValue")
I[392].Name = "Null"
I[393] = Instance.new("IntValue")
I[393].Name = "Null"
I[394] = Instance.new("Keyframe")
I[394].Name = "Keyframe"
set(I[394], "Time", 0.73333335)
I[395] = Instance.new("Pose")
I[395].Name = "HumanoidRootPart"
set(I[395], "Weight", 0)
I[396] = Instance.new("Pose")
I[396].Name = "Torso"
set(I[396], "Weight", 0)
I[397] = Instance.new("Pose")
I[397].Name = "Left Arm"
set(I[397], "CFrame", CFrame.new(-0.97078496, -1.0410386, -0.36161482, -0.14795685, 0.8322714, -0.5342594, -0.9584244, -0.2539338, -0.13015464, -0.24399057, 0.49279, 0.8352405))
I[398] = Instance.new("IntValue")
I[398].Name = "Null"
I[399] = Instance.new("Pose")
I[399].Name = "Right Arm"
set(I[399], "Weight", 0)
I[400] = Instance.new("IntValue")
I[400].Name = "Null"
I[401] = Instance.new("Pose")
I[401].Name = "Handle"
set(I[401], "Weight", 0)
I[402] = Instance.new("IntValue")
I[402].Name = "Null"
I[403] = Instance.new("Pose")
I[403].Name = "Mag"
set(I[403], "CFrame", CFrame.new(-0.06105402, 0.09807996, 0.78144413, 0.9032557, -0.36874133, 0.21945189, 0.35511017, 0.92944807, 0.100115985, -0.24088603, -0.012500734, 0.970473))
I[404] = Instance.new("IntValue")
I[404].Name = "Null"
I[405] = Instance.new("Keyframe")
I[405].Name = "Keyframe"
set(I[405], "Time", 0.96666664)
I[406] = Instance.new("Pose")
I[406].Name = "HumanoidRootPart"
set(I[406], "Weight", 0)
I[407] = Instance.new("IntValue")
I[407].Name = "Null"
I[408] = Instance.new("Pose")
I[408].Name = "Torso"
set(I[408], "Weight", 0)
I[409] = Instance.new("IntValue")
I[409].Name = "Null"
I[410] = Instance.new("Pose")
I[410].Name = "Right Arm"
set(I[410], "Weight", 0)
I[411] = Instance.new("IntValue")
I[411].Name = "Null"
I[412] = Instance.new("Pose")
I[412].Name = "Handle"
set(I[412], "Weight", 0)
I[413] = Instance.new("IntValue")
I[413].Name = "Null"
I[414] = Instance.new("Pose")
I[414].Name = "Mag"
set(I[414], "CFrame", CFrame.new(-0.111138254, -0.17306903, 0, 0.93734896, 0.34839192, 0, -0.34839192, 0.93734896, 0, 0, 0, 1))
I[415] = Instance.new("Pose")
I[415].Name = "Left Arm"
set(I[415], "CFrame", CFrame.new(-1.7133174, -1.4440503, -0.6869619, -0.42956218, 0.31939274, -0.8446683, -0.861857, -0.4242431, 0.27788544, -0.26959014, 0.84735245, 0.4575097))
I[416] = Instance.new("Keyframe")
I[416].Name = "Keyframe"
set(I[416], "Time", 1.2)
I[417] = Instance.new("Pose")
I[417].Name = "HumanoidRootPart"
set(I[417], "Weight", 0)
I[418] = Instance.new("Pose")
I[418].Name = "Torso"
set(I[418], "Weight", 0)
I[419] = Instance.new("IntValue")
I[419].Name = "Null"
I[420] = Instance.new("Pose")
I[420].Name = "Right Arm"
set(I[420], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[421] = Instance.new("Pose")
I[421].Name = "Left Arm"
set(I[421], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[422] = Instance.new("IntValue")
I[422].Name = "Null"
I[423] = Instance.new("Keyframe")
I[423].Name = "Keyframe"
set(I[423], "Time", 0.48333332)
I[424] = Instance.new("Pose")
I[424].Name = "HumanoidRootPart"
set(I[424], "Weight", 0)
I[425] = Instance.new("Pose")
I[425].Name = "Torso"
set(I[425], "Weight", 0)
I[426] = Instance.new("Pose")
I[426].Name = "Left Arm"
set(I[426], "CFrame", CFrame.new(-0.97078496, -1.0410386, -0.36161482, -0.14795685, 0.8322714, -0.5342594, -0.9584244, -0.2539338, -0.13015464, -0.24399057, 0.49279, 0.8352405))
I[427] = Instance.new("Pose")
I[427].Name = "Right Arm"
set(I[427], "Weight", 0)
I[428] = Instance.new("Pose")
I[428].Name = "Handle"
set(I[428], "Weight", 0)
I[429] = Instance.new("Pose")
I[429].Name = "Mag"
set(I[429], "CFrame", CFrame.new(-0.06105402, 0.09807996, 0.78144413, 0.9032557, -0.36874133, 0.21945189, 0.35511017, 0.92944807, 0.100115985, -0.24088603, -0.012500734, 0.970473))
I[430] = Instance.new("IntValue")
I[430].Name = "Null"
I[431] = Instance.new("IntValue")
I[431].Name = "Null"
I[432] = Instance.new("IntValue")
I[432].Name = "Null"
I[433] = Instance.new("IntValue")
I[433].Name = "Null"
I[434] = Instance.new("Keyframe")
I[434].Name = "Keyframe"
set(I[434], "Time", 0.26666668)
I[435] = Instance.new("Pose")
I[435].Name = "HumanoidRootPart"
set(I[435], "Weight", 0)
I[436] = Instance.new("Pose")
I[436].Name = "Torso"
set(I[436], "Weight", 0)
I[437] = Instance.new("Pose")
I[437].Name = "Left Arm"
set(I[437], "CFrame", CFrame.new(-1.7133174, -1.4440503, -0.6869619, -0.42956218, 0.31939274, -0.8446683, -0.861857, -0.4242431, 0.27788544, -0.26959014, 0.84735245, 0.4575097))
I[438] = Instance.new("Pose")
I[438].Name = "Right Arm"
set(I[438], "Weight", 0)
I[439] = Instance.new("IntValue")
I[439].Name = "Null"
I[440] = Instance.new("Pose")
I[440].Name = "Handle"
set(I[440], "Weight", 0)
I[441] = Instance.new("Pose")
I[441].Name = "Mag"
set(I[441], "CFrame", CFrame.new(-0.111138254, -0.17306903, 0, 0.93734896, 0.34839192, 0, -0.34839192, 0.93734896, 0, 0, 0, 1))
I[442] = Instance.new("IntValue")
I[442].Name = "Null"
I[443] = Instance.new("IntValue")
I[443].Name = "Null"
I[444] = Instance.new("IntValue")
I[444].Name = "Null"
I[445] = Instance.new("Keyframe")
I[445].Name = "Keyframe"
set(I[445], "Time", 0.6)
I[446] = Instance.new("Pose")
I[446].Name = "HumanoidRootPart"
set(I[446], "Weight", 0)
I[447] = Instance.new("Pose")
I[447].Name = "Torso"
set(I[447], "Weight", 0)
I[448] = Instance.new("Pose")
I[448].Name = "Left Arm"
set(I[448], "CFrame", CFrame.new(-0.16165215, -1.0410533, 0.30765033, -0.14795685, 0.19553483, -0.96947145, -0.9584244, -0.2701844, 0.09177685, -0.24399057, 0.94274414, 0.22738096))
I[449] = Instance.new("Pose")
I[449].Name = "Right Arm"
set(I[449], "CFrame", CFrame.new(0.60766804, -1.2405857, -0.24661888, -0.32678604, -0.9444067, -0.036152866, 0.8884787, -0.32002515, 0.3289219, -0.3222058, 0.07536603, 0.9436648))
I[450] = Instance.new("Pose")
I[450].Name = "Handle"
set(I[450], "Weight", 0)
I[451] = Instance.new("Pose")
I[451].Name = "Mag"
set(I[451], "CFrame", CFrame.new(1.5851123, 0.588954, 0.64874876, 0.37623474, -0.3687414, -0.84998685, 0.16153465, 0.9294482, -0.33171237, 0.91233444, -0.012500703, 0.40925503))
I[452] = Instance.new("IntValue")
I[452].Name = "Null"
I[453] = Instance.new("IntValue")
I[453].Name = "Null"
I[454] = Instance.new("IntValue")
I[454].Name = "Null"
I[455] = Instance.new("Keyframe")
I[455].Name = "Keyframe"
set(I[455], "Time", 0.36666667)
I[456] = Instance.new("Pose")
I[456].Name = "HumanoidRootPart"
set(I[456], "Weight", 0)
I[457] = Instance.new("Pose")
I[457].Name = "Torso"
set(I[457], "Weight", 0)
I[458] = Instance.new("Pose")
I[458].Name = "Left Arm"
set(I[458], "CFrame", CFrame.new(-1.7133081, -1.7799966, -0.68697417, -0.42956218, 0.31939274, -0.8446683, -0.861857, -0.4242431, 0.27788544, -0.26959014, 0.84735245, 0.4575097))
I[459] = Instance.new("Pose")
I[459].Name = "Right Arm"
set(I[459], "CFrame", CFrame.new(0.60766804, -1.2405856, -0.24661885, -0.38718978, -0.92129105, -0.036152866, 0.8659175, -0.3768254, 0.3289219, -0.31665608, 0.096049786, 0.9436648))
I[460] = Instance.new("Pose")
I[460].Name = "Handle"
set(I[460], "Weight", 0)
I[461] = Instance.new("Pose")
I[461].Name = "Mag"
set(I[461], "CFrame", CFrame.new(-0.04504156, -0.5351766, 0.12521356, 0.9808207, 0.19491246, 0, -0.19491246, 0.98082066, -1.1129302e-07, -2.16924e-08, 1.0915849e-07, 1))
I[462] = Instance.new("IntValue")
I[462].Name = "Null"
I[463] = Instance.new("IntValue")
I[463].Name = "Null"
I[464] = Instance.new("IntValue")
I[464].Name = "Null"
I[465] = Instance.new("KeyframeSequence")
I[465].Name = "Idle"
I[466] = Instance.new("Keyframe")
I[466].Name = "Keyframe"
I[467] = Instance.new("Pose")
I[467].Name = "HumanoidRootPart"
set(I[467], "Weight", 0)
I[468] = Instance.new("Pose")
I[468].Name = "Torso"
set(I[468], "Weight", 0)
I[469] = Instance.new("Pose")
I[469].Name = "Right Arm"
set(I[469], "CFrame", CFrame.new(0.13103276, -0.82513475, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[470] = Instance.new("Pose")
I[470].Name = "Left Arm"
set(I[470], "CFrame", CFrame.new(-1.675046, -0.58712935, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[471] = Instance.new("IntValue")
I[471].Name = "Null"
I[472] = Instance.new("IntValue")
I[472].Name = "Null"
I[473] = Instance.new("KeyframeSequence")
I[473].Name = "Bolt"
set(I[473], "Loop", false)
I[474] = Instance.new("Keyframe")
I[474].Name = "Keyframe"
set(I[474], "Time", 0.26666668)
I[475] = Instance.new("Pose")
I[475].Name = "HumanoidRootPart"
set(I[475], "Weight", 0)
I[476] = Instance.new("Pose")
I[476].Name = "Torso"
set(I[476], "Weight", 0)
I[477] = Instance.new("Pose")
I[477].Name = "Right Arm"
set(I[477], "Weight", 0)
I[478] = Instance.new("Pose")
I[478].Name = "Handle"
set(I[478], "Weight", 0)
I[479] = Instance.new("Pose")
I[479].Name = "Charging Handle"
set(I[479], "CFrame", CFrame.new(0.50220764, -0.01345824, 0.06624024, 0.10031248, 9.3132224e-10, 0.994956, -1.84252e-07, 1, 1.7640431e-08, -0.9949561, -1.850922e-07, 0.100312494))
I[480] = Instance.new("Pose")
I[480].Name = "Bolt"
set(I[480], "CFrame", CFrame.new(0.40951574, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[481] = Instance.new("Pose")
I[481].Name = "Charging Tube"
set(I[481], "CFrame", CFrame.new(0.40951574, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[482] = Instance.new("IntValue")
I[482].Name = "Null"
I[483] = Instance.new("IntValue")
I[483].Name = "Null"
I[484] = Instance.new("IntValue")
I[484].Name = "Null"
I[485] = Instance.new("Pose")
I[485].Name = "Left Arm"
set(I[485], "CFrame", CFrame.new(-1.1880442, -0.5627079, -0.9359716, -0.10394839, 0.6771864, -0.728432, -0.4923468, -0.671401, -0.553909, -0.8641697, 0.30106327, 0.4032017))
I[486] = Instance.new("IntValue")
I[486].Name = "Null"
I[487] = Instance.new("Keyframe")
I[487].Name = "Keyframe"
set(I[487], "Time", 0.2)
I[488] = Instance.new("Pose")
I[488].Name = "HumanoidRootPart"
set(I[488], "Weight", 0)
I[489] = Instance.new("IntValue")
I[489].Name = "Null"
I[490] = Instance.new("Pose")
I[490].Name = "Torso"
set(I[490], "Weight", 0)
I[491] = Instance.new("IntValue")
I[491].Name = "Null"
I[492] = Instance.new("Pose")
I[492].Name = "Right Arm"
set(I[492], "Weight", 0)
I[493] = Instance.new("IntValue")
I[493].Name = "Null"
I[494] = Instance.new("Pose")
I[494].Name = "Handle"
set(I[494], "Weight", 0)
I[495] = Instance.new("IntValue")
I[495].Name = "Null"
I[496] = Instance.new("Pose")
I[496].Name = "Charging Handle"
set(I[496], "CFrame", CFrame.new(0.020587027, -0.013458243, 0.04744186, -0.07537538, 9.3132224e-10, 0.99715525, -1.8449545e-07, 1, -1.4880067e-08, -0.9971553, -1.850922e-07, -0.07537538))
I[497] = Instance.new("Pose")
I[497].Name = "Bolt"
I[498] = Instance.new("Pose")
I[498].Name = "Charging Tube"
I[499] = Instance.new("Pose")
I[499].Name = "Left Arm"
set(I[499], "CFrame", CFrame.new(-1.6750097, -0.3890603, -0.9359368, -0.10394839, 0.71394706, -0.69244087, -0.4923468, -0.6418608, -0.5878855, -0.8641697, 0.27981135, 0.41822997))
I[500] = Instance.new("Keyframe")
I[500].Name = "Keyframe"
set(I[500], "Time", 0.33333334)
I[501] = Instance.new("Pose")
I[501].Name = "HumanoidRootPart"
set(I[501], "Weight", 0)
I[502] = Instance.new("IntValue")
I[502].Name = "Null"
I[503] = Instance.new("Pose")
I[503].Name = "Torso"
set(I[503], "Weight", 0)
I[504] = Instance.new("IntValue")
I[504].Name = "Null"
I[505] = Instance.new("Pose")
I[505].Name = "Right Arm"
set(I[505], "Weight", 0)
I[506] = Instance.new("IntValue")
I[506].Name = "Null"
I[507] = Instance.new("Pose")
I[507].Name = "Handle"
set(I[507], "Weight", 0)
I[508] = Instance.new("IntValue")
I[508].Name = "Null"
I[509] = Instance.new("Pose")
I[509].Name = "Charging Tube"
I[510] = Instance.new("Pose")
I[510].Name = "Bolt"
I[511] = Instance.new("Pose")
I[511].Name = "Left Arm"
set(I[511], "CFrame", CFrame.new(-0.8190317, -0.562701, -0.48447168, -0.18123446, 0.8122375, -0.55445844, -0.44052726, -0.5711173, -0.6926475, -0.87925524, 0.11872248, 0.46131897))
I[512] = Instance.new("Keyframe")
I[512].Name = "Keyframe"
I[513] = Instance.new("Pose")
I[513].Name = "HumanoidRootPart"
set(I[513], "Weight", 0)
I[514] = Instance.new("IntValue")
I[514].Name = "Null"
I[515] = Instance.new("Pose")
I[515].Name = "Torso"
set(I[515], "Weight", 0)
I[516] = Instance.new("Pose")
I[516].Name = "Left Arm"
set(I[516], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[517] = Instance.new("IntValue")
I[517].Name = "Null"
I[518] = Instance.new("Pose")
I[518].Name = "Right Arm"
set(I[518], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[519] = Instance.new("Pose")
I[519].Name = "Handle"
set(I[519], "Weight", 0)
I[520] = Instance.new("Pose")
I[520].Name = "Charging Tube"
I[521] = Instance.new("Pose")
I[521].Name = "Bolt"
I[522] = Instance.new("Pose")
I[522].Name = "Charging Handle"
I[523] = Instance.new("IntValue")
I[523].Name = "Null"
I[524] = Instance.new("Keyframe")
I[524].Name = "Keyframe"
set(I[524], "Time", 0.5)
I[525] = Instance.new("Pose")
I[525].Name = "HumanoidRootPart"
set(I[525], "Weight", 0)
I[526] = Instance.new("IntValue")
I[526].Name = "Null"
I[527] = Instance.new("Pose")
I[527].Name = "Torso"
set(I[527], "Weight", 0)
I[528] = Instance.new("Pose")
I[528].Name = "Left Arm"
set(I[528], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[529] = Instance.new("Pose")
I[529].Name = "Right Arm"
set(I[529], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[530] = Instance.new("IntValue")
I[530].Name = "Null"
I[531] = Instance.new("Keyframe")
I[531].Name = "Keyframe"
set(I[531], "Time", 0.11666667)
I[532] = Instance.new("Pose")
I[532].Name = "HumanoidRootPart"
set(I[532], "Weight", 0)
I[533] = Instance.new("Pose")
I[533].Name = "Torso"
set(I[533], "Weight", 0)
I[534] = Instance.new("Pose")
I[534].Name = "Right Arm"
set(I[534], "CFrame", CFrame.new(0.13103276, -0.82513475, -0.4096879, -0.15947387, -0.9848155, 0.068605214, 0.94789267, -0.17216888, -0.26806232, 0.27580354, 0.022281446, 0.9609556))
I[535] = Instance.new("Pose")
I[535].Name = "Handle"
set(I[535], "Weight", 0)
I[536] = Instance.new("Pose")
I[536].Name = "Charging Handle"
I[537] = Instance.new("IntValue")
I[537].Name = "Null"
I[538] = Instance.new("IntValue")
I[538].Name = "Null"
I[539] = Instance.new("Pose")
I[539].Name = "Left Arm"
set(I[539], "CFrame", CFrame.new(-1.6750096, -0.38906053, -0.93593675, -0.036982894, 0.72052616, -0.69244087, -0.5500032, -0.59320074, -0.5878855, -0.8343433, 0.35910302, 0.41822997))
I[540] = Instance.new("IntValue")
I[540].Name = "Null"
I[541] = Instance.new("Keyframe")
I[541].Name = "Keyframe"
set(I[541], "Time", 0.35)
I[542] = Instance.new("Pose")
I[542].Name = "HumanoidRootPart"
set(I[542], "Weight", 0)
I[543] = Instance.new("IntValue")
I[543].Name = "Null"
I[544] = Instance.new("Pose")
I[544].Name = "Torso"
set(I[544], "Weight", 0)
I[545] = Instance.new("IntValue")
I[545].Name = "Null"
I[546] = Instance.new("Pose")
I[546].Name = "Right Arm"
set(I[546], "Weight", 0)
I[547] = Instance.new("IntValue")
I[547].Name = "Null"
I[548] = Instance.new("Pose")
I[548].Name = "Handle"
set(I[548], "Weight", 0)
I[549] = Instance.new("IntValue")
I[549].Name = "Null"
I[550] = Instance.new("Pose")
I[550].Name = "Charging Handle"
I[551] = Instance.new("KeyframeSequence")
I[551].Name = "AimShoot2"
set(I[551], "Loop", false)
I[552] = Instance.new("Keyframe")
I[552].Name = "Keyframe"
set(I[552], "Time", 0.11666667)
I[553] = Instance.new("Pose")
I[553].Name = "HumanoidRootPart"
set(I[553], "Weight", 0)
I[554] = Instance.new("IntValue")
I[554].Name = "Null"
I[555] = Instance.new("Pose")
I[555].Name = "Torso"
set(I[555], "Weight", 0)
I[556] = Instance.new("IntValue")
I[556].Name = "Null"
I[557] = Instance.new("Pose")
I[557].Name = "Head"
set(I[557], "CFrame", CFrame.new(0, 0, 0, 0.9878925, 0, -0.15513995, 0, 1, 0, 0.15513995, 0, 0.9878925))
I[558] = Instance.new("Keyframe")
I[558].Name = "Keyframe"
set(I[558], "Time", 0.1)
I[559] = Instance.new("Pose")
I[559].Name = "HumanoidRootPart"
set(I[559], "Weight", 0)
I[560] = Instance.new("Pose")
I[560].Name = "Torso"
set(I[560], "Weight", 0)
I[561] = Instance.new("Pose")
I[561].Name = "Right Arm"
set(I[561], "CFrame", CFrame.new(-0.11576718, -0.14123936, -0.8014766, -0.14741, -0.9884464, -0.03527142, 0.98809505, -0.14875767, 0.03923595, -0.044029444, -0.029067751, 0.9986072))
I[562] = Instance.new("Pose")
I[562].Name = "Left Arm"
set(I[562], "CFrame", CFrame.new(-1.4282751, -0.12856653, -1.2923448, -0.19794711, 0.8912211, -0.4080954, -0.8610278, -0.35706222, -0.36212963, -0.46845296, 0.27969897, 0.8380456))
I[563] = Instance.new("IntValue")
I[563].Name = "Null"
I[564] = Instance.new("IntValue")
I[564].Name = "Null"
I[565] = Instance.new("Keyframe")
I[565].Name = "Keyframe"
set(I[565], "Time", 0.15)
I[566] = Instance.new("Pose")
I[566].Name = "HumanoidRootPart"
set(I[566], "Weight", 0)
I[567] = Instance.new("Pose")
I[567].Name = "Torso"
set(I[567], "Weight", 0)
I[568] = Instance.new("Pose")
I[568].Name = "Right Arm"
set(I[568], "CFrame", CFrame.new(0.13103426, -0.14123726, -0.8014988, -0.16979858, -0.9848155, -0.036152866, 0.9844948, -0.17115389, 0.038425297, -0.044029444, -0.029067751, 0.9986072))
I[569] = Instance.new("Pose")
I[569].Name = "Left Arm"
set(I[569], "CFrame", CFrame.new(-1.6750541, 0.09676179, -1.2923193, -0.11975201, 0.91970825, -0.3738933, -0.875335, -0.2755091, -0.39734557, -0.46845296, 0.27969897, 0.8380456))
I[570] = Instance.new("IntValue")
I[570].Name = "Null"
I[571] = Instance.new("IntValue")
I[571].Name = "Null"
I[572] = Instance.new("Keyframe")
I[572].Name = "Keyframe"
set(I[572], "Time", 0.05)
I[573] = Instance.new("Pose")
I[573].Name = "HumanoidRootPart"
set(I[573], "Weight", 0)
I[574] = Instance.new("Pose")
I[574].Name = "Torso"
set(I[574], "Weight", 0)
I[575] = Instance.new("Pose")
I[575].Name = "Left Arm"
set(I[575], "CFrame", CFrame.new(-1.4282846, 0.0967983, -1.2923381, -0.35602412, 0.81349653, -0.4598589, -0.8743057, -0.4637056, -0.14341132, -0.32990366, 0.35099936, 0.876335))
I[576] = Instance.new("Pose")
I[576].Name = "Right Arm"
set(I[576], "CFrame", CFrame.new(-0.115744084, -0.14122641, -0.80151445, -0.32575113, -0.9448823, -0.032922097, 0.93900585, -0.31927222, -0.12780248, 0.110247284, -0.07254585, 0.991253))
I[577] = Instance.new("Pose")
I[577].Name = "Handle"
set(I[577], "Weight", 0)
I[578] = Instance.new("Pose")
I[578].Name = "Bolt"
set(I[578], "CFrame", CFrame.new(0.55717325, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[579] = Instance.new("IntValue")
I[579].Name = "Null"
I[580] = Instance.new("IntValue")
I[580].Name = "Null"
I[581] = Instance.new("IntValue")
I[581].Name = "Null"
I[582] = Instance.new("Keyframe")
I[582].Name = "Keyframe"
I[583] = Instance.new("Pose")
I[583].Name = "HumanoidRootPart"
set(I[583], "Weight", 0)
I[584] = Instance.new("Pose")
I[584].Name = "Torso"
set(I[584], "Weight", 0)
I[585] = Instance.new("Pose")
I[585].Name = "Left Arm"
set(I[585], "CFrame", CFrame.new(-1.6750541, 0.09676179, -1.2923193, -0.11975201, 0.91970825, -0.3738933, -0.875335, -0.2755091, -0.39734557, -0.46845296, 0.27969897, 0.8380456))
I[586] = Instance.new("Pose")
I[586].Name = "Head"
set(I[586], "CFrame", CFrame.new(0, 0, 0, 0.9878925, 0, -0.15513995, 0, 1, 0, 0.15513995, 0, 0.9878925))
I[587] = Instance.new("Pose")
I[587].Name = "Right Arm"
set(I[587], "CFrame", CFrame.new(0.13103426, -0.14123726, -0.8014988, -0.16979858, -0.9848155, -0.036152866, 0.9844948, -0.17115389, 0.038425297, -0.044029444, -0.029067751, 0.9986072))
I[588] = Instance.new("Pose")
I[588].Name = "Handle"
set(I[588], "Weight", 0)
I[589] = Instance.new("Pose")
I[589].Name = "Bolt"
I[590] = Instance.new("IntValue")
I[590].Name = "Null"
I[591] = Instance.new("IntValue")
I[591].Name = "Null"
I[592] = Instance.new("IntValue")
I[592].Name = "Null"
I[593] = Instance.new("KeyframeSequence")
I[593].Name = "AimShoot1"
set(I[593], "Loop", false)
I[594] = Instance.new("Keyframe")
I[594].Name = "Keyframe"
set(I[594], "Time", 0.1)
I[595] = Instance.new("Pose")
I[595].Name = "HumanoidRootPart"
set(I[595], "Weight", 0)
I[596] = Instance.new("IntValue")
I[596].Name = "Null"
I[597] = Instance.new("Pose")
I[597].Name = "Torso"
set(I[597], "Weight", 0)
I[598] = Instance.new("IntValue")
I[598].Name = "Null"
I[599] = Instance.new("Pose")
I[599].Name = "Left Arm"
set(I[599], "CFrame", CFrame.new(-1.4282753, -0.12856653, -1.2923448, -0.19794711, 0.8912211, -0.4080954, -0.8610278, -0.35706222, -0.36212963, -0.46845296, 0.27969897, 0.8380456))
I[600] = Instance.new("Pose")
I[600].Name = "Right Arm"
set(I[600], "CFrame", CFrame.new(-0.11576721, -0.14123932, -0.80147666, -0.14741, -0.9884464, -0.03527142, 0.98809505, -0.14875767, 0.03923595, -0.044029444, -0.029067751, 0.9986072))
I[601] = Instance.new("Keyframe")
I[601].Name = "Keyframe"
set(I[601], "Time", 0.05)
I[602] = Instance.new("Pose")
I[602].Name = "HumanoidRootPart"
set(I[602], "Weight", 0)
I[603] = Instance.new("IntValue")
I[603].Name = "Null"
I[604] = Instance.new("Pose")
I[604].Name = "Torso"
set(I[604], "Weight", 0)
I[605] = Instance.new("IntValue")
I[605].Name = "Null"
I[606] = Instance.new("Pose")
I[606].Name = "Left Arm"
set(I[606], "CFrame", CFrame.new(-1.428287, 0.09676197, -1.2923019, -0.30664122, 0.83812344, -0.45113212, -0.82856685, -0.46831352, -0.30685425, -0.46845296, 0.27969897, 0.8380456))
I[607] = Instance.new("Pose")
I[607].Name = "Right Arm"
set(I[607], "CFrame", CFrame.new(-0.11575839, -0.14123836, -0.80148804, -0.27280217, -0.96123797, -0.040008087, 0.9610622, -0.27418375, 0.03439311, -0.044029444, -0.029067751, 0.9986072))
I[608] = Instance.new("Pose")
I[608].Name = "Handle"
set(I[608], "Weight", 0)
I[609] = Instance.new("IntValue")
I[609].Name = "Null"
I[610] = Instance.new("Pose")
I[610].Name = "Bolt"
set(I[610], "CFrame", CFrame.new(0.55717325, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[611] = Instance.new("Keyframe")
I[611].Name = "Keyframe"
I[612] = Instance.new("Pose")
I[612].Name = "HumanoidRootPart"
set(I[612], "Weight", 0)
I[613] = Instance.new("IntValue")
I[613].Name = "Null"
I[614] = Instance.new("Pose")
I[614].Name = "Torso"
set(I[614], "Weight", 0)
I[615] = Instance.new("IntValue")
I[615].Name = "Null"
I[616] = Instance.new("Pose")
I[616].Name = "Left Arm"
set(I[616], "CFrame", CFrame.new(-1.6750541, 0.09676167, -1.292319, -0.11975201, 0.91970825, -0.3738933, -0.875335, -0.2755091, -0.39734557, -0.46845296, 0.27969897, 0.8380456))
I[617] = Instance.new("Pose")
I[617].Name = "Head"
set(I[617], "CFrame", CFrame.new(0, 0, 0, 0.9878925, 0, -0.15513995, 0, 1, 0, 0.15513995, 0, 0.9878925))
I[618] = Instance.new("Pose")
I[618].Name = "Right Arm"
set(I[618], "CFrame", CFrame.new(0.1310342, -0.14123723, -0.8014988, -0.16979858, -0.9848155, -0.036152866, 0.9844948, -0.17115389, 0.038425297, -0.044029444, -0.029067751, 0.9986072))
I[619] = Instance.new("Pose")
I[619].Name = "Handle"
set(I[619], "Weight", 0)
I[620] = Instance.new("IntValue")
I[620].Name = "Null"
I[621] = Instance.new("Pose")
I[621].Name = "Bolt"
I[622] = Instance.new("Keyframe")
I[622].Name = "Keyframe"
set(I[622], "Time", 0.15)
I[623] = Instance.new("Pose")
I[623].Name = "HumanoidRootPart"
set(I[623], "Weight", 0)
I[624] = Instance.new("IntValue")
I[624].Name = "Null"
I[625] = Instance.new("Pose")
I[625].Name = "Torso"
set(I[625], "Weight", 0)
I[626] = Instance.new("IntValue")
I[626].Name = "Null"
I[627] = Instance.new("Pose")
I[627].Name = "Left Arm"
set(I[627], "CFrame", CFrame.new(-1.6750541, 0.09676167, -1.292319, -0.11975201, 0.91970825, -0.3738933, -0.875335, -0.2755091, -0.39734557, -0.46845296, 0.27969897, 0.8380456))
I[628] = Instance.new("Pose")
I[628].Name = "Right Arm"
set(I[628], "CFrame", CFrame.new(0.1310342, -0.14123723, -0.8014988, -0.16979858, -0.9848155, -0.036152866, 0.9844948, -0.17115389, 0.038425297, -0.044029444, -0.029067751, 0.9986072))
I[629] = Instance.new("Keyframe")
I[629].Name = "Keyframe"
set(I[629], "Time", 0.11666667)
I[630] = Instance.new("Pose")
I[630].Name = "HumanoidRootPart"
set(I[630], "Weight", 0)
I[631] = Instance.new("Pose")
I[631].Name = "Torso"
set(I[631], "Weight", 0)
I[632] = Instance.new("Pose")
I[632].Name = "Head"
set(I[632], "CFrame", CFrame.new(0, 0, 0, 0.9878925, 0, -0.15513995, 0, 1, 0, 0.15513995, 0, 0.9878925))
I[633] = Instance.new("IntValue")
I[633].Name = "Null"
I[634] = Instance.new("IntValue")
I[634].Name = "Null"
I[635] = Instance.new("KeyframeSequence")
I[635].Name = "Kickback2"
set(I[635], "Loop", false)
I[636] = Instance.new("Keyframe")
I[636].Name = "Keyframe"
set(I[636], "Time", 0.11666667)
I[637] = Instance.new("Pose")
I[637].Name = "HumanoidRootPart"
set(I[637], "Weight", 0)
I[638] = Instance.new("Pose")
I[638].Name = "Torso"
set(I[638], "Weight", 0)
I[639] = Instance.new("Pose")
I[639].Name = "Right Arm"
set(I[639], "CFrame", CFrame.new(0.2940097, -0.8251287, -0.40966827, -0.07793807, -0.99695134, -0.0037278906, 0.9407049, -0.07477819, 0.33088177, -0.33015174, 0.022281446, 0.9436648))
I[640] = Instance.new("IntValue")
I[640].Name = "Null"
I[641] = Instance.new("Pose")
I[641].Name = "Left Arm"
set(I[641], "CFrame", CFrame.new(-1.8381724, -0.73184574, -1.532933, -0.050543256, 0.94913214, -0.310795, -0.708336, -0.2534474, -0.65880543, -0.7040636, 0.18684915, 0.6851145))
I[642] = Instance.new("IntValue")
I[642].Name = "Null"
I[643] = Instance.new("Keyframe")
I[643].Name = "Keyframe"
set(I[643], "Time", 0.05)
I[644] = Instance.new("Pose")
I[644].Name = "HumanoidRootPart"
set(I[644], "Weight", 0)
I[645] = Instance.new("IntValue")
I[645].Name = "Null"
I[646] = Instance.new("Pose")
I[646].Name = "Torso"
set(I[646], "Weight", 0)
I[647] = Instance.new("Pose")
I[647].Name = "Left Arm"
set(I[647], "CFrame", CFrame.new(-1.3534694, -0.5120406, -1.684127, -0.26129478, 0.8289183, -0.49459004, -0.8112036, -0.46627405, -0.35289806, -0.5231383, 0.30900285, 0.7942566))
I[648] = Instance.new("IntValue")
I[648].Name = "Null"
I[649] = Instance.new("Pose")
I[649].Name = "Right Arm"
set(I[649], "CFrame", CFrame.new(-0.19066486, -0.82512224, -0.4096157, -0.27599037, -0.9583129, -0.07393102, 0.9557699, -0.2817644, 0.08433792, -0.10165322, -0.047384582, 0.99369067))
I[650] = Instance.new("Pose")
I[650].Name = "Handle"
set(I[650], "Weight", 0)
I[651] = Instance.new("IntValue")
I[651].Name = "Null"
I[652] = Instance.new("Pose")
I[652].Name = "Bolt"
set(I[652], "CFrame", CFrame.new(0.3094278, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[653] = Instance.new("Keyframe")
I[653].Name = "Keyframe"
set(I[653], "Time", 0.18333334)
I[654] = Instance.new("Pose")
I[654].Name = "HumanoidRootPart"
set(I[654], "Weight", 0)
I[655] = Instance.new("IntValue")
I[655].Name = "Null"
I[656] = Instance.new("Pose")
I[656].Name = "Torso"
set(I[656], "Weight", 0)
I[657] = Instance.new("IntValue")
I[657].Name = "Null"
I[658] = Instance.new("Pose")
I[658].Name = "Right Arm"
set(I[658], "CFrame", CFrame.new(0.13103288, -0.8251349, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[659] = Instance.new("Pose")
I[659].Name = "Left Arm"
set(I[659], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[660] = Instance.new("Keyframe")
I[660].Name = "Keyframe"
I[661] = Instance.new("Pose")
I[661].Name = "HumanoidRootPart"
set(I[661], "Weight", 0)
I[662] = Instance.new("IntValue")
I[662].Name = "Null"
I[663] = Instance.new("Pose")
I[663].Name = "Torso"
set(I[663], "Weight", 0)
I[664] = Instance.new("IntValue")
I[664].Name = "Null"
I[665] = Instance.new("Pose")
I[665].Name = "Right Arm"
set(I[665], "CFrame", CFrame.new(0.13103288, -0.8251349, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[666] = Instance.new("Pose")
I[666].Name = "Handle"
set(I[666], "Weight", 0)
I[667] = Instance.new("IntValue")
I[667].Name = "Null"
I[668] = Instance.new("Pose")
I[668].Name = "Bolt"
I[669] = Instance.new("Pose")
I[669].Name = "Left Arm"
set(I[669], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[670] = Instance.new("Keyframe")
I[670].Name = "Keyframe"
set(I[670], "Time", 0.15)
I[671] = Instance.new("Pose")
I[671].Name = "HumanoidRootPart"
set(I[671], "Weight", 0)
I[672] = Instance.new("IntValue")
I[672].Name = "Null"
I[673] = Instance.new("Pose")
I[673].Name = "Torso"
set(I[673], "Weight", 0)
I[674] = Instance.new("IntValue")
I[674].Name = "Null"
I[675] = Instance.new("Pose")
I[675].Name = "Right Arm"
set(I[675], "CFrame", CFrame.new(0.13103288, -0.8251349, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[676] = Instance.new("Pose")
I[676].Name = "Left Arm"
set(I[676], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[677] = Instance.new("KeyframeSequence")
I[677].Name = "AimIdle"
I[678] = Instance.new("Keyframe")
I[678].Name = "Keyframe"
I[679] = Instance.new("Pose")
I[679].Name = "HumanoidRootPart"
set(I[679], "Weight", 0)
I[680] = Instance.new("Pose")
I[680].Name = "Torso"
set(I[680], "Weight", 0)
I[681] = Instance.new("Pose")
I[681].Name = "Head"
set(I[681], "CFrame", CFrame.new(0, 0, 0, 0.9878925, 0, -0.15513995, 0, 1, 0, 0.15513995, 0, 0.9878925))
I[682] = Instance.new("Pose")
I[682].Name = "Right Arm"
set(I[682], "CFrame", CFrame.new(0.1310342, -0.1412372, -0.8014988, -0.16979858, -0.9848155, -0.036152866, 0.9844948, -0.17115389, 0.038425297, -0.044029444, -0.029067751, 0.9986072))
I[683] = Instance.new("Pose")
I[683].Name = "Left Arm"
set(I[683], "CFrame", CFrame.new(-1.6750546, 0.096761614, -1.292319, -0.11975201, 0.91970825, -0.3738933, -0.875335, -0.2755091, -0.39734557, -0.46845296, 0.27969897, 0.8380456))
I[684] = Instance.new("IntValue")
I[684].Name = "Null"
I[685] = Instance.new("IntValue")
I[685].Name = "Null"
I[686] = Instance.new("KeyframeSequence")
I[686].Name = "Jam"
I[687] = Instance.new("Keyframe")
I[687].Name = "Keyframe"
I[688] = Instance.new("Pose")
I[688].Name = "HumanoidRootPart"
set(I[688], "Weight", 0)
I[689] = Instance.new("Pose")
I[689].Name = "Torso"
set(I[689], "Weight", 0)
I[690] = Instance.new("Pose")
I[690].Name = "Left Arm"
set(I[690], "CFrame", CFrame.new(-1.675046, -0.58712935, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[691] = Instance.new("Pose")
I[691].Name = "Right Arm"
set(I[691], "CFrame", CFrame.new(0.13103276, -0.82513475, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[692] = Instance.new("IntValue")
I[692].Name = "Null"
I[693] = Instance.new("IntValue")
I[693].Name = "Null"
I[694] = Instance.new("KeyframeSequence")
I[694].Name = "AimShoot3"
set(I[694], "Loop", false)
I[695] = Instance.new("Keyframe")
I[695].Name = "Keyframe"
set(I[695], "Time", 0.15)
I[696] = Instance.new("Pose")
I[696].Name = "HumanoidRootPart"
set(I[696], "Weight", 0)
I[697] = Instance.new("IntValue")
I[697].Name = "Null"
I[698] = Instance.new("Pose")
I[698].Name = "Torso"
set(I[698], "Weight", 0)
I[699] = Instance.new("IntValue")
I[699].Name = "Null"
I[700] = Instance.new("Pose")
I[700].Name = "Left Arm"
set(I[700], "CFrame", CFrame.new(-1.6750541, 0.09676179, -1.2923193, -0.11975201, 0.91970825, -0.3738933, -0.875335, -0.2755091, -0.39734557, -0.46845296, 0.27969897, 0.8380456))
I[701] = Instance.new("Pose")
I[701].Name = "Right Arm"
set(I[701], "CFrame", CFrame.new(0.13103426, -0.14123726, -0.8014988, -0.16979858, -0.9848155, -0.036152866, 0.9844948, -0.17115389, 0.038425297, -0.044029444, -0.029067751, 0.9986072))
I[702] = Instance.new("Keyframe")
I[702].Name = "Keyframe"
set(I[702], "Time", 0.1)
I[703] = Instance.new("Pose")
I[703].Name = "HumanoidRootPart"
set(I[703], "Weight", 0)
I[704] = Instance.new("IntValue")
I[704].Name = "Null"
I[705] = Instance.new("Pose")
I[705].Name = "Torso"
set(I[705], "Weight", 0)
I[706] = Instance.new("IntValue")
I[706].Name = "Null"
I[707] = Instance.new("Pose")
I[707].Name = "Left Arm"
set(I[707], "CFrame", CFrame.new(-1.4282751, -0.12856653, -1.2923448, -0.19794711, 0.8912211, -0.4080954, -0.8610278, -0.35706222, -0.36212963, -0.46845296, 0.27969897, 0.8380456))
I[708] = Instance.new("Pose")
I[708].Name = "Right Arm"
set(I[708], "CFrame", CFrame.new(-0.11576718, -0.14123936, -0.8014766, -0.14741, -0.9884464, -0.03527142, 0.98809505, -0.14875767, 0.03923595, -0.044029444, -0.029067751, 0.9986072))
I[709] = Instance.new("Keyframe")
I[709].Name = "Keyframe"
set(I[709], "Time", 0.11666667)
I[710] = Instance.new("Pose")
I[710].Name = "HumanoidRootPart"
set(I[710], "Weight", 0)
I[711] = Instance.new("IntValue")
I[711].Name = "Null"
I[712] = Instance.new("Pose")
I[712].Name = "Torso"
set(I[712], "Weight", 0)
I[713] = Instance.new("IntValue")
I[713].Name = "Null"
I[714] = Instance.new("Pose")
I[714].Name = "Head"
set(I[714], "CFrame", CFrame.new(0, 0, 0, 0.9878925, 0, -0.15513995, 0, 1, 0, 0.15513995, 0, 0.9878925))
I[715] = Instance.new("Keyframe")
I[715].Name = "Keyframe"
set(I[715], "Time", 0.05)
I[716] = Instance.new("Pose")
I[716].Name = "HumanoidRootPart"
set(I[716], "Weight", 0)
I[717] = Instance.new("Pose")
I[717].Name = "Torso"
set(I[717], "Weight", 0)
I[718] = Instance.new("IntValue")
I[718].Name = "Null"
I[719] = Instance.new("Pose")
I[719].Name = "Right Arm"
set(I[719], "CFrame", CFrame.new(-0.115749836, -0.14123711, -0.8014507, -0.27280217, -0.96123797, -0.040008087, 0.9420814, -0.275336, 0.19150142, -0.19509402, 0.01455112, 0.98067653))
I[720] = Instance.new("Pose")
I[720].Name = "Handle"
set(I[720], "Weight", 0)
I[721] = Instance.new("IntValue")
I[721].Name = "Null"
I[722] = Instance.new("Pose")
I[722].Name = "Bolt"
set(I[722], "CFrame", CFrame.new(0.55717325, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[723] = Instance.new("Pose")
I[723].Name = "Left Arm"
set(I[723], "CFrame", CFrame.new(-1.4282932, 0.096765906, -1.2922761, -0.30664122, 0.83812344, -0.45113212, -0.7442887, -0.5065741, -0.43522072, -0.59330046, 0.20231594, 0.7791424))
I[724] = Instance.new("IntValue")
I[724].Name = "Null"
I[725] = Instance.new("Keyframe")
I[725].Name = "Keyframe"
I[726] = Instance.new("Pose")
I[726].Name = "HumanoidRootPart"
set(I[726], "Weight", 0)
I[727] = Instance.new("Pose")
I[727].Name = "Torso"
set(I[727], "Weight", 0)
I[728] = Instance.new("Pose")
I[728].Name = "Right Arm"
set(I[728], "CFrame", CFrame.new(0.13103426, -0.14123726, -0.8014988, -0.16979858, -0.9848155, -0.036152866, 0.9844948, -0.17115389, 0.038425297, -0.044029444, -0.029067751, 0.9986072))
I[729] = Instance.new("Pose")
I[729].Name = "Handle"
set(I[729], "Weight", 0)
I[730] = Instance.new("Pose")
I[730].Name = "Bolt"
I[731] = Instance.new("IntValue")
I[731].Name = "Null"
I[732] = Instance.new("Pose")
I[732].Name = "Left Arm"
set(I[732], "CFrame", CFrame.new(-1.6750541, 0.09676179, -1.2923193, -0.11975201, 0.91970825, -0.3738933, -0.875335, -0.2755091, -0.39734557, -0.46845296, 0.27969897, 0.8380456))
I[733] = Instance.new("IntValue")
I[733].Name = "Null"
I[734] = Instance.new("Pose")
I[734].Name = "Head"
set(I[734], "CFrame", CFrame.new(0, 0, 0, 0.9878925, 0, -0.15513995, 0, 1, 0, 0.15513995, 0, 0.9878925))
I[735] = Instance.new("IntValue")
I[735].Name = "Null"
I[736] = Instance.new("KeyframeSequence")
I[736].Name = "Unjam"
set(I[736], "Loop", false)
I[737] = Instance.new("Keyframe")
I[737].Name = "Keyframe"
set(I[737], "Time", 0.11666667)
I[738] = Instance.new("Pose")
I[738].Name = "HumanoidRootPart"
set(I[738], "Weight", 0)
I[739] = Instance.new("IntValue")
I[739].Name = "Null"
I[740] = Instance.new("Pose")
I[740].Name = "Torso"
set(I[740], "Weight", 0)
I[741] = Instance.new("IntValue")
I[741].Name = "Null"
I[742] = Instance.new("Pose")
I[742].Name = "Left Arm"
set(I[742], "CFrame", CFrame.new(-1.6750096, -0.38906053, -0.93593675, -0.036982894, 0.72052616, -0.69244087, -0.5500032, -0.59320074, -0.5878855, -0.8343433, 0.35910302, 0.41822997))
I[743] = Instance.new("Pose")
I[743].Name = "Right Arm"
set(I[743], "CFrame", CFrame.new(0.13103276, -0.82513475, -0.4096879, -0.15947387, -0.9848155, 0.068605214, 0.94789267, -0.17216888, -0.26806232, 0.27580354, 0.022281446, 0.9609556))
I[744] = Instance.new("Pose")
I[744].Name = "Handle"
set(I[744], "Weight", 0)
I[745] = Instance.new("IntValue")
I[745].Name = "Null"
I[746] = Instance.new("Pose")
I[746].Name = "Charging Handle"
I[747] = Instance.new("Keyframe")
I[747].Name = "Keyframe"
set(I[747], "Time", 0.5)
I[748] = Instance.new("Pose")
I[748].Name = "HumanoidRootPart"
set(I[748], "Weight", 0)
I[749] = Instance.new("Pose")
I[749].Name = "Torso"
set(I[749], "Weight", 0)
I[750] = Instance.new("Pose")
I[750].Name = "Right Arm"
set(I[750], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[751] = Instance.new("Pose")
I[751].Name = "Left Arm"
set(I[751], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[752] = Instance.new("IntValue")
I[752].Name = "Null"
I[753] = Instance.new("IntValue")
I[753].Name = "Null"
I[754] = Instance.new("Keyframe")
I[754].Name = "Keyframe"
set(I[754], "Time", 0.33333334)
I[755] = Instance.new("Pose")
I[755].Name = "HumanoidRootPart"
set(I[755], "Weight", 0)
I[756] = Instance.new("IntValue")
I[756].Name = "Null"
I[757] = Instance.new("Pose")
I[757].Name = "Torso"
set(I[757], "Weight", 0)
I[758] = Instance.new("IntValue")
I[758].Name = "Null"
I[759] = Instance.new("Pose")
I[759].Name = "Left Arm"
set(I[759], "CFrame", CFrame.new(-0.8190317, -0.562701, -0.48447168, -0.18123446, 0.8122375, -0.55445844, -0.44052726, -0.5711173, -0.6926475, -0.87925524, 0.11872248, 0.46131897))
I[760] = Instance.new("Pose")
I[760].Name = "Right Arm"
set(I[760], "Weight", 0)
I[761] = Instance.new("IntValue")
I[761].Name = "Null"
I[762] = Instance.new("Pose")
I[762].Name = "Handle"
set(I[762], "Weight", 0)
I[763] = Instance.new("IntValue")
I[763].Name = "Null"
I[764] = Instance.new("Pose")
I[764].Name = "Charging Tube"
I[765] = Instance.new("Pose")
I[765].Name = "Bolt"
I[766] = Instance.new("Keyframe")
I[766].Name = "Keyframe"
set(I[766], "Time", 0.26666668)
I[767] = Instance.new("Pose")
I[767].Name = "HumanoidRootPart"
set(I[767], "Weight", 0)
I[768] = Instance.new("Pose")
I[768].Name = "Torso"
set(I[768], "Weight", 0)
I[769] = Instance.new("Pose")
I[769].Name = "Left Arm"
set(I[769], "CFrame", CFrame.new(-1.1880442, -0.5627079, -0.9359716, -0.10394839, 0.6771864, -0.728432, -0.4923468, -0.671401, -0.553909, -0.8641697, 0.30106327, 0.4032017))
I[770] = Instance.new("Pose")
I[770].Name = "Right Arm"
set(I[770], "Weight", 0)
I[771] = Instance.new("Pose")
I[771].Name = "Handle"
set(I[771], "Weight", 0)
I[772] = Instance.new("Pose")
I[772].Name = "Charging Handle"
set(I[772], "CFrame", CFrame.new(0.50220764, -0.01345824, 0.06624024, 0.10031248, 9.3132224e-10, 0.994956, -1.84252e-07, 1, 1.7640431e-08, -0.9949561, -1.850922e-07, 0.100312494))
I[773] = Instance.new("Pose")
I[773].Name = "Bolt"
set(I[773], "CFrame", CFrame.new(0.40951574, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[774] = Instance.new("Pose")
I[774].Name = "Charging Tube"
set(I[774], "CFrame", CFrame.new(0.40951574, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[775] = Instance.new("IntValue")
I[775].Name = "Null"
I[776] = Instance.new("IntValue")
I[776].Name = "Null"
I[777] = Instance.new("IntValue")
I[777].Name = "Null"
I[778] = Instance.new("IntValue")
I[778].Name = "Null"
I[779] = Instance.new("Keyframe")
I[779].Name = "Keyframe"
I[780] = Instance.new("Pose")
I[780].Name = "HumanoidRootPart"
set(I[780], "Weight", 0)
I[781] = Instance.new("Pose")
I[781].Name = "Torso"
set(I[781], "Weight", 0)
I[782] = Instance.new("Pose")
I[782].Name = "Right Arm"
set(I[782], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[783] = Instance.new("Pose")
I[783].Name = "Handle"
set(I[783], "Weight", 0)
I[784] = Instance.new("Pose")
I[784].Name = "Bolt"
I[785] = Instance.new("Pose")
I[785].Name = "Charging Tube"
I[786] = Instance.new("Pose")
I[786].Name = "Charging Handle"
I[787] = Instance.new("IntValue")
I[787].Name = "Null"
I[788] = Instance.new("Pose")
I[788].Name = "Left Arm"
set(I[788], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[789] = Instance.new("IntValue")
I[789].Name = "Null"
I[790] = Instance.new("IntValue")
I[790].Name = "Null"
I[791] = Instance.new("Keyframe")
I[791].Name = "Keyframe"
set(I[791], "Time", 0.2)
I[792] = Instance.new("Pose")
I[792].Name = "HumanoidRootPart"
set(I[792], "Weight", 0)
I[793] = Instance.new("Pose")
I[793].Name = "Torso"
set(I[793], "Weight", 0)
I[794] = Instance.new("Pose")
I[794].Name = "Right Arm"
set(I[794], "Weight", 0)
I[795] = Instance.new("Pose")
I[795].Name = "Handle"
set(I[795], "Weight", 0)
I[796] = Instance.new("Pose")
I[796].Name = "Bolt"
I[797] = Instance.new("Pose")
I[797].Name = "Charging Tube"
I[798] = Instance.new("Pose")
I[798].Name = "Charging Handle"
set(I[798], "CFrame", CFrame.new(0.020587027, -0.013458243, 0.04744186, -0.07537538, 9.3132224e-10, 0.99715525, -1.8449545e-07, 1, -1.4880067e-08, -0.9971553, -1.850922e-07, -0.07537538))
I[799] = Instance.new("IntValue")
I[799].Name = "Null"
I[800] = Instance.new("IntValue")
I[800].Name = "Null"
I[801] = Instance.new("Pose")
I[801].Name = "Left Arm"
set(I[801], "CFrame", CFrame.new(-1.6750097, -0.3890603, -0.9359368, -0.10394839, 0.71394706, -0.69244087, -0.4923468, -0.6418608, -0.5878855, -0.8641697, 0.27981135, 0.41822997))
I[802] = Instance.new("IntValue")
I[802].Name = "Null"
I[803] = Instance.new("IntValue")
I[803].Name = "Null"
I[804] = Instance.new("Keyframe")
I[804].Name = "Keyframe"
set(I[804], "Time", 0.35)
I[805] = Instance.new("Pose")
I[805].Name = "HumanoidRootPart"
set(I[805], "Weight", 0)
I[806] = Instance.new("Pose")
I[806].Name = "Torso"
set(I[806], "Weight", 0)
I[807] = Instance.new("Pose")
I[807].Name = "Right Arm"
set(I[807], "Weight", 0)
I[808] = Instance.new("Pose")
I[808].Name = "Handle"
set(I[808], "Weight", 0)
I[809] = Instance.new("Pose")
I[809].Name = "Charging Handle"
I[810] = Instance.new("IntValue")
I[810].Name = "Null"
I[811] = Instance.new("IntValue")
I[811].Name = "Null"
I[812] = Instance.new("IntValue")
I[812].Name = "Null"
I[813] = Instance.new("IntValue")
I[813].Name = "Null"
I[814] = Instance.new("KeyframeSequence")
I[814].Name = "Kickback1"
set(I[814], "Loop", false)
I[815] = Instance.new("Keyframe")
I[815].Name = "Keyframe"
set(I[815], "Time", 0.15)
I[816] = Instance.new("Pose")
I[816].Name = "HumanoidRootPart"
set(I[816], "Weight", 0)
I[817] = Instance.new("Pose")
I[817].Name = "Torso"
set(I[817], "Weight", 0)
I[818] = Instance.new("Pose")
I[818].Name = "Right Arm"
set(I[818], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[819] = Instance.new("Pose")
I[819].Name = "Left Arm"
set(I[819], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[820] = Instance.new("IntValue")
I[820].Name = "Null"
I[821] = Instance.new("IntValue")
I[821].Name = "Null"
I[822] = Instance.new("Keyframe")
I[822].Name = "Keyframe"
set(I[822], "Time", 0.05)
I[823] = Instance.new("Pose")
I[823].Name = "HumanoidRootPart"
set(I[823], "Weight", 0)
I[824] = Instance.new("Pose")
I[824].Name = "Torso"
set(I[824], "Weight", 0)
I[825] = Instance.new("Pose")
I[825].Name = "Right Arm"
set(I[825], "CFrame", CFrame.new(-0.1906667, -0.8251321, -0.409648, -0.27599037, -0.9583129, -0.07393102, 0.90267897, -0.28485087, 0.32253814, -0.33015174, 0.022281446, 0.9436648))
I[826] = Instance.new("Pose")
I[826].Name = "Handle"
set(I[826], "Weight", 0)
I[827] = Instance.new("Pose")
I[827].Name = "Bolt"
set(I[827], "CFrame", CFrame.new(0.3094278, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
I[828] = Instance.new("IntValue")
I[828].Name = "Null"
I[829] = Instance.new("Pose")
I[829].Name = "Left Arm"
set(I[829], "CFrame", CFrame.new(-1.3534524, -0.51204526, -1.6841372, -0.26129478, 0.8289183, -0.49459004, -0.66031766, -0.5272397, -0.53478855, -0.7040636, 0.18684915, 0.6851145))
I[830] = Instance.new("IntValue")
I[830].Name = "Null"
I[831] = Instance.new("IntValue")
I[831].Name = "Null"
I[832] = Instance.new("Keyframe")
I[832].Name = "Keyframe"
set(I[832], "Time", 0.11666667)
I[833] = Instance.new("Pose")
I[833].Name = "HumanoidRootPart"
set(I[833], "Weight", 0)
I[834] = Instance.new("IntValue")
I[834].Name = "Null"
I[835] = Instance.new("Pose")
I[835].Name = "Torso"
set(I[835], "Weight", 0)
I[836] = Instance.new("Pose")
I[836].Name = "Left Arm"
set(I[836], "CFrame", CFrame.new(-1.8381724, -0.73184586, -1.532933, -0.050543256, 0.94913214, -0.310795, -0.708336, -0.2534474, -0.65880543, -0.7040636, 0.18684915, 0.6851145))
I[837] = Instance.new("IntValue")
I[837].Name = "Null"
I[838] = Instance.new("Pose")
I[838].Name = "Right Arm"
set(I[838], "CFrame", CFrame.new(0.29400957, -0.82512856, -0.40966827, -0.07793807, -0.99695134, -0.0037278906, 0.9407049, -0.07477819, 0.33088177, -0.33015174, 0.022281446, 0.9436648))
I[839] = Instance.new("Keyframe")
I[839].Name = "Keyframe"
I[840] = Instance.new("Pose")
I[840].Name = "HumanoidRootPart"
set(I[840], "Weight", 0)
I[841] = Instance.new("Pose")
I[841].Name = "Torso"
set(I[841], "Weight", 0)
I[842] = Instance.new("Pose")
I[842].Name = "Right Arm"
set(I[842], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[843] = Instance.new("Pose")
I[843].Name = "Handle"
set(I[843], "Weight", 0)
I[844] = Instance.new("IntValue")
I[844].Name = "Null"
I[845] = Instance.new("Pose")
I[845].Name = "Bolt"
I[846] = Instance.new("IntValue")
I[846].Name = "Null"
I[847] = Instance.new("Pose")
I[847].Name = "Left Arm"
set(I[847], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[848] = Instance.new("IntValue")
I[848].Name = "Null"
I[849] = Instance.new("Keyframe")
I[849].Name = "Keyframe"
set(I[849], "Time", 0.18333334)
I[850] = Instance.new("Pose")
I[850].Name = "HumanoidRootPart"
set(I[850], "Weight", 0)
I[851] = Instance.new("Pose")
I[851].Name = "Torso"
set(I[851], "Weight", 0)
I[852] = Instance.new("Pose")
I[852].Name = "Right Arm"
set(I[852], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[853] = Instance.new("Pose")
I[853].Name = "Left Arm"
set(I[853], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[854] = Instance.new("IntValue")
I[854].Name = "Null"
I[855] = Instance.new("IntValue")
I[855].Name = "Null"
I[856] = Instance.new("KeyframeSequence")
I[856].Name = "Equip"
set(I[856], "Loop", false)
I[857] = Instance.new("Keyframe")
I[857].Name = "Keyframe"
set(I[857], "Time", 0.6333333)
I[858] = Instance.new("Pose")
I[858].Name = "HumanoidRootPart"
set(I[858], "Weight", 0)
I[859] = Instance.new("Pose")
I[859].Name = "Torso"
set(I[859], "Weight", 0)
I[860] = Instance.new("Pose")
I[860].Name = "Right Arm"
set(I[860], "CFrame", CFrame.new(0.13103282, -0.8251348, -0.40968794, -0.16979858, -0.9848155, -0.036152866, 0.9285302, -0.17216888, 0.3289219, -0.33015174, 0.022281446, 0.9436648))
I[861] = Instance.new("Pose")
I[861].Name = "Handle"
set(I[861], "CFrame", CFrame.new(0, -9.685755e-08, 8.940697e-08, 1, 1.3969839e-09, -1.1641532e-10, -4.656613e-10, 1.0000001, -1.4901161e-08, 1.1641532e-10, 0, 1))
I[862] = Instance.new("IntValue")
I[862].Name = "Null"
I[863] = Instance.new("Pose")
I[863].Name = "Left Arm"
set(I[863], "CFrame", CFrame.new(-1.675046, -0.58712924, -1.6840956, -0.11975201, 0.91970825, -0.3738933, -0.6999671, -0.34528852, -0.62515754, -0.7040636, 0.18684915, 0.6851145))
I[864] = Instance.new("IntValue")
I[864].Name = "Null"
I[865] = Instance.new("Keyframe")
I[865].Name = "Keyframe"
set(I[865], "Time", 0.13333334)
I[866] = Instance.new("Pose")
I[866].Name = "HumanoidRootPart"
set(I[866], "Weight", 0)
I[867] = Instance.new("Pose")
I[867].Name = "Torso"
set(I[867], "Weight", 0)
I[868] = Instance.new("Pose")
I[868].Name = "Right Arm"
set(I[868], "CFrame", CFrame.new(-0.37405503, -0.45116884, 0, 0.63825, -0.7698292, 0, 0.7698292, 0.63825, 0, 0, 0, 1))
I[869] = Instance.new("Pose")
I[869].Name = "Handle"
set(I[869], "CFrame", CFrame.new(-0.06355429, -0.3232973, -0.40303597, 0.87252074, 0.41536412, 0.25725633, 0.05665472, 0.43697459, -0.8976879, -0.48528168, 0.797826, 0.35773695))
I[870] = Instance.new("Pose")
I[870].Name = "Left Arm"
set(I[870], "CFrame", CFrame.new(-0.40551662, -0.20462811, -0.42659703, 0.5401369, 0.6784634, -0.4979354, -0.8303254, 0.33319825, -0.4466975, -0.1371567, 0.65472615, 0.74331796))
I[871] = Instance.new("IntValue")
I[871].Name = "Null"
I[872] = Instance.new("IntValue")
I[872].Name = "Null"
I[873] = Instance.new("Keyframe")
I[873].Name = "Keyframe"
set(I[873], "Time", 0.41666666)
I[874] = Instance.new("Pose")
I[874].Name = "HumanoidRootPart"
set(I[874], "Weight", 0)
I[875] = Instance.new("IntValue")
I[875].Name = "Null"
I[876] = Instance.new("Pose")
I[876].Name = "Torso"
set(I[876], "Weight", 0)
I[877] = Instance.new("IntValue")
I[877].Name = "Null"
I[878] = Instance.new("Pose")
I[878].Name = "Right Arm"
set(I[878], "Weight", 0)
I[879] = Instance.new("IntValue")
I[879].Name = "Null"
I[880] = Instance.new("Pose")
I[880].Name = "Handle"
set(I[880], "CFrame", CFrame.new(0, -9.685755e-08, 8.940697e-08, 1, 1.3969839e-09, -1.1641532e-10, -4.656613e-10, 1.0000001, -1.4901161e-08, 1.1641532e-10, 0, 1))
I[881] = Instance.new("Keyframe")
I[881].Name = "Keyframe"
I[882] = Instance.new("Pose")
I[882].Name = "HumanoidRootPart"
set(I[882], "Weight", 0)
I[883] = Instance.new("IntValue")
I[883].Name = "Null"
I[884] = Instance.new("Pose")
I[884].Name = "Torso"
set(I[884], "Weight", 0)
I[885] = Instance.new("IntValue")
I[885].Name = "Null"
I[886] = Instance.new("Pose")
I[886].Name = "Right Arm"
I[887] = Instance.new("Pose")
I[887].Name = "Handle"
set(I[887], "CFrame", CFrame.new(0.11133087, -0.04781586, -0.063989565, 0.98594147, -0.033254653, -0.16374859, -0.1516634, 0.23318735, -0.9605322, 0.07012626, 0.97186315, 0.22486556))
I[888] = Instance.new("Pose")
I[888].Name = "Left Arm"
I[889] = Instance.new("Keyframe")
I[889].Name = "Keyframe"
set(I[889], "Time", 0.33333334)
I[890] = Instance.new("Pose")
I[890].Name = "HumanoidRootPart"
set(I[890], "Weight", 0)
I[891] = Instance.new("IntValue")
I[891].Name = "Null"
I[892] = Instance.new("Pose")
I[892].Name = "Torso"
set(I[892], "Weight", 0)
I[893] = Instance.new("IntValue")
I[893].Name = "Null"
I[894] = Instance.new("Pose")
I[894].Name = "Left Arm"
set(I[894], "CFrame", CFrame.new(-1.0137917, -0.5115706, -1.0664928, 0.7711457, 0.40026712, -0.4950965, -0.6312779, 0.58161163, -0.51304597, 0.08259842, 0.70817673, 0.701187))
I[895] = Instance.new("Script")
I[895].Name = "Holster"
set(I[895], "Source", "")
pcall(function() I[895].Source ..= "wait(0.5)\
local tool = script.Parent\
\
-- Exact name of the accessory to hide while the tool is equipped\
local accessoryName = \"M/75\"\
local accessory = nil\
\
-- Stores each object's original values so unequipping restores them exactly\
local originals = {}\
\
local function findAccessory(character)\
	for _, child in ipairs(character:GetChildren()) do\
		if child:IsA(\"Accessory\") and child.Name == accessoryName then\
			return child\
		end\
	end\
	return nil\
end\
\
-- Remember an original property value (only the first time we see it)\
local function remember(instance, property)\
	originals[instance] = originals[instance] or {}\
	if originals[instance][property] == nil then\
		originals[instance][property] = instance[property]\
	end\
end\
\
-- Hide one object, saving its original state\
local function hide(obj)\
	if obj:IsA(\"BasePart\") \
		-- Covers Part, MeshPart, UnionOperation, and the Handle.\
		-- SpecialMesh / SurfaceAppearance / CharacterMesh follow their parent\
		-- part's Transparency, so they don't need separate handling.\
		or obj:IsA(\"Mesh\") then\
		remember(obj, \"Transparency\")\
		obj.Transparency = 1\
\
	elseif obj:IsA(\"Decal\") or obj:IsA(\"Texture\") then\
		remember(obj, \"Transparency\")\
		obj.Transparency = 1\
\
	elseif obj:IsA(\"ParticleEmitter\") or obj:IsA(\"Trail\") or obj:IsA(\"Beam\")\
		or obj:IsA(\"Fire\") or obj:IsA(\"Smoke\") or obj:IsA(\"Sparkles\")\
		or obj:IsA(\"Light\") or obj:IsA(\"Highlight\") then\
		remember(obj, \"Enabled\")\
		obj.Enabled = false\
\
	elseif obj:IsA(\"SurfaceGui\") or obj:IsA(\"BillboardGui\") then\
		remember(obj, \"Enabled\")\
		obj.Enabled = false\
\
	elseif obj:IsA(\"GuiObject\") then\
		remember(obj, \"Visible\")\
		obj.Visible = false\
	end\
end\
\
-- Restore one object to its saved state\
local function restore(obj)\
	local saved = originals[obj]\
	if not saved then return end\
	for property, value in pairs(saved) do\
		pcall(function()\
			obj[property] = value\
		end)\
	end\
end\
\
local function setAccessoryVisibility(isVisible)\
	if not accessory then return end\
\
	local action = isVisible and restore or hide\
	action(accessory) -- the accessory itself, in case it's an object we handle\
	for _, descendant in ipairs(accessory:GetDescendants()) do\
		action(descendant)\
	end\
\
	if isVisible then\
		originals = {} -- clear so a fresh equip captures current values\
	end\
end\
\
tool.Equipped:Connect(function()\
	local character = tool.Parent\
	if not character then return end\
\
	accessory = findAccessory(character)\
	if accessory then\
		setAccessoryVisibility(false)\
	end\
end)\
\
tool.Unequipped:Connect(function()\
	if accessory then\
		setAccessoryVisibility(true)\
		accessory = nil\
	end\
end)\
\
tool.AncestryChanged:Connect(function()\
	if not tool:IsDescendantOf(game) and accessory then\
		setAccessoryVisibility(true)\
		accessory = nil\
	end\
end)" end)
I[896] = Instance.new("LocalScript")
I[896].Name = "Shoot"
set(I[896], "Source", "")
pcall(function() I[896].Source ..= "-- CLIENT (LocalScript inside the gun Tool)\
-- Animations are played by the SERVER script (CFrame lerps on joint C0), not AnimationTracks.\
-- This script only tells the server what to play.\
\
local gun = script.Parent\
local re = gun:WaitForChild(\"RemoteEvent\")\
local animRelay = gun:WaitForChild(\"AnimRelay\")\
\
local UIS = game:GetService(\"UserInputService\")\
local Players = game:GetService(\"Players\")\
local RunService = game:GetService(\"RunService\")\
\
local player = Players.LocalPlayer\
local mouse = player:GetMouse()\
local camera = workspace.CurrentCamera\
local setMagReloadEvent = gun:WaitForChild(\"MagStuffRemote\")\
local aimRelay = gun:WaitForChild(\"AimRelay\")\
\
local barrel = gun:FindFirstChild(\"Barrel\")\
\
-- Which way the barrel points, in the barrel part's own space.\
local BARREL_DIR_LOCAL = Vector3.new(0, 0, 1)\
\
local function barrelDirection()\
	return barrel.CFrame:VectorToWorldSpace(BARREL_DIR_LOCAL).Unit\
end\
\
----------------------------------------------------\
-- CROSSHAIR PART (client-only)\
----------------------------------------------------\
local CROSSHAIR_IMAGE = \"rbxasset://textures/GunCursor.png\"\
local CROSSHAIR_MAX_DIST = 20\
local CROSSHAIR_MIN_DIST = 3\
local CROSSHAIR_SIZE = Vector3.new(1.5, 1.5, 0.05)\
local CROSSHAIR_OFFSET = 0.05\
\
local crosshair\
local crosshairConn\
\
local crosshairParams = RaycastParams.new()\
crosshairParams.FilterType = Enum.RaycastFilterType.Exclude\
\
local function updateCrosshair()\
	if not crosshair or not barrel then return end\
\
	local filter = {gun, camera, crosshair}\
	if player.Character then table.insert(filter, player.Character) end\
	crosshairParams.FilterDescendantsInstances = filter\
\
	local origin = barrel.Position\
	local dir = barrelDirection()\
\
	local hit = workspace:Raycast(origin, dir * CROSSHAIR_MAX_DIST, crosshairParams)\
	local dist = hit and (hit.Position - origin).Magnitude or CROSSHAIR_MAX_DIST\
	dist = math.clamp(dist, CROSSHAIR_MIN_DIST, CROSSHAIR_MAX_DIST)\
\
	local pos = origin + dir * dist - dir * CROSSHAIR_OFFSET\
	crosshair.CFrame = CFrame.lookAt(pos, camera.CFrame.Position)\
end\
\
local function showCrosshair()\
	if crosshair then crosshair:Destroy() end\
	if crosshairConn then crosshairConn:Disconnect() end\
\
	crosshair = Instance.new(\"Part\")\
	crosshair.Name = \"ClientCrosshair\"\
	crosshair.Size = CROSSHAIR_SIZE\
	crosshair.Anchored = true\
	crosshair.CanCollide = false\
	crosshair.CanQuery = false\
	crosshair.CanTouch = false\
	crosshair.CastShadow = false\
	crosshair.Massless = true\
	crosshair.Transparency = 1\
	crosshair.Parent = camera\
\
	local gui = Instance.new(\"SurfaceGui\")\
	gui.Face = Enum.NormalId.Front\
	gui.AlwaysOnTop = true\
	gui.LightInfluence = 0\
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud\
	gui.PixelsPerStud = 100\
	gui.Parent = crosshair\
\
	local img = Instance.new(\"ImageLabel\")\
	img.BackgroundTransparency = 1\
	img.Size = UDim2.fromScale(1, 1)\
	img.Image = CROSSHAIR_IMAGE\
	img.Parent = gui\
\
	updateCrosshair()\
	crosshairConn = RunService.RenderStepped:Connect(updateCrosshair)\
end\
\
local function hideCrosshair()\
	if crosshairConn then\
		crosshairConn:Disconnect()\
		crosshairConn = nil\
	end\
	if crosshair then\
		crosshair:Destroy()\
		crosshair = nil\
	end\
end\
\
----------------------------------------------------\
-- ANIMATIONS (loaded by the server script at runtime)\
----------------------------------------------------\
local animNames = {\
	Kick1 = \"Kickback1\", Kick2 = \"Kickback2\", Kick3 = \"Kickback3\",\
	Idle = \"Idle\", Reload = \"Reload\", Equip = \"Equip\", Sprint = \"Sprint\", Bolt = \"Bolt\",\
	AimIdle = \"AimIdle\", AimShoot1 = \"AimShoot1\", AimShoot2 = \"AimShoot2\", AimShoot3 = \"AimShoot3\",\
	Jam = \"Jam\", Unjam = \"Unjam\", BoltIdle = \"BoltIdle\",\
}\
\
-- One-shot animations are ALWAYS re-sent to the server, even if the client thinks they are playing\
local ONE_SHOT = {\
	Reload = true, Bolt = true, Equip = true, Unjam = true, Jam = true,\
	Kickback1 = true, Kickback2 = true, Kickback3 = true,\
	AimShoot1 = true, AimShoot2 = true, AimShoot3 = true,\
}\
\
do\
	local waited = 0\
	while not gun:GetAttribute(\"AnimsReady\") and waited < 10 do\
		waited += task.wait(0.1)\
	end\
end\
\
local function animLength(name)\
	local safe = name:gsub(\"[^%w_]\", \"_\")\
	return gun:GetAttribute(\"AnimLen_\" .. safe)\
end\
\
local missing = {}\
for _, name in pairs(animNames) do\
	if not animLength(name) then\
		table.insert(missing, name)\
	end\
end\
if #missing > 0 then\
	warn(\"[Gun] No animation defined for: \" .. table.concat(missing, \", \"))\
end\
\
local function makeTrack(key)\
	local name = animNames[key]\
	local length = animLength(name)\
	if not length then return nil end\
	return {Name = name, Length = length, IsPlaying = false}\
end\
\
local tracks = {}\
\
local shootAnimIndex = 1\
local aimShootIndex = 1\
\
-- Sounds\
local sounds = gun:WaitForChild(\"Handle\")\
local equipSound = sounds:WaitForChild(\"Equip\")\
local emptyClickSound = sounds:WaitForChild(\"Click\")\
local fireModeSound = sounds:WaitForChild(\"FireMode\")\
local magOutSound = sounds:WaitForChild(\"MagOutSound\")\
local magInSound = sounds:WaitForChild(\"MagInSound\")\
local boltSound1 = sounds:WaitForChild(\"BoltSound1\")\
local boltSound2 = sounds:WaitForChild(\"BoltSound2\")\
\
-- States\
local canShoot = true\
local coolDown = 0.07\
local ammo = 20\
local maxAmmo = 20\
local isReloading = false\
local isSprinting = false\
local actionBusy = false -- true during equip / reload / bolt / unjam\
local isFullAuto = false\
local firing = false\
local hasPlayedClick = false\
local awaitingBolt = false\
local isAiming = false\
local equipped = false\
local RUN_SPEED_THRESHOLD = 16\
local AIM_SEND_INTERVAL = 0.05\
local lastSentState, lastSentAt = nil, 0\
local stateConn\
local equipToken = 0\
\
-- Jam\
local isJammed = false\
local jamChance = 0.0052\
\
-- Input connections\
local fireDownConn\
local fireUpConn\
local inputBeganConn\
local inputEndedConn\
\
----------------------------------------------------\
-- HELPERS\
----------------------------------------------------\
local function loadTracks()\
	tracks = {}\
	for key in pairs(animNames) do\
		tracks[key] = makeTrack(key)\
	end\
end\
\
local function stopAllAnimations()\
	for _, track in pairs(tracks) do\
		track.IsPlaying = false\
	end\
	animRelay:FireServer(\"\", \"StopAll\")\
end\
\
local function safePlay(track)\
	if not (equipped and track) then return end\
	if ONE_SHOT[track.Name] or not track.IsPlaying then\
		track.IsPlaying = true\
		animRelay:FireServer(track.Name, \"Play\")\
	end\
end\
\
local function currentIdleTrack()\
	if isSprinting then\
		return tracks.Sprint\
	elseif awaitingBolt then\
		return tracks.BoltIdle or tracks.Idle -- empty / bolt not pulled yet\
	elseif isAiming then\
		return tracks.AimIdle\
	else\
		return tracks.Idle\
	end\
end\
\
----------------------------------------------------\
-- RELOAD (always releases its lock, keeps a pending bolt)\
----------------------------------------------------\
local function reload()\
	if not equipped or isReloading or isJammed or actionBusy then return end\
	isReloading = true\
	actionBusy = true\
	stopAllAnimations()\
	setMagReloadEvent:FireServer(true)\
\
	local wasEmpty = ammo == 0\
	local reloadLength = (tracks.Reload and tracks.Reload.Length) or 1.1\
	local myToken = equipToken\
	safePlay(tracks.Reload)\
	magOutSound:Play()\
	task.wait(reloadLength * 0.55)\
	if equipToken == myToken then\
		magInSound:Play()\
		task.wait(reloadLength * 0.45)\
	end\
\
	-- always release the lock, even if unequipped mid-reload\
	isReloading = false\
	actionBusy = false\
	setMagReloadEvent:FireServer(false)\
	if not equipped or equipToken ~= myToken then return end\
\
	ammo = maxAmmo\
	awaitingBolt = awaitingBolt or wasEmpty\
	safePlay(currentIdleTrack())\
end\
\
----------------------------------------------------\
-- SHOOT\
----------------------------------------------------\
local function onActivated()\
	-- bolt not pulled yet: the gun can't fire until you reload (if empty) and then bolt (F)\
	if equipped and awaitingBolt and not isReloading and not actionBusy then\
		if not hasPlayedClick then\
			emptyClickSound:Play()\
			hasPlayedClick = true\
		end\
		return\
	end\
	if not equipped or not canShoot or ammo <= 0 or isReloading or awaitingBolt or isJammed or isSprinting or actionBusy then return end\
\
	local muzzleCF = barrel and barrel.CFrame\
	local origin = muzzleCF and muzzleCF.Position\
	local baseDir = muzzleCF and muzzleCF:VectorToWorldSpace(BARREL_DIR_LOCAL).Unit\
\
	if math.random() < jamChance then\
		isJammed = true\
		canShoot = false\
		stopAllAnimations()\
		safePlay(tracks.Jam)\
		emptyClickSound:Play()\
		return\
	end\
\
	canShoot = false\
\
	if origin and baseDir then\
		local spreadAngle = 0.12\
		local spreadX = math.rad((math.random() - 0.5) * spreadAngle)\
		local spreadY = math.rad((math.random() - 0.5) * spreadAngle)\
		local lookCFrame = CFrame.lookAt(origin, origin + baseDir)\
		local shotDir = (lookCFrame * CFrame.Angles(spreadY, spreadX, 0)).LookVector\
\
		re:FireServer(origin + shotDir * 1000, origin)\
	end\
\
	stopAllAnimations()\
	local shootTrack\
	if isAiming then\
		shootTrack = ({tracks.AimShoot1, tracks.AimShoot2, tracks.AimShoot3})[aimShootIndex]\
		aimShootIndex = aimShootIndex % 3 + 1\
	else\
		shootTrack = ({tracks.Kick1, tracks.Kick2, tracks.Kick3})[shootAnimIndex]\
		shootAnimIndex = shootAnimIndex % 3 + 1\
	end\
	safePlay(shootTrack)\
\
	ammo -= 1\
	if ammo <= 0 then\
		ammo = 0\
		awaitingBolt = true -- last round fired: go to BoltIdle until the bolt is pulled\
	end\
	task.wait(coolDown)\
	if not equipped then return end\
	canShoot = true\
	-- don't cut a reload/bolt that was started during the cooldown\
	if not actionBusy and not isReloading then\
		safePlay(currentIdleTrack())\
	end\
end\
\
----------------------------------------------------\
-- MOVE STATE + AIM\
----------------------------------------------------\
local function updateState()\
	if not equipped then return end\
	local char = player.Character\
	local hum = char and char:FindFirstChildOfClass(\"Humanoid\")\
	if not hum then return end\
\
	local moveState\
	if hum.MoveDirection.Magnitude < 0.1 then\
		moveState = \"idle\"\
	elseif hum.WalkSpeed <= RUN_SPEED_THRESHOLD then\
		moveState = \"walk\"\
	else\
		moveState = \"run\"\
	end\
\
	local sprintingNow = (moveState == \"run\")\
	if sprintingNow ~= isSprinting then\
		isSprinting = sprintingNow\
		if not actionBusy and not isReloading and canShoot and not isJammed then\
			stopAllAnimations()\
			safePlay(currentIdleTrack())\
		end\
	end\
\
	local stateName\
	if isSprinting then\
		stateName = \"sprint\"\
	elseif isAiming then\
		stateName = \"ads\"\
	else\
		stateName = moveState\
	end\
\
	local now = os.clock()\
	if stateName ~= lastSentState or now - lastSentAt >= AIM_SEND_INTERVAL then\
		lastSentState = stateName\
		lastSentAt = now\
		local ray = camera:ScreenPointToRay(mouse.X, mouse.Y)\
		local pitch = math.asin(math.clamp(ray.Direction.Y, -1, 1))\
		aimRelay:FireServer(pitch, stateName)\
	end\
end\
\
----------------------------------------------------\
-- EQUIP\
----------------------------------------------------\
local function onEquipped()\
	equipped = true\
	equipToken += 1\
	local myToken = equipToken\
\
	local char = player.Character or player.CharacterAdded:Wait()\
	char:WaitForChild(\"Humanoid\")\
	if equipToken ~= myToken then return end\
\
	-- clean slate every equip, so nothing stays locked from a previous hold\
	isReloading = false\
	isJammed = false\
	awaitingBolt = awaitingBolt -- a pending bolt survives holstering\
	canShoot = true\
\
	loadTracks()\
	showCrosshair()\
	UIS.MouseIconEnabled = false\
\
	if stateConn then stateConn:Disconnect() end\
	lastSentState = nil\
	stateConn = RunService.RenderStepped:Connect(updateState)\
	updateCrosshair()\
	actionBusy = true\
	stopAllAnimations()\
	equipSound:Play()\
	safePlay(tracks.Equip)\
	task.wait(tracks.Equip and tracks.Equip.Length or 0)\
	if not equipped or equipToken ~= myToken then return end\
	actionBusy = false\
	safePlay(currentIdleTrack())\
\
	------------------------------------------------\
	-- FIRE INPUT\
	------------------------------------------------\
	fireDownConn = mouse.Button1Down:Connect(function()\
		if not equipped then return end\
		firing = true\
\
		if isFullAuto then\
			task.spawn(function()\
				while firing and equipped do\
					if ammo > 0 then\
						onActivated()\
					elseif not hasPlayedClick then\
						emptyClickSound:Play()\
						hasPlayedClick = true\
					end\
					task.wait(coolDown)\
				end\
			end)\
		else\
			if ammo > 0 then\
				onActivated()\
			else\
				emptyClickSound:Play()\
			end\
		end\
	end)\
\
	fireUpConn = mouse.Button1Up:Connect(function()\
		firing = false\
		hasPlayedClick = false\
	end)\
\
	------------------------------------------------\
	-- INPUT\
	------------------------------------------------\
	inputBeganConn = UIS.InputBegan:Connect(function(input, gp)\
		if gp or not equipped then return end\
\
		if input.KeyCode == Enum.KeyCode.R then\
			reload()\
\
		elseif input.KeyCode == Enum.KeyCode.G then\
			isFullAuto = not isFullAuto\
			fireModeSound:Play()\
\
		elseif input.KeyCode == Enum.KeyCode.F then\
			if isJammed and not actionBusy then\
				isJammed = false\
				actionBusy = true\
				stopAllAnimations()\
				safePlay(tracks.Unjam)\
				boltSound1:Play()\
				task.wait(tracks.Unjam and tracks.Unjam.Length or 0)\
				actionBusy = false\
				if equipped then\
					canShoot = true\
					safePlay(currentIdleTrack())\
				end\
\
			elseif awaitingBolt and ammo > 0 and not actionBusy and not isReloading then\
				awaitingBolt = false\
				actionBusy = true\
				stopAllAnimations()\
				safePlay(tracks.Bolt)\
\
				local d = tracks.Bolt and tracks.Bolt.Length or 0\
				task.delay(d / 3, function()\
					if equipped then\
						boltSound2:Play()\
						task.delay(0.4, function()\
							if equipped then\
								boltSound2:Play()\
							end\
						end)\
					end\
				end)\
\
				task.wait(d)\
				actionBusy = false\
				if equipped then\
					safePlay(currentIdleTrack())\
				end\
			end\
\
		elseif input.UserInputType == Enum.UserInputType.MouseButton2 then\
			isAiming = true\
			if not isSprinting and not isReloading and not actionBusy then\
				stopAllAnimations()\
				safePlay(currentIdleTrack())\
			end\
		end\
	end)\
\
	inputEndedConn = UIS.InputEnded:Connect(function(input)\
		if not equipped then return end\
		if input.UserInputType == Enum.UserInputType.MouseButton2 then\
			isAiming = false\
			if not isSprinting and not isReloading and not actionBusy then\
				stopAllAnimations()\
				safePlay(currentIdleTrack())\
			end\
		end\
	end)\
end\
\
----------------------------------------------------\
-- UNEQUIP\
----------------------------------------------------\
gun.Equipped:Connect(onEquipped)\
\
gun.Destroying:Connect(function()\
	UIS.MouseIconEnabled = true\
end)\
\
gun.Unequipped:Connect(function()\
	equipped = false\
	equipToken += 1\
	isSprinting = false\
	actionBusy = false\
	isReloading = false\
	if stateConn then\
		stateConn:Disconnect()\
		stateConn = nil\
	end\
	firing = false\
	isAiming = false\
	isJammed = false\
	canShoot = true\
\
	for _, conn in ipairs({fireDownConn, fireUpConn, inputBeganConn, inputEndedConn}) do\
		if conn then conn:Disconnect() end\
	end\
	fireDownConn, fireUpConn, inputBeganConn, inputEndedConn = nil, nil, nil, nil\
\
	hideCrosshair()\
	UIS.MouseIconEnabled = true\
	stopAllAnimations()\
end)" end)
I[897] = Instance.new("RemoteEvent")
I[897].Name = "AnimRelay"
I[898] = Instance.new("Script")
I[898].Name = "Damage"
set(I[898], "Source", "")
pcall(function() I[898].Source ..= "-- SERVER (Script inside the gun Tool)\
-- Self-contained: needs only the parts listed in the setup check below, all inside the gun.\
-- Animations are played HERE (server-side pose engine) so every player sees them.\
-- The animation CFrames are defined inside this script (see ANIMATIONS), so nothing has to be\
-- run in the command bar and the gun works as a Toolbox model.\
task.wait(.1)\
local gun = script.Parent\
local debris = game:GetService(\"Debris\")\
local replicatedStorage = game:GetService(\"ReplicatedStorage\")\
\
----------------------------------------------------\
-- SELF-CONTAINED SETUP (so the gun works when taken from the Toolbox)\
----------------------------------------------------\
-- Remotes are created here if they are missing, so nothing has to be added by hand.\
local function ensureRemote(name)\
	local r = gun:FindFirstChild(name)\
	if not r then\
		r = Instance.new(\"RemoteEvent\")\
		r.Name = name\
		r.Parent = gun\
	end\
	return r\
end\
\
local re = ensureRemote(\"RemoteEvent\")\
local setMagReloadEvent = ensureRemote(\"MagStuffRemote\")\
local aimRelay = ensureRemote(\"AimRelay\") -- client -> server: aim pitch + movement state\
\
-- Effect templates live INSIDE the gun (GunParts folder). A copy in ReplicatedStorage.GunParts\
-- is still accepted so older setups keep working.\
local gunPartsFolder = gun:FindFirstChild(\"GunParts\") or replicatedStorage:FindFirstChild(\"GunParts\")\
\
-- Check everything the gun needs and say exactly what is missing instead of hanging\
local function find(root, path)\
	local obj = root\
	for part in string.gmatch(path, \"[^%.]+\") do\
		obj = obj and obj:FindFirstChild(part)\
	end\
	return obj\
end\
\
local missing = {}\
if not gunPartsFolder then\
	table.insert(missing, \"GunParts (folder inside the gun)\")\
end\
for _, path in ipairs({\
	\"Handle.GunShot\", \"Handle.GunShotClose\", \"Handle.GunShotFar\",\
	\"MuzzleFlash.PE1\", \"MuzzleFlash.PE2\", \"MuzzleFlash.PE3\", \"MuzzleFlash.PE4\",\
	\"Barrel.Att0\", \"Barrel.Att1\", \"Barrel.Beam\",\
	\"Mag\",\
	}) do\
	if not find(gun, path) then\
		table.insert(missing, path)\
	end\
end\
if gunPartsFolder then\
	for _, name in ipairs({\"DustPart\", \"BulletHolePart\", \"Shell762U\"}) do\
		if not gunPartsFolder:FindFirstChild(name) then\
			table.insert(missing, \"GunParts.\" .. name)\
		end\
	end\
end\
if #missing > 0 then\
	warn(\"[Gun] '\" .. gun.Name .. \"' is missing: \" .. table.concat(missing, \", \") .. \". The gun is disabled until these exist.\")\
	return\
end\
\
local bang = gun.Handle.GunShot\
local bangClose = gun.Handle.GunShotClose\
local bangFar = gun.Handle.GunShotFar\
local flash = gun.MuzzleFlash.PE1\
local flash2 = gun.MuzzleFlash.PE2\
local flash3 = gun.MuzzleFlash.PE3\
local flash4 = gun.MuzzleFlash.PE4\
local gunpart = gun.Barrel\
local att0 = gunpart.Att0\
local att1 = gunpart.Att1\
local beam = gunpart.Beam\
local dustPartTemplate = gunPartsFolder.DustPart\
local bulletHoleTemplate = gunPartsFolder.BulletHolePart\
local shellTemplate = gunPartsFolder.Shell762U\
local mag = gun.Mag\
\
----------------------------------------------------\
-- SERVER-SIDE POSE ENGINE\
-- Plays the animation data (ANIMS) by lerping each joint's\
-- C0 every frame ON THE SERVER, so the movement replicates to every player.\
-- (Motor6D.C0 replicates; Motor6D.Transform does not.)\
----------------------------------------------------\
local RunService = game:GetService(\"RunService\")\
local TweenService = game:GetService(\"TweenService\")\
\
local FADE = 0.1 -- seconds to blend an animation in/out\
-- Non-looping animations with these names freeze on their last pose until stopped\
local HOLD_LAST = {Idle = true, AimIdle = true, Jam = true, BoltIdle = true}\
\
-- Client -> server: gun.AnimRelay  (client says which animation to play/stop)\
local animRelay = gun:FindFirstChild(\"AnimRelay\")\
if not animRelay then\
	animRelay = Instance.new(\"RemoteEvent\")\
	animRelay.Name = \"AnimRelay\"\
	animRelay.Parent = gun\
end\
\
----------------------------------------------------\
-- ANIMATIONS: the CFrames live right here in the script.\
-- A pose is a CFrame applied on top of a joint (the same values an exported animation holds).\
-- Edit the numbers below to change how the gun moves; nothing else is needed.\
--   C(x, y, z, rxDeg, ryDeg, rzDeg)  builds a pose CFrame\
--   \"Right Arm\" / \"Left Arm\" poses move the shoulders, \"Handle\" the gun grip, \"Bolt\" the bolt\
-- (Optional: a ModuleScript or KeyframeSequence inside gun.Animations with the same name as one\
--  of these replaces it.)\
----------------------------------------------------\
local ACTION = Enum.AnimationPriority.Action.Value\
local ACTION2 = Enum.AnimationPriority.Action2.Value\
\
-- Tuning\
local SPRINT_LOWER_DEG = 35   -- how far the arms drop in the sprint pose (bigger = muzzle lower)\
local SPRINT_BOB = 0.06       -- studs the arms bob while sprinting\
local SPRINT_CYCLE = 0.6      -- seconds for one bob\
local AIM_RAISE_DEG = 6       -- extra arm elevation when aiming\
local KICK_DEG = {4, 5, 3.5}  -- muzzle climb of shot 1..3 (aimed shots use 60% of this)\
local KICK_UP = 0.03          -- studs the arms jump on each shot\
\
local function C(x, y, z, rx, ry, rz)\
	return CFrame.new(x, y, z) * CFrame.Angles(math.rad(rx or 0), math.rad(ry or 0), math.rad(rz or 0))\
end\
\
local function key(t, cf, w)\
	return {time = t, cf = cf, w = w or 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In}\
end\
\
-- finishes an animation: sorts every joint's keys and works out the length\
local function finish(parts, loop, priority)\
	local length = 0\
	for _, list in pairs(parts) do\
		table.sort(list, function(a, b) return a.time < b.time end)\
		if list[#list].time > length then length = list[#list].time end\
	end\
	return {length = length, loop = loop, priority = priority, parts = parts}\
end\
\
-- The hold pose: both hands on the gun\
local HOLD_R = C(0, -1.15, -0.54, -8.44, 10.54, 118.8)\
local HOLD_L = C(-1.33, -0.92, -0.98, 15.86, -32.44, -127.8)\
\
local function sign(x)\
	if x > 0 then return 1 elseif x < 0 then return -1 end\
	return 0\
end\
\
-- raise (+deg) or lower (-deg) an arm from the hold pose\
local function raise(cf, deg, side)\
	local rx, ry, rz = cf:ToEulerAnglesXYZ()\
	local s = sign(rz)\
	if s == 0 then s = side end\
	return CFrame.new(cf.Position) * CFrame.Angles(rx, ry, rz + s * math.rad(deg))\
end\
\
-- Arms-only animation built from the hold pose.\
-- frames = {{time, r = right arm deg, l = left arm deg, ry = right y shift, ly = left y shift}, ...}\
local function hands(loop, priority, frames)\
	local right, left = {}, {}\
	for _, f in ipairs(frames) do\
		table.insert(right, key(f[1], raise(HOLD_R, f.r or 0, 1) + Vector3.new(0, f.ry or 0, 0)))\
		table.insert(left, key(f[1], raise(HOLD_L, f.l or 0, -1) + Vector3.new(0, f.ly or 0, 0)))\
	end\
	return finish({[\"Right Arm\"] = right, [\"Left Arm\"] = left}, loop, priority)\
end\
\
local DEFAULT_ANIMS = {}\
\
-- SPRINT: arms lowered, small bob, loops\
do\
	local frames = {}\
	for i = 0, 6 do\
		local s = math.sin(2 * math.pi * i / 6)\
		table.insert(frames, {\
			SPRINT_CYCLE * i / 6,\
			r = -SPRINT_LOWER_DEG + 1.5 * s, l = -SPRINT_LOWER_DEG + 1.5 * s,\
			ry = SPRINT_BOB * s, ly = SPRINT_BOB * s,\
		})\
	end\
	DEFAULT_ANIMS.Sprint = hands(true, ACTION, frames)\
end\
\
DEFAULT_ANIMS.Idle = hands(true, ACTION, {\
	{0},\
	{1, r = 0.6, l = 0.6, ry = 0.03, ly = 0.03},\
	{2},\
})\
\
DEFAULT_ANIMS.AimIdle = hands(true, ACTION, {\
	{0, r = AIM_RAISE_DEG, l = AIM_RAISE_DEG},\
	{1, r = AIM_RAISE_DEG + 0.4, l = AIM_RAISE_DEG + 0.4, ry = 0.015, ly = 0.015},\
	{2, r = AIM_RAISE_DEG, l = AIM_RAISE_DEG},\
})\
\
DEFAULT_ANIMS.Equip = hands(false, ACTION2, {\
	{0, r = -60, l = -60},\
	{0.2, r = -25, l = -25},\
	{0.4},\
})\
\
-- SHOTS: Kickback1-3 from the hip, AimShoot1-3 while aiming\
for i = 1, 3 do\
	local sideways = (i % 2 == 0) and -1 or 1\
	local function kick(scale, base)\
		local k = KICK_DEG[i] * scale\
		return hands(false, ACTION2, {\
			{0, r = base, l = base},\
			{0.03, r = base + k + sideways, l = base + k - sideways, ry = KICK_UP, ly = KICK_UP},\
			{0.14, r = base, l = base},\
		})\
	end\
	DEFAULT_ANIMS[\"Kickback\" .. i] = kick(1, 0)\
	DEFAULT_ANIMS[\"AimShoot\" .. i] = kick(0.6, AIM_RAISE_DEG)\
end\
\
DEFAULT_ANIMS.Reload = hands(false, ACTION2, {\
	{0},\
	{0.25, l = -45},\
	{0.55, l = -55, r = -6},\
	{0.85, l = -30, r = -3},\
	{1.1},\
})\
\
DEFAULT_ANIMS.Jam = hands(false, ACTION2, {\
	{0},\
	{0.15, r = 8, l = 8},\
})\
\
DEFAULT_ANIMS.Unjam = hands(false, ACTION2, {\
	{0, r = 8, l = 8},\
	{0.2, r = -12},\
	{0.45},\
})\
\
-- BOLT: both arms, the gun grip (Handle) and the bolt itself. Exact keyframes of your export.\
DEFAULT_ANIMS.Bolt = finish({\
	[\"Right Arm\"] = {\
		key(0,    C(0, -1.15, -0.54, -8.44, 10.54, 118.8)),\
		key(0.08, C(0.31, -0.66, -0.23, -11.81, 14.07, 119.06)),\
		key(0.13, C(0.38, -0.47, -0.46, -8.35, 6.35, 118.17)),\
		key(0.23, C(0.35, -0.5, -0.71, -8.98, 5.41, 124.39)),\
		key(0.33, C(-0.08, -0.79, -0.62, -8.98, 5.41, 124.39)),\
		key(0.47, C(-0.08, -0.79, -0.62, -9.1, -10.65, 121.84)),\
		key(0.67, C(0, -1.15, -0.54, -8.44, 10.54, 118.8)),\
	},\
	[\"Left Arm\"] = {\
		key(0,    C(-1.33, -0.92, -0.98, 15.86, -32.44, -127.8)),\
		key(0.13, C(-1.47, -0.75, -0.87, -4.06, -48.19, -145.22)),\
		key(0.33, C(-1.47, -0.85, -0.9, 4.97, -39.11, -139.17)),\
		key(0.5,  C(-1.36, -1.01, -0.85, 15.57, -30.73, -133.08)),\
		key(0.67, C(-1.33, -0.92, -0.98, 15.86, -32.44, -127.8)),\
	},\
	[\"Handle\"] = {\
		key(0,    C(0, 0, 0)),\
		key(0.13, C(-0.16, -0.16, 0.64, -5.07, -5.34, 1.76)),\
		key(0.33, C(-0.23, -0.46, 0.26, -10.65, -11.51, 3.18)),\
		key(0.5,  C(-0.29, -0.4, 0.05, -10.49, 21.78, -2.83)),\
		key(0.67, C(0, 0, 0)),\
	},\
	[\"Bolt\"] = {\
		key(0,    C(0, 0, 0)),\
		key(0.13, C(0, 0, 0)),\
		key(0.33, C(0.49, 0, 0)),\
		key(0.5,  C(0, 0, 0)),\
		key(0.67, C(0, 0, 0)),\
	},\
}, false, ACTION2)\
\
\
\
-- >>> CMD ANIM: AimShoot2\
DEFAULT_ANIMS.AimShoot2 = finish({\
	[\"Bolt\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(0.55717, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Head\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, -8.92491, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0, 0, 0, 0, -8.92491, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, 0.09676, -1.29232, 25.3672, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-1.42828, 0.0968, -1.29234, 9.29401, -27.378, -113.63643), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.1, cf = C(-1.42828, -0.12857, -1.29234, 23.36976, -24.08525, -102.52256), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(-1.67505, 0.09676, -1.29232, 25.3672, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.14124, -0.8015, -2.20359, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-0.11574, -0.14123, -0.80151, 7.34663, -1.88664, 109.02179), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.1, cf = C(-0.11577, -0.14124, -0.80148, -2.25003, -2.02132, 98.48218), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(0.13103, -0.14124, -0.8015, -2.20359, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: AimShoot2\
\
-- >>> CMD ANIM: Reload\
DEFAULT_ANIMS.Reload = finish({\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.16667, cf = C(-1.65812, -1.34737, -0.589, -15.91667, -65.4282, -129.81832), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(-1.71332, -1.44405, -0.68696, -31.27395, -57.63641, -143.36806), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.36667, cf = C(-1.71331, -1.78, -0.68697, -31.27395, -57.63641, -143.36806), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.48333, cf = C(-0.97078, -1.04104, -0.36161, 8.85711, -32.2937, -100.08043), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.6, cf = C(-0.16165, -1.04105, 0.30765, -21.98028, -75.8061, -127.11399), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.73333, cf = C(-0.97078, -1.04104, -0.36161, 8.85711, -32.2937, -100.08043), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.86667, cf = C(-1.71331, -1.78, -0.68697, -31.27395, -57.63641, -143.36806), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.96667, cf = C(-1.71332, -1.44405, -0.68696, -31.27395, -57.63641, -143.36806), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 1.06667, cf = C(-1.37569, -1.15248, -0.58905, -15.91667, -65.4282, -129.81832), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 1.2, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Mag\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.16667, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(-0.11114, -0.17307, 0, 0, 0, -20.38899), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.36667, cf = C(-0.04504, -0.53518, 0.12521, 0.00001, 0, -11.23961), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.48333, cf = C(-0.06105, 0.09808, 0.78144, -5.88992, 12.67684, 22.20704), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.6, cf = C(1.58511, 0.58895, 0.64875, 39.02571, -58.21024, 44.42371), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.73333, cf = C(-0.06105, 0.09808, 0.78144, -5.88992, 12.67684, 22.20704), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.86667, cf = C(-0.04504, -0.53518, 0.12521, 0.00001, 0, -11.23961), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.96667, cf = C(-0.11114, -0.17307, 0, 0, 0, -20.38899), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 1.06667, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.16667, cf = C(0.60767, -1.24059, -0.24662, -19.21641, -2.07186, 109.08677), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.36667, cf = C(0.60767, -1.24059, -0.24662, -19.21641, -2.07186, 112.79549), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.51667, cf = C(0.60767, -1.24059, -0.24662, -23.13026, -3.70741, 112.59809), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.6, cf = C(0.60767, -1.24059, -0.24662, -19.21641, -2.07186, 109.08677), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 1.2, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: Reload\
\
-- >>> CMD ANIM: Bolt\
DEFAULT_ANIMS.Bolt = finish({\
	[\"Bolt\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.2, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(0.40952, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.33333, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Charging Handle\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.2, cf = C(0.02059, -0.01346, 0.04744, 179.99999, 85.67722, -180.00001), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(0.50221, -0.01346, 0.06624, -0.00001, 84.24286, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.35, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Charging Tube\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.2, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(0.40952, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.33333, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(-1.67501, -0.38906, -0.93594, 54.57142, -43.82364, -92.93827), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.2, cf = C(-1.67501, -0.38906, -0.93594, 54.57142, -43.82364, -98.28387), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(-1.18804, -0.56271, -0.93597, 53.94836, -46.7551, -98.72681), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.33333, cf = C(-0.81903, -0.5627, -0.48447, 56.33548, -33.67342, -102.57836), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.5, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0.13103, -0.82513, -0.40969, 15.58665, 3.93388, 99.19822), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.5, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: Bolt\
\
-- >>> CMD ANIM: Sprint\
DEFAULT_ANIMS.Sprint = finish({\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(0.00003, -0.15935, 0.00002, 37.73943, 24.71725, -52.91822), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.46494, -0.38038, 0.4101, -52.36727, 72.66521, 118.51434), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, true, ACTION)\
-- <<< CMD ANIM: Sprint\
\
-- >>> CMD ANIM: Unjam\
DEFAULT_ANIMS.Unjam = finish({\
	[\"Bolt\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.2, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(0.40952, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.33333, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Charging Handle\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.2, cf = C(0.02059, -0.01346, 0.04744, 179.99999, 85.67722, -180.00001), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(0.50221, -0.01346, 0.06624, -0.00001, 84.24286, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.35, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Charging Tube\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.2, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(0.40952, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.33333, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(-1.67501, -0.38906, -0.93594, 54.57142, -43.82364, -92.93827), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.2, cf = C(-1.67501, -0.38906, -0.93594, 54.57142, -43.82364, -98.28387), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.26667, cf = C(-1.18804, -0.56271, -0.93597, 53.94836, -46.7551, -98.72681), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.33333, cf = C(-0.81903, -0.5627, -0.48447, 56.33548, -33.67342, -102.57836), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.5, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0.13103, -0.82513, -0.40969, 15.58665, 3.93388, 99.19822), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.5, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: Unjam\
\
-- >>> CMD ANIM: Jam\
DEFAULT_ANIMS.Jam = finish({\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, true, ACTION)\
-- <<< CMD ANIM: Jam\
\
-- >>> CMD ANIM: AimIdle\
DEFAULT_ANIMS.AimIdle = finish({\
	[\"Head\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, -8.92491, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, 0.09676, -1.29232, 25.3672, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.14124, -0.8015, -2.20359, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, true, ACTION)\
-- <<< CMD ANIM: AimIdle\
\
-- >>> CMD ANIM: Kickback1\
DEFAULT_ANIMS.Kickback1 = finish({\
	[\"Bolt\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(0.30943, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-1.35345, -0.51205, -1.68414, 37.97498, -29.64272, -107.49609), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(-1.83817, -0.73185, -1.53293, 43.8785, -18.10715, -93.04824), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.18333, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-0.19067, -0.82513, -0.40965, -18.87008, -4.2398, 106.06619), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0.29401, -0.82513, -0.40967, -19.32244, -0.21359, 94.47009), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.18333, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: Kickback1\
\
-- >>> CMD ANIM: Kickback2\
DEFAULT_ANIMS.Kickback2 = finish({\
	[\"Bolt\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(0.30943, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-1.35347, -0.51204, -1.68413, 23.95617, -29.64272, -107.49609), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(-1.83817, -0.73185, -1.53293, 43.8785, -18.10715, -93.04824), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.18333, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-0.19066, -0.82512, -0.40962, -4.85126, -4.2398, 106.06619), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0.29401, -0.82513, -0.40967, -19.32244, -0.21359, 94.47009), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.18333, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: Kickback2\
\
-- >>> CMD ANIM: Kickback3\
DEFAULT_ANIMS.Kickback3 = finish({\
	[\"Bolt\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(0.30943, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-1.35347, -0.51203, -1.68413, 48.34471, -29.64272, -107.49609), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(-1.83817, -0.73185, -1.53293, 43.8785, -18.10715, -93.04824), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.18333, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-0.19068, -0.82511, -0.40963, -29.23981, -4.2398, 106.06619), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0.29401, -0.82513, -0.40967, -19.32244, -0.21359, 94.47009), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.18333, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: Kickback3\
\
-- >>> CMD ANIM: AimShoot1\
DEFAULT_ANIMS.AimShoot1 = finish({\
	[\"Bolt\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(0.55717, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Head\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, -8.92491, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{" end)
end
return function(I, set, CS, ROOT_PARENT)
pcall(function() I[898].Source ..= "time = 0.11667, cf = C(0, 0, 0, 0, -8.92491, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, 0.09676, -1.29232, 25.3672, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-1.42829, 0.09676, -1.2923, 20.11044, -26.81634, -110.09587), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.1, cf = C(-1.42828, -0.12857, -1.29234, 23.36976, -24.08525, -102.52256), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(-1.67505, 0.09676, -1.29232, 25.3672, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.14124, -0.8015, -2.20359, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-0.11576, -0.14124, -0.80149, -1.97255, -2.29291, 105.8441), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.1, cf = C(-0.11577, -0.14124, -0.80148, -2.25003, -2.02132, 98.48218), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(0.13103, -0.14124, -0.8015, -2.20359, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: AimShoot1\
\
-- >>> CMD ANIM: AimShoot3\
DEFAULT_ANIMS.AimShoot3 = finish({\
	[\"Bolt\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(0.55717, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Head\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, -8.92491, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.11667, cf = C(0, 0, 0, 0, -8.92491, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, 0.09676, -1.29232, 25.3672, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-1.42829, 0.09677, -1.29228, 29.18727, -26.81634, -110.09587), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.1, cf = C(-1.42828, -0.12857, -1.29234, 23.36976, -24.08525, -102.52256), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(-1.67505, 0.09676, -1.29232, 25.3672, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.14124, -0.8015, -2.20359, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.05, cf = C(-0.11575, -0.14124, -0.80145, -11.04938, -2.29291, 105.8441), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.1, cf = C(-0.11577, -0.14124, -0.80148, -2.25003, -2.02132, 98.48218), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.15, cf = C(0.13103, -0.14124, -0.8015, -2.20359, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: AimShoot3\
\
-- >>> CMD ANIM: Idle\
DEFAULT_ANIMS.Idle = finish({\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, true, ACTION)\
-- <<< CMD ANIM: Idle\
\
-- >>> CMD ANIM: Equip\
DEFAULT_ANIMS.Equip = finish({\
	[\"Handle\"] = {\
		{time = 0, cf = C(0.11133, -0.04782, -0.06399, 76.82404, -9.42455, 1.93179), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.13333, cf = C(-0.06355, -0.3233, -0.40304, 68.27226, 14.90732, -25.45682), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.41667, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.63333, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Left Arm\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.13333, cf = C(-0.40552, -0.20463, -0.4266, 31.0038, -29.8635, -51.47608), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.33333, cf = C(-1.01379, -0.51157, -1.06649, 36.19226, -29.67611, -27.4318), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.63333, cf = C(-1.67505, -0.58713, -1.6841, 42.38002, -21.95593, -97.41855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
	[\"Right Arm\"] = {\
		{time = 0, cf = C(0, 0, 0, 0, 0, 0), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.13333, cf = C(-0.37406, -0.45117, 0, 0, 0, 50.33855), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
		{time = 0.63333, cf = C(0.13103, -0.82513, -0.40969, -19.21641, -2.07186, 99.78257), w = 1, style = Enum.EasingStyle.Linear, dir = Enum.EasingDirection.In},\
	},\
}, false, ACTION)\
-- <<< CMD ANIM: Equip\
\
----------------------------------------------------\
-- ANIMATION TABLE: the defaults above, plus optional replacements from gun.Animations\
-- Each child of gun.Animations can be a ModuleScript (exported keyframe table) or a\
-- KeyframeSequence; its name is the animation it replaces.\
----------------------------------------------------\
local ANIMS = {}\
for name, anim in pairs(DEFAULT_ANIMS) do\
	ANIMS[name] = anim\
end\
\
local function mapStyle(name)\
	if name == \"Constant\" then return \"Constant\" end\
	if name == \"CubicV2\" then return Enum.EasingStyle.Cubic end\
	local ok, result = pcall(function() return Enum.EasingStyle[name] end)\
	return (ok and result) or Enum.EasingStyle.Linear\
end\
\
local function mapDirection(name)\
	local ok, result = pcall(function() return Enum.EasingDirection[name] end)\
	return (ok and result) or Enum.EasingDirection.In\
end\
\
local function enumName(v, default)\
	if typeof(v) == \"EnumItem\" then return v.Name end\
	return default\
end\
\
local function addPose(parts, partName, time, cf, w, styleName, dirName)\
	local list = parts[partName]\
	if not list then\
		list = {}\
		parts[partName] = list\
	end\
	table.insert(list, {\
		time = time,\
		cf = cf,\
		w = w,\
		style = mapStyle(styleName),\
		dir = mapDirection(dirName),\
	})\
end\
\
-- from a ModuleScript's returned table (the exported keyframe format)\
local function readModule(data)\
	local parts, length = {}, 0\
\
	local function walk(poses, time)\
		for name, pd in pairs(poses) do\
			local w = pd.Weight or 1\
			if w > 0 then\
				addPose(parts, name, time, pd.CFrame or CFrame.new(), w,\
					enumName(pd.EasingStyle, \"Linear\"), enumName(pd.EasingDirection, \"In\"))\
			end\
			if pd.SubPoses then walk(pd.SubPoses, time) end\
		end\
	end\
\
	for time, frame in pairs(data.Keyframes or {}) do\
		if time > length then length = time end\
		walk(frame.Poses or {}, time)\
	end\
\
	return {\
		length = length,\
		loop = data.Loop == true,\
		priority = (typeof(data.Priority) == \"EnumItem\") and data.Priority.Value or Enum.AnimationPriority.Action.Value,\
		parts = parts,\
	}\
end\
\
-- from a KeyframeSequence instance\
local function readSequence(seq)\
	local parts, length = {}, 0\
\
	local function walk(parent, time)\
		for _, child in ipairs(parent:GetChildren()) do\
			if child:IsA(\"Pose\") then\
				if child.Weight > 0 then\
					addPose(parts, child.Name, time, child.CFrame, child.Weight,\
						child.EasingStyle.Name, child.EasingDirection.Name)\
				end\
				walk(child, time)\
			end\
		end\
	end\
\
	for _, kf in ipairs(seq:GetChildren()) do\
		if kf:IsA(\"Keyframe\") then\
			if kf.Time > length then length = kf.Time end\
			walk(kf, kf.Time)\
		end\
	end\
\
	return {length = length, loop = seq.Loop, priority = seq.Priority.Value, parts = parts}\
end\
\
do\
	local replaced = 0\
	local folder = gun:FindFirstChild(\"Animations\") -- optional\
	if folder then\
		for _, child in ipairs(folder:GetChildren()) do\
			local ok, anim\
			if child:IsA(\"ModuleScript\") then\
				ok, anim = pcall(function() return readModule(require(child)) end)\
			elseif child:IsA(\"KeyframeSequence\") then\
				ok, anim = pcall(readSequence, child)\
			end\
\
			if ok and anim then\
				for _, list in pairs(anim.parts) do\
					table.sort(list, function(x, y) return x.time < y.time end)\
				end\
				ANIMS[child.Name] = anim\
				replaced += 1\
			elseif ok == false then\
				warn(\"[Gun] Could not read animation '\" .. child.Name .. \"': \" .. tostring(anim))\
			end\
		end\
	end\
\
	-- publish every animation's length so clients can use it without holding the data\
	local count = 0\
	for name, anim in pairs(ANIMS) do\
		count += 1\
		local safe = name:gsub(\"[^%w_]\", \"_\")\
		gun:SetAttribute(\"AnimLen_\" .. safe, anim.length)\
	end\
	gun:SetAttribute(\"AnimsReady\", true)\
\
	print((\"[Gun] Animations ready: %d (%d replaced from gun.Animations)\"):format(count, replaced))\
end\
\
-- Value of one joint's timeline at time t (lerp / tween between surrounding keyframes)\
local function sample(list, t)\
	local n = #list\
	if t <= list[1].time then return list[1].cf, list[1].w end\
	if t >= list[n].time then return list[n].cf, list[n].w end\
\
	for i = 1, n - 1 do\
		local a, b = list[i], list[i + 1]\
		if t >= a.time and t <= b.time then\
			local span = b.time - a.time\
			local alpha = (span > 0) and ((t - a.time) / span) or 1\
			if a.style == \"Constant\" then\
				alpha = 0\
			else\
				alpha = TweenService:GetValue(alpha, a.style, a.dir)\
			end\
			return a.cf:Lerp(b.cf, alpha), a.w + (b.w - a.w) * alpha\
		end\
	end\
	return list[n].cf, list[n].w\
end\
\
local states = setmetatable({}, {__mode = \"k\"}) -- [character] = state\
local running = {}                              -- characters currently being driven\
\
local function getState(character)\
	local st = states[character]\
	if not st then\
		st = {active = {}, joints = {}, jointsAt = 0, origC0 = {}}\
		states[character] = st\
	end\
	return st\
end\
\
----------------------------------------------------\
-- ARM LOCK\
-- While the gun is equipped, each shoulder Motor6D is switched off and replaced by a Weld\
-- with identical C0/C1. The Animator (walk, idle, default tool hold) can only drive\
-- Motor6Ds, so it can no longer move the arms at all. Only the gun animations move them,\
-- by writing the Weld's C0 (which replicates to every player).\
----------------------------------------------------\
local LOCK_PREFIX = \"GunArmLock_\"\
local SHOULDERS = {\"Right Shoulder\", \"Left Shoulder\"} -- R6 joints under Torso\
\
----------------------------------------------------\
-- PROCEDURAL AIM (arms follow where the player aims, head pitches, breathing)\
-- The client sends its aim pitch and state (idle / walk / ads / sprint). Each frame the arm\
-- lock welds are driven toward a target C0 built from that pitch, and the gun animation\
-- poses are applied ON TOP of it (final C0 = aim base * animation pose).\
----------------------------------------------------\
local AIM_SMOOTHNESS = 0.2 -- 0..1, how fast arms/head chase the target (per 1/60 s)\
local NECK_FOLLOW = 0.3    -- how much of the pitch the head takes\
-- pitchOffset: extra rotation (radians). breath: breathing amplitude (studs).\
-- down: arm drop (studs). follow: 0..1, how much of the aim pitch the arms take.\
local AIM_STATES = {\
	idle   = {pitchOffset = 0,    breath = 0.08, down = 0, follow = 1},\
	walk   = {pitchOffset = -0.1, breath = 0.05, down = 0, follow = 1},\
	ads    = {pitchOffset = 0,    breath = 0.02, down = 0, follow = 1},\
	sprint = {pitchOffset = 0,    breath = 0.03, down = 0, follow = 0}, -- the Sprint animation sets the pose\
}\
\
local function lockArms(character)\
	local torso = character and character:FindFirstChild(\"Torso\")\
	if not torso then return end\
	for _, jointName in ipairs(SHOULDERS) do\
		local motor = torso:FindFirstChild(jointName)\
		if motor and motor:IsA(\"Motor6D\") and motor.Part0 and motor.Part1\
			and not torso:FindFirstChild(LOCK_PREFIX .. jointName) then\
			local weld = Instance.new(\"Weld\")\
			weld.Name = LOCK_PREFIX .. jointName\
			weld.Part0 = motor.Part0\
			weld.Part1 = motor.Part1\
			-- RestC0 is set by MoveAnimServer if it has been moving this joint, so the lock\
			-- starts from the true rest pose instead of a half-animated one\
			weld.C0 = motor:GetAttribute(\"RestC0\") or motor.C0\
			weld.C1 = motor.C1\
			weld.Parent = torso\
			motor.Enabled = false\
		end\
	end\
	-- start the procedural aim from the true rest pose of both shoulders and the neck\
	local rightMotor = torso:FindFirstChild(\"Right Shoulder\")\
	local leftMotor = torso:FindFirstChild(\"Left Shoulder\")\
	local neck = torso:FindFirstChild(\"Neck\")\
	if rightMotor and leftMotor and rightMotor:IsA(\"Motor6D\") and leftMotor:IsA(\"Motor6D\") then\
		local st = getState(character)\
		local rightRest = rightMotor:GetAttribute(\"RestC0\") or rightMotor.C0\
		local leftRest = leftMotor:GetAttribute(\"RestC0\") or leftMotor.C0\
		local neckRest\
		if neck and neck:IsA(\"Motor6D\") then\
			neckRest = neck:GetAttribute(\"RestC0\") or neck.C0\
			st.origC0[neck] = neckRest -- so unlockArms puts the head back\
			neck:SetAttribute(\"GunDriven\", true) -- tells MoveAnimServer to leave the neck alone\
		end\
		st.aim = {\
			rightRest = rightRest, leftRest = leftRest, neckRest = neckRest,\
			right = rightRest, left = leftRest, neck = neckRest,\
		}\
		st.aimPitch = 0\
		st.aimState = \"idle\"\
		running[character] = st\
	end\
\
	local st = states[character]\
	if st then st.jointsAt = 0 end -- rebuild the joint map next frame\
end\
\
local function unlockArms(character)\
	if not character then return end\
\
	-- put every joint we moved back to its original C0\
	local st = states[character]\
	if st then\
		for joint, orig in pairs(st.origC0) do\
			if joint.Parent then joint.C0 = orig end\
		end\
		st.origC0 = {}\
		st.active = {}\
		st.aim = nil\
		st.jointsAt = 0\
		running[character] = nil\
	end\
\
	local torso = character:FindFirstChild(\"Torso\")\
	if not torso then return end\
	local neckJoint = torso:FindFirstChild(\"Neck\")\
	if neckJoint then neckJoint:SetAttribute(\"GunDriven\", nil) end\
	for _, jointName in ipairs(SHOULDERS) do\
		local motor = torso:FindFirstChild(jointName)\
		if motor and motor:IsA(\"Motor6D\") then\
			motor.Enabled = true\
		end\
		local weld = torso:FindFirstChild(LOCK_PREFIX .. jointName)\
		if weld then weld:Destroy() end\
	end\
end\
\
-- partName -> the joint that drives it. Lock welds win over (disabled) shoulder Motor6Ds.\
local function refreshJoints(character, st)\
	local now = os.clock()\
	if now - st.jointsAt < 0.5 then return end\
	st.jointsAt = now\
	local joints = {}\
	for _, d in ipairs(character:GetDescendants()) do\
		if d:IsA(\"Motor6D\") and d.Enabled and d.Part1 and not joints[d.Part1.Name] then\
			joints[d.Part1.Name] = d\
		end\
	end\
	for _, d in ipairs(character:GetDescendants()) do\
		if d:IsA(\"Weld\") and d.Name:sub(1, #LOCK_PREFIX) == LOCK_PREFIX and d.Part1 then\
			joints[d.Part1.Name] = d\
		end\
	end\
	st.joints = joints\
end\
\
-- FIXED: a re-requested one-shot (reload, bolt, shots...) removes its old copy and restarts\
-- from the beginning instead of being dropped as \"already playing\".\
local function playAnim(character, name)\
	local c = ANIMS[name]\
	if not c then\
		warn(\"[Gun] No animation named '\" .. name .. \"' in gun.Animations\")\
		return\
	end\
\
	local st = getState(character)\
	for i = #st.active, 1, -1 do\
		local a = st.active[i]\
		if a.name == name then\
			if c.loop or HOLD_LAST[name] then\
				if a.target == 1 then return end -- looping/held: keep the one already running\
			end\
			table.remove(st.active, i) -- one-shot: restart from the beginning\
		end\
	end\
\
	table.insert(st.active, {\
		name = name,\
		c = c,\
		start = os.clock(),\
		fade = 0,\
		target = 1,\
		hold = HOLD_LAST[name] == true,\
	})\
	running[character] = st\
end\
\
local function stopAllAnims(character)\
	local st = character and states[character]\
	if not st then return end\
	for _, a in ipairs(st.active) do\
		a.target = 0\
	end\
end\
\
-- Moves the smoothed aim targets one step and returns {partName = base C0} (or nil if no aim)\
local function updateAim(st, dt)\
	local aim = st.aim\
	if not aim then return nil end\
\
	local cfg = AIM_STATES[st.aimState or \"idle\"] or AIM_STATES.idle\
	local pitch = st.aimPitch or 0\
	local alpha = 1 - (1 - AIM_SMOOTHNESS) ^ (dt * 60) -- frame-rate independent smoothing\
\
	local breath = math.sin(os.clock() * 1.5) * cfg.breath\
	local armPitch = pitch * cfg.follow + cfg.pitchOffset\
	local lift = Vector3.new(0, cfg.down + breath, 0)\
\
	-- pitch is applied before the rest rotation, like CFrame.Angles(pitch, yaw, 0)\
	local rightTarget = CFrame.new(aim.rightRest.Position + lift) * CFrame.Angles(armPitch, 0, 0) * aim.rightRest.Rotation\
	local leftTarget = CFrame.new(aim.leftRest.Position + lift) * CFrame.Angles(armPitch, 0, 0) * aim.leftRest.Rotation\
	aim.right = aim.right:Lerp(rightTarget, alpha)\
	aim.left = aim.left:Lerp(leftTarget, alpha)\
\
	if aim.neckRest then\
		-- head only pitches (no yaw)\
		local neckTarget = aim.neckRest * CFrame.Angles(-pitch * NECK_FOLLOW, 0, 0)\
		aim.neck = aim.neck:Lerp(neckTarget, alpha)\
	end\
\
	return {[\"Right Arm\"] = aim.right, [\"Left Arm\"] = aim.left, [\"Head\"] = aim.neckRest and aim.neck or nil}\
end\
\
local function stepCharacter(character, st, dt)\
	local now = os.clock()\
	local active = st.active\
\
	-- fades, auto-end, removal\
	for i = #active, 1, -1 do\
		local a = active[i]\
		local elapsed = now - a.start\
		if a.target == 1 and not a.c.loop and not a.hold and elapsed >= a.c.length then\
			a.target = 0 -- finished: fade out\
		end\
		if a.fade < a.target then\
			a.fade = math.min(a.target, a.fade + dt / FADE)\
		elseif a.fade > a.target then\
			a.fade = math.max(a.target, a.fade - dt / FADE)\
		end\
		if a.target == 0 and a.fade <= 0 then\
			table.remove(active, i)\
		end\
	end\
\
	-- low priority first, later-started on top\
	-- Idle-type base layers (Idle, AimIdle, Jam) always sit UNDER one-shot actions (shoot, reload,\
	-- bolt, equip), so the idle that is started right after a shot can't hide the shot animation.\
	table.sort(active, function(x, y)\
		if x.hold ~= y.hold then return x.hold end\
		if x.c.priority ~= y.c.priority then return x.c.priority < y.c.priority end\
		return x.start < y.start\
	end)\
\
	refreshJoints(character, st)\
	local aimBase = updateAim(st, dt)\
\
	for partName, joint in pairs(st.joints) do\
		local result = CFrame.new()\
		local touched = false\
\
		for _, a in ipairs(active) do\
			local list = a.c.parts[partName]\
			if list then\
				local t = now - a.start\
				if a.c.loop and a.c.length > 0 then\
					t = t % a.c.length\
				end\
				local cf, w = sample(list, t)\
				result = result:Lerp(cf, math.clamp(w, 0, 1) * a.fade)\
				touched = true\
			end\
		end\
\
		local base = aimBase and aimBase[partName]\
		if base then\
			-- arms and head: procedural aim pose, with the animation pose applied on top\
			joint.C0 = base * result\
		else\
			local orig = st.origC0[joint]\
			if touched then\
				if not orig then\
					orig = joint.C0\
					st.origC0[joint] = orig\
				end\
				-- Transform sits between C0 and C1, so offsetting C0 gives the same result\
				joint.C0 = orig * result\
			elseif orig then\
				joint.C0 = orig -- animation released this joint: put it back\
				st.origC0[joint] = nil\
			end\
		end\
	end\
\
	if #active == 0 and not st.aim and next(st.origC0) == nil then\
		running[character] = nil\
	end\
end\
\
RunService.Heartbeat:Connect(function(dt)\
	for character, st in pairs(running) do\
		if character.Parent == nil then\
			running[character] = nil\
		else\
			stepCharacter(character, st, dt)\
		end\
	end\
end)\
\
----------------------------------------------------\
-- MOTOR6D GRIP\
-- Roblox attaches a tool with a plain Weld (RightGrip), which animations can't move. On equip\
-- that weld is switched off and replaced by a Motor6D with the same C0/C1, so the gun's\
-- \"Handle\" pose (and anything jointed to the Handle, like the Bolt) moves with the animations.\
----------------------------------------------------\
local gripMotor, gripWeld\
\
local function detachGripMotor()\
	if gripMotor then\
		gripMotor:Destroy()\
		gripMotor = nil\
	end\
	if gripWeld and gripWeld.Parent then\
		gripWeld.Enabled = true\
	end\
	gripWeld = nil\
end\
\
local function attachGripMotor(character)\
	detachGripMotor()\
\
	local humanoid = character and character:FindFirstChildOfClass(\"Humanoid\")\
	local handle = gun:FindFirstChild(\"Handle\")\
	if not (humanoid and handle) then return end\
\
	local rightArm\
	if humanoid.RigType == Enum.HumanoidRigType.R15 then\
		rightArm = character:FindFirstChild(\"RightHand\")\
	else\
		rightArm = character:FindFirstChild(\"Right Arm\")\
	end\
	if not rightArm then return end\
\
	-- Roblox creates the RightGrip weld a moment after the tool is equipped\
	local weld\
	local deadline = os.clock() + 2\
	repeat\
		for _, c in ipairs(rightArm:GetChildren()) do\
			if c.Name == \"RightGrip\" and c:IsA(\"Weld\") then\
				weld = c\
				break\
			end\
		end\
		if not weld then task.wait() end\
	until weld or os.clock() > deadline or gun.Parent ~= character\
	if not weld or gun.Parent ~= character then return end\
\
	weld.Enabled = false\
\
	local motor = Instance.new(\"Motor6D\")\
	motor.Name = \"RightGrip\"\
	motor.Part0 = rightArm\
	motor.Part1 = handle\
	motor.C0 = CFrame.new(0, -rightArm.Size.Y / 2, 0) * CFrame.Angles(-math.pi / 2, 0, 0)\
	motor.C1 = gun.Grip\
	motor.Parent = rightArm\
\
	gripWeld, gripMotor = weld, motor\
\
	local st = states[character]\
	if st then st.jointsAt = 0 end -- let the animation engine find the new joint right away\
end\
\
-- Remember who is holding the gun: lock their arms + swap the grip on equip, undo on unequip\
local holderChar\
gun.Equipped:Connect(function()\
	holderChar = gun.Parent\
	lockArms(holderChar)\
	task.spawn(attachGripMotor, holderChar)\
end)\
gun.Unequipped:Connect(function()\
	detachGripMotor()\
	if holderChar then\
		unlockArms(holderChar)\
		holderChar = nil\
	end\
end)\
\
aimRelay.OnServerEvent:Connect(function(player, pitch, stateName)\
	if typeof(pitch) ~= \"number\" or pitch ~= pitch then return end -- not a number / NaN\
	if typeof(stateName) ~= \"string\" or not AIM_STATES[stateName] then return end\
	local character = player.Character\
	if not character or gun.Parent ~= character then return end\
	local st = states[character]\
	if not st or not st.aim then return end\
	st.aimPitch = math.clamp(pitch, -1.4, 1.4)\
	st.aimState = stateName\
end)\
\
animRelay.OnServerEvent:Connect(function(player, name, action)\
	if typeof(name) ~= \"string\" or typeof(action) ~= \"string\" then return end\
	local character = player.Character\
	if not character then return end\
\
	if action == \"StopAll\" then\
		stopAllAnims(character)\
	elseif action == \"Play\" then\
		-- only accept it if the gun is actually in that player's hands\
		if gun.Parent ~= character then return end\
		playAnim(character, name)\
	end\
end)\
\
-- Handle mag transparency for all clients\
setMagReloadEvent.OnServerEvent:Connect(function(player, makeTransparent)\
	if mag then\
		mag.Transparency = makeTransparent and 1 or 0\
	end\
end)\
\
\
-- Per-limb damage (R6 + R15)\
local TORSO_DMG = math.huge\
local ARM_DMG = math.huge\
local LEG_DMG = math.huge\
\
local limbDamage = {\
	-- shared\
	Head = math.huge,\
	HumanoidRootPart = TORSO_DMG, -- sits inside the torso on both rigs\
\
	-- R6\
	Torso = TORSO_DMG,\
	[\"Left Arm\"] = ARM_DMG,\
	[\"Right Arm\"] = ARM_DMG,\
	[\"Left Leg\"] = LEG_DMG,\
	[\"Right Leg\"] = LEG_DMG,\
\
	-- R15\
	UpperTorso = TORSO_DMG,\
	LowerTorso = TORSO_DMG,\
	LeftUpperArm = ARM_DMG,\
	LeftLowerArm = ARM_DMG,\
	LeftHand = ARM_DMG,\
	RightUpperArm = ARM_DMG,\
	RightLowerArm = ARM_DMG,\
	RightHand = ARM_DMG,\
	LeftUpperLeg = LEG_DMG,\
	LeftLowerLeg = LEG_DMG,\
	LeftFoot = LEG_DMG,\
	RightUpperLeg = LEG_DMG,\
	RightLowerLeg = LEG_DMG,\
	RightFoot = LEG_DMG,\
}\
\
local function getDamageForPart(part)\
	return limbDamage[part.Name] or 10\
end\
\
\
\
-- Basic server-side fire rate guard\
-- Must be clearly BELOW the client's coolDown (0.047). Network jitter bunches shots together,\
-- and anything at/above the cooldown silently drops real shots in full auto.\
local minFireInterval = 0.03\
local lastFireTime = {}\
\
-- === BALLISTICS CONFIG ===\
local MUZZLE_VELOCITY = 900 -- studs/sec, tune to taste\
local GRAVITY = workspace.Gravity -- studs/sec^2, uses game gravity by default\
local MAX_RANGE = 1000 -- studs\
local SIM_STEP = 0.015 -- seconds per simulation step (smaller = more accurate, more expensive)\
local MAX_STEPS = math.ceil((MAX_RANGE / MUZZLE_VELOCITY) / SIM_STEP) + 50\
\
-- === PENETRATION CONFIG ===\
local MAX_PENETRATIONS = 4 -- how many surfaces a bullet can punch through\
local PENETRATION_DAMAGE_FALLOFF = 0.4 -- damage multiplier applied to remaining damage after each penetration\
local MAX_PENETRATION_THICKNESS = 2 -- studs; parts thicker than this along ray direction stop the bullet\
local NON_PENETRABLE_MATERIALS = {\
	[Enum.Material.Rock] = true,\
	[Enum.Material.Concrete] = true,\
	[Enum.Material.Basalt] = true,\
	[Enum.Material.Granite] = true,\
	[Enum.Material.Marble] = true,\
	[Enum.Material.Ice] = true,\
	[Enum.Material.Glacier] = true,\
	[Enum.Material.Foil] = false, -- explicitly penetrable example, kept for clarity\
}\
\
\
-- Single Beam Tracer Function (one beam from origin to final point)\
local function makeSingleBeamTracer(origin, endPoint)\
	local tracerPart = Instance.new(\"Part\")\
	tracerPart.Anchored = true\
	tracerPart.CanCollide = false\
	tracerPart.Transparency = 1\
	tracerPart.Size = Vector3.new(0.1, 0.1, 0.1)\
	tracerPart.CFrame = CFrame.new(origin)\
	tracerPart.Parent = workspace\
\
	local a0 = Instance.new(\"Attachment\")\
	a0.Parent = tracerPart\
\
	local a1 = Instance.new(\"Attachment\")\
	a1.Parent = tracerPart\
	a1.WorldPosition = endPoint\
\
	local beamClone = beam:Clone()\
	beamClone.Parent = tracerPart\
	beamClone.Attachment0 = a0\
	beamClone.Attachment1 = a1\
\
	debris:AddItem(tracerPart, 0.08)\
end\
\
-- Multi-point tracer for ballistic arcs (draws segments along the path)\
local function makeArcTracer(points)\
	for i = 1, #points - 1 do\
		local p0, p1 = points[i], points[i + 1]\
\
		local tracerPart = Instance.new(\"Part\")\
		tracerPart.Anchored = true\
		tracerPart.CanCollide = false\
		tracerPart.Transparency = 1\
		tracerPart.Size = Vector3.new(0.1, 0.1, 0.1)\
		tracerPart.CFrame = CFrame.new(p0)\
		tracerPart.Parent = workspace\
\
		local a0 = Instance.new(\"Attachment\")\
		a0.Parent = tracerPart\
		local a1 = Instance.new(\"Attachment\")\
		a1.Parent = tracerPart\
		a1.WorldPosition = p1\
\
		local beamClone = beam:Clone()\
		beamClone.Parent = tracerPart\
		beamClone.Attachment0 = a0\
		beamClone.Attachment1 = a1\
\
		debris:AddItem(tracerPart, 0.08)\
	end\
end\
\
-- Shell Ejection Function\
local function ejectShell()\
	local shell = shellTemplate:Clone()\
	shell.CFrame = gunpart.CFrame * CFrame.new(-.2, .3, -1.1)\
	shell.Velocity = gunpart.CFrame.RightVector * -15\
	shell.RotVelocity = Vector3.new(-45, -45, math.pi)\
	shell.Parent = workspace\
	shell.Script.Enabled = true\
	shell.CanCollide = true\
	debris:AddItem(shell, 25)\
end\
\
-- Dust Effect Function\
local function createDustEffect(position, player)\
	local dustPartClone = dustPartTemplate:Clone()\
	dustPartClone.Position = position\
	dustPartClone.Anchored = true\
	dustPartClone.CanCollide = false\
	dustPartClone.ParticleEmitter.Enabled = true\
	dustPartClone.Parent = workspace\
\
	local directionToPlayer = (player.Character.HumanoidRootPart.Position - position).unit\
	dustPartClone.CFrame = CFrame.new(position, position + directionToPlayer)\
\
	local dustEmitter = dustPartClone:FindFirstChildOfClass(\"ParticleEmitter\")\
	if dustEmitter then\
		dustEmitter:Emit(50)\
	end\
\
	local dustSound = dustPartClone:FindFirstChild(\"DustSound\")\
	if dustSound and dustSound:IsA(\"Sound\") then\
		dustSound:Play()\
	end\
\
	debris:AddItem(dustPartClone, 1)\
end\
\
-- Bullet Hole Effect Function\
local function createBulletHole(hitPart, position, normal)\
	local bulletHoleClone = bulletHoleTemplate:Clone()\
	bulletHoleClone.Parent = workspace\
	bulletHoleClone.Anchored = false\
	bulletHoleClone.Position = position\
	bulletHoleClone.CFrame = CFrame.new(position, position + normal)\
\
	local weld = Instance.new(\"WeldConstraint\")\
	weld.Parent = bulletHoleClone\
	weld.Part0 = bulletHoleClone\
	weld.Part1 = hitPart\
\
	debris:AddItem(weld, 15)\
	debris:AddItem(bulletHoleClone, 15)\
end\
\
-- Build a raycast filter that excludes accessory handles from all characters,\
-- so hats/hair/back accessories don't block the shot or eat the limb-damage lookup.\
local function buildRaycastFilter(shooter)\
	local filterList = {shooter.Character}\
\
	for _, plr in ipairs(game.Players:GetPlayers()) do\
		local char = plr.Character\
		if char then\
			for _, acc in ipairs(char:GetChildren()) do\
				if acc:IsA(\"Accessory\") then\
					local handle = acc:FindFirstChild(\"Handle\")\
					if handle then\
						table.insert(filterList, handle)\
					end\
				end\
			end\
		end\
	end\
\
	return filterList\
end\
\
-- Determine whether a hit part can be penetrated, and how \"thick\" it is along the ray\
local function getPenetrationInfo(part, rayDirUnit)\
	if NON_PENETRABLE_MATERIALS[part.Material] then\
		return false, 0\
	end\
\
	if part:FindFirstAncestorOfClass(\"Model\") and part.Parent:FindFirstChildOfClass(\"Humanoid\") then\
		-- characters: treat as always \"penetrable\" (pass-through handled separately by damage falloff)\
		return true, 1\
	end\
\
	-- Approximate thickness of the part along the ray direction using its size\
	local localDir = part.CFrame:VectorToObjectSpace(rayDirUnit)\
	local size = part.Size\
	local thickness = math.abs(localDir.X) * size.X\
		+ math.abs(localDir.Y) * size.Y\
		+ math.abs(localDir.Z) * size.Z\
\
	if thickness > MAX_PENETRATION_THICKNESS then\
		return false, thickness\
	end\
\
	return true, thickness\
end\
\
-- Fire one ballistic ray segment, honoring gravity-affected velocity direction\
local function castSegment(origin, velocity, filterList)\
	local rayParams = RaycastParams.new()\
	rayParams.FilterType = Enum.RaycastFilterType.Exclude\
	r" end)
pcall(function() I[898].Source ..= "ayParams.FilterDescendantsInstances = filterList\
\
	local dir = velocity * SIM_STEP\
	return workspace:Raycast(origin, dir, rayParams), dir\
end\
\
-- Simulate the full ballistic trajectory with gravity drop and penetration\
local function simulateShot(player, origin, initialDirection)\
	local velocity = initialDirection.Unit * MUZZLE_VELOCITY\
	local position = origin\
	local filterList = buildRaycastFilter(player)\
	local pathPoints = {position}\
	local penetrationCount = 0\
	local remainingDamageMult = 1\
\
	local distanceTravelled = 0\
\
	for step = 1, MAX_STEPS do\
		-- apply gravity to vertical velocity component\
		velocity = velocity + Vector3.new(0, -GRAVITY * SIM_STEP, 0)\
\
		local result, moveVec = castSegment(position, velocity, filterList)\
\
		if result then\
			table.insert(pathPoints, result.Position)\
\
			local hitInstance = result.Instance\
			local hitChar = hitInstance:FindFirstAncestorOfClass(\"Model\")\
			local hum = hitChar and hitChar:FindFirstChild(\"Humanoid\")\
\
			if hum then\
				local baseDamage = getDamageForPart(hitInstance)\
				hum:TakeDamage(baseDamage * remainingDamageMult)\
			end\
\
			createDustEffect(result.Position, player)\
			createBulletHole(hitInstance, result.Position, result.Normal)\
\
			local canPenetrate, thickness = getPenetrationInfo(hitInstance, velocity.Unit)\
\
			penetrationCount += 1\
			if not canPenetrate or penetrationCount > MAX_PENETRATIONS then\
				return pathPoints -- bullet stops here\
			end\
\
			-- reduce damage for anything hit after penetrating\
			remainingDamageMult *= PENETRATION_DAMAGE_FALLOFF\
\
			-- nudge the origin slightly past the exit point so the next ray doesn't\
			-- immediately re-hit the same part, then continue the arc\
			position = result.Position + velocity.Unit * (thickness + 0.05)\
\
			-- temporarily add this part to the filter so we don't hit it again this shot\
			table.insert(filterList, hitInstance)\
		else\
			position = position + moveVec\
			table.insert(pathPoints, position)\
			distanceTravelled += moveVec.Magnitude\
			if distanceTravelled >= MAX_RANGE then\
				break\
			end\
		end\
	end\
\
	return pathPoints\
end\
\
-- Shoot Function\
local function onShoot(player, mousePosition, clientOrigin)\
	if typeof(mousePosition) ~= \"Vector3\" then\
		warn(\"Invalid mousePosition sent from client.\")\
		return\
	end\
\
	-- Server-side fire rate guard\
	local now = os.clock()\
	local last = lastFireTime[player]\
	if last and (now - last) < minFireInterval then\
		return\
	end\
	lastFireTime[player] = now\
\
	if not player.Character then return end\
\
	bangClose:Play()\
	bang:Play()\
	bangFar:Play()\
	flash:Emit(1)\
	flash2:Emit(1)\
	flash3:Emit(1)\
	flash4:Emit(1)\
	ejectShell()\
\
	-- Start the bullet where the shooter's barrel actually is on their screen. The server's\
	-- barrel is moved by the server-side animations (and by lag), so it can sit somewhere\
	-- slightly different. Accept the client's origin only if it is close to the server's.\
	local origin = att0.WorldPosition\
	if typeof(clientOrigin) == \"Vector3\" and (clientOrigin - origin).Magnitude <= 15 then\
		origin = clientOrigin\
	end\
	local offset = mousePosition - origin\
	if offset.Magnitude < 1e-3 then return end\
	local direction = offset.Unit\
\
	local pathPoints = simulateShot(player, origin, direction)\
	makeSingleBeamTracer(origin, pathPoints[#pathPoints])\
end\
\
-- Clean up fire-rate tracking when players leave\
game.Players.PlayerRemoving:Connect(function(player)\
	lastFireTime[player] = nil\
end)\
\
-- Connect the Remote Event\
re.OnServerEvent:Connect(onShoot)" end)
I[899] = Instance.new("ScreenGui")
I[899].Name = "GunScreenGui"
set(I[899], "ZIndexBehavior", Enum.ZIndexBehavior.Sibling)
I[900] = Instance.new("TextLabel")
I[900].Name = "AmmoLbl"
set(I[900], "Font", Enum.Font.Unknown)
set(I[900], "FontFace", Font.new("rbxasset://fonts/families/Ubuntu.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
set(I[900], "TextColor3", Color3.new(1, 1, 1))
set(I[900], "TextScaled", true)
set(I[900], "TextSize", 14)
set(I[900], "TextStrokeTransparency", 0)
set(I[900], "TextWrapped", true)
set(I[900], "AnchorPoint", Vector2.new(1, 1))
set(I[900], "BackgroundColor3", Color3.new(1, 1, 1))
set(I[900], "BackgroundTransparency", 1)
set(I[900], "BorderColor3", Color3.new(0.10588236, 0.16470589, 0.20784315))
set(I[900], "Position", UDim2.new(0.95, 0, 0.95, 0))
set(I[900], "Size", UDim2.new(0, 200, 0, 50))
set(I[900], "Visible", false)
I[901] = Instance.new("Folder")
I[901].Name = "GunParts"
I[902] = Instance.new("MeshPart")
I[902].Name = "Shell762U"
set(I[902], "DoubleSided", true)
set(I[902], "RenderFidelity", Enum.RenderFidelity.Precise)
set(I[902], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[902], "BrickColor", BrickColor.new(147))
set(I[902], "CFrame", CFrame.new(-82.27481, 7.498577, -22.39268, 1.9021721e-07, -1, -5.706655e-07, -1.6501255e-07, 5.706655e-07, 1, -1, 1.9021721e-07, 1.6501255e-07))
set(I[902], "Color", Color3.new(0.627451, 0.50980395, 0.39215687))
set(I[902], "EnableFluidForces", false)
set(I[902], "Material", Enum.Material.Metal)
set(I[902], "Size", Vector3.new(0.04101097, 0.16979018, 0.04101097))
I[903] = Instance.new("Script")
I[903].Name = "Script"
set(I[903], "Source", "")
pcall(function() I[903].Source ..= "script.Parent.Touched:Connect(function(hit)\
	if hit.Name ~= \"Chamber\" then\
	lol = math.random(1,3)\
	if lol == 1 then\
		script.Parent.Sound.Playing = true\
	elseif lol == 2 then\
		script.Parent.Sound1.Playing = true\
		elseif lol == 3 then\
		script.Parent.Sound2.Playing = true\
	end\
	script.Disabled = true\
	wait(5)\
	script.Parent:Destroy()\
	end\
end)" end)
set(I[903], "Disabled", true)
set(I[903], "Enabled", false)
I[904] = Instance.new("Sound")
I[904].Name = "Sound"
set(I[904], "AudioContent", Content.fromUri("rbxassetid://248866453"))
set(I[904], "RollOffMaxDistance", 8)
set(I[904], "RollOffMinDistance", 1)
set(I[904], "SoundId", "rbxassetid://248866453")
set(I[904], "Volume", 5)
I[905] = Instance.new("Sound")
I[905].Name = "Sound2"
set(I[905], "AudioContent", Content.fromUri("rbxassetid://248866453"))
set(I[905], "PlaybackSpeed", 1.2)
set(I[905], "RollOffMaxDistance", 8)
set(I[905], "RollOffMinDistance", 1)
set(I[905], "SoundId", "rbxassetid://248866453")
set(I[905], "Volume", 5)
I[906] = Instance.new("Sound")
I[906].Name = "Sound1"
set(I[906], "AudioContent", Content.fromUri("rbxassetid://248866453"))
set(I[906], "PlaybackSpeed", 1.5)
set(I[906], "RollOffMaxDistance", 8)
set(I[906], "RollOffMinDistance", 1)
set(I[906], "SoundId", "rbxassetid://248866453")
set(I[906], "Volume", 5)
I[907] = Instance.new("Part")
I[907].Name = "BulletHolePart"
set(I[907], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[907], "CFrame", CFrame.new(-83.124886, 7.725402, -22.374842, -3.8043086e-07, -1.14132e-06, -1, 3.3002206e-07, 1, -5.684342e-14, 1, 0, 1.9521663e-14))
set(I[907], "CanCollide", false)
set(I[907], "CanQuery", false)
set(I[907], "CanTouch", false)
set(I[907], "Size", Vector3.new(0.15306729, 0.15306729, 0.001))
set(I[907], "TopSurface", Enum.SurfaceType.Smooth)
set(I[907], "Transparency", 1)
I[908] = Instance.new("Decal")
I[908].Name = "Decal"
set(I[908], "ColorMap", "rbxassetid://6904702445")
set(I[908], "ColorMapContent", Content.fromUri("rbxassetid://6904702445"))
set(I[908], "Texture", "rbxassetid://6904702445")
set(I[908], "TextureContent", Content.fromUri("rbxassetid://6904702445"))
I[909] = Instance.new("Part")
I[909].Name = "DustPart"
set(I[909], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[909], "CFrame", CFrame.new(-82.87247, 7.5540667, -22.387033, -3.9510888e-07, 4.1083003e-06, -1, -1.499706e-07, 1, 5.2496234e-06, 1, 4.7999595e-07, -1.467239e-08))
set(I[909], "CanCollide", false)
set(I[909], "CanQuery", false)
set(I[909], "CanTouch", false)
set(I[909], "Size", Vector3.new(0.225, 0.225, 0.225))
set(I[909], "TopSurface", Enum.SurfaceType.Smooth)
set(I[909], "Transparency", 1)
I[910] = Instance.new("Sound")
I[910].Name = "DustSound"
set(I[910], "AudioContent", Content.fromUri("rbxassetid://4427236368"))
set(I[910], "RollOffMode", Enum.RollOffMode.InverseTapered)
set(I[910], "SoundId", "rbxassetid://4427236368")
set(I[910], "Volume", 3.516)
I[911] = Instance.new("ParticleEmitter")
I[911].Name = "ParticleEmitter"
set(I[911], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.32941177, 0.32941177, 0.32941177)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))}))
set(I[911], "DetailContent", Content.fromUri("rbxassetid://122825750317644"))
set(I[911], "EmissionDirection", Enum.NormalId.Front)
set(I[911], "Enabled", false)
set(I[911], "Lifetime", NumberRange.new(0.25, 0.5))
set(I[911], "LightEmission", 0.2)
set(I[911], "LightInfluence", 1)
set(I[911], "Rate", 8)
set(I[911], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
set(I[911], "Speed", NumberRange.new(7, 7))
set(I[911], "SpreadAngle", Vector2.new(34, 54))
set(I[911], "Texture", "rbxassetid://5428256346")
set(I[911], "TextureContent", Content.fromUri("rbxassetid://5428256346"))
set(I[911], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
set(I[911], "WarpContent", Content.fromUri("rbxassetid://109051681185542"))
I[912] = Instance.new("MeshPart")
I[912].Name = "Charging Tube"
set(I[912], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[912], "CFrame", CFrame.new(-84.71857, 7.866031, -22.391428, 1, -5.7067643e-07, -1.9022085e-07, -5.7067643e-07, 1, 1.650157e-07, -1.9022085e-07, 1.650157e-07, 1))
set(I[912], "CanCollide", false)
set(I[912], "CanQuery", false)
set(I[912], "CanTouch", false)
set(I[912], "PivotOffset", CFrame.new(0, 2.9802322e-08, 8.62201e-10, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[912], "Size", Vector3.new(0.16250014, 0.07263693, 0.07263695))
I[913] = Instance.new("SurfaceAppearance")
I[913].Name = "SurfaceAppearance"
set(I[913], "ColorMap", "rbxassetid://98087903449230")
set(I[913], "ColorMapContent", Content.fromUri("rbxassetid://98087903449230"))
set(I[913], "EmissiveStrength", 0)
set(I[913], "MetalnessMap", "rbxassetid://110614119355324")
set(I[913], "MetalnessMapContent", Content.fromUri("rbxassetid://110614119355324"))
set(I[913], "NormalMap", "rbxassetid://83505547825402")
set(I[913], "NormalMapContent", Content.fromUri("rbxassetid://83505547825402"))
set(I[913], "RoughnessMap", "rbxassetid://133644870159876")
set(I[913], "RoughnessMapContent", Content.fromUri("rbxassetid://133644870159876"))
I[914] = Instance.new("RemoteEvent")
I[914].Name = "RemoteEvent"
I[915] = Instance.new("MeshPart")
I[915].Name = "Charging Handle"
set(I[915], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[915], "CFrame", CFrame.new(-84.84268, 7.87865, -22.369516, 1, -5.7068735e-07, -1.9022448e-07, -5.7068735e-07, 1, 1.6501886e-07, -1.9022448e-07, 1.6501886e-07, 1))
set(I[915], "CanCollide", false)
set(I[915], "CanQuery", false)
set(I[915], "CanTouch", false)
set(I[915], "PivotOffset", CFrame.new(0.06785989, -0.012500346, -0.021645011, 0.99999994, -4.742885e-16, -9.6494873e-17, -9.6494907e-17, -0.39073035, 0.92050517, -4.742885e-16, -0.9205051, -0.39073038))
set(I[915], "Size", Vector3.new(0.1714282, 0.052776963, 0.0803294))
I[916] = Instance.new("SurfaceAppearance")
I[916].Name = "SurfaceAppearance"
set(I[916], "ColorMap", "rbxassetid://98087903449230")
set(I[916], "ColorMapContent", Content.fromUri("rbxassetid://98087903449230"))
set(I[916], "EmissiveStrength", 0)
set(I[916], "MetalnessMap", "rbxassetid://110614119355324")
set(I[916], "MetalnessMapContent", Content.fromUri("rbxassetid://110614119355324"))
set(I[916], "NormalMap", "rbxassetid://83505547825402")
set(I[916], "NormalMapContent", Content.fromUri("rbxassetid://83505547825402"))
set(I[916], "RoughnessMap", "rbxassetid://133644870159876")
set(I[916], "RoughnessMapContent", Content.fromUri("rbxassetid://133644870159876"))
I[917] = Instance.new("BillboardGui")
I[917].Name = "PointGui"
set(I[917], "Active", true)
set(I[917], "ClipsDescendants", true)
set(I[917], "LightInfluence", 1)
set(I[917], "Size", UDim2.new(0, 25, 0, 25))
set(I[917], "StudsOffset", Vector3.new(0, 1.0040188, 0))
set(I[917], "Enabled", false)
set(I[917], "ResetOnSpawn", false)
set(I[917], "ZIndexBehavior", Enum.ZIndexBehavior.Sibling)
I[918] = Instance.new("TextLabel")
I[918].Name = "PointLbl"
set(I[918], "Font", Enum.Font.Bangers)
set(I[918], "FontFace", Font.new("rbxasset://fonts/families/Bangers.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
set(I[918], "Text", "-3")
set(I[918], "TextColor3", Color3.new(1, 0, 0))
set(I[918], "TextScaled", true)
set(I[918], "TextSize", 20)
set(I[918], "TextStrokeTransparency", 0)
set(I[918], "TextWrapped", true)
set(I[918], "BackgroundColor3", Color3.new(1, 1, 1))
set(I[918], "BackgroundTransparency", 1)
set(I[918], "BorderColor3", Color3.new(0.10588236, 0.16470589, 0.20784315))
set(I[918], "Size", UDim2.new(1, 0, 1, 0))
set(I[918], "Visible", false)
I[919] = Instance.new("MeshPart")
I[919].Name = "Bolt"
set(I[919], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[919], "CFrame", CFrame.new(-84.1387, 7.817849, -22.391642, 1, -5.7069826e-07, -1.9022812e-07, -5.7069826e-07, 1, 1.6502202e-07, -1.9022812e-07, 1.6502202e-07, 1))
set(I[919], "CanCollide", false)
set(I[919], "CanQuery", false)
set(I[919], "CanTouch", false)
set(I[919], "PivotOffset", CFrame.new(0, 2.9802322e-08, -5.0640665e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[919], "Size", Vector3.new(0.9969635, 0.16899985, 0.13149633))
I[920] = Instance.new("SurfaceAppearance")
I[920].Name = "SurfaceAppearance"
set(I[920], "ColorMap", "rbxassetid://111700867168722")
set(I[920], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[920], "EmissiveStrength", 0)
set(I[920], "MetalnessMap", "rbxassetid://75251796769347")
set(I[920], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[920], "NormalMap", "rbxassetid://82872282587648")
set(I[920], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[920], "RoughnessMap", "rbxassetid://89660087789216")
set(I[920], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[921] = Instance.new("MeshPart")
I[921].Name = "Mag"
set(I[921], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[921], "CFrame", CFrame.new(-83.86322, 7.4664216, -22.391397, 1, -5.706655e-07, -1.9021721e-07, -5.706655e-07, 1, 1.6501255e-07, -1.9021721e-07, 1.6501255e-07, 1))
set(I[921], "CanCollide", false)
set(I[921], "CanQuery", false)
set(I[921], "CanTouch", false)
set(I[921], "PivotOffset", CFrame.new(0, 7.450581e-09, 1.10428005e-08, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[921], "Size", Vector3.new(0.3095574, 0.55903053, 0.10662849))
I[922] = Instance.new("SurfaceAppearance")
I[922].Name = "SurfaceAppearance"
set(I[922], "ColorMap", "rbxassetid://130629730646280")
set(I[922], "ColorMapContent", Content.fromUri("rbxassetid://130629730646280"))
set(I[922], "EmissiveStrength", 0)
set(I[922], "MetalnessMap", "rbxassetid://93096942691490")
set(I[922], "MetalnessMapContent", Content.fromUri("rbxassetid://93096942691490"))
set(I[922], "NormalMap", "rbxassetid://132611990823308")
set(I[922], "NormalMapContent", Content.fromUri("rbxassetid://132611990823308"))
set(I[922], "RoughnessMap", "rbxassetid://138758693503979")
set(I[922], "RoughnessMapContent", Content.fromUri("rbxassetid://138758693503979"))
I[923] = Instance.new("RemoteEvent")
I[923].Name = "MagStuffRemote"
I[924] = Instance.new("UnionOperation")
I[924].Name = "Barrel"
set(I[924], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[924], "BrickColor", BrickColor.new(364))
set(I[924], "CFrame", CFrame.new(-85.78433, 7.774148, -22.392588, -1.9502142e-05, -1.4216411e-05, -1, -5.655625e-05, 1, -1.3073986e-05, 1, 5.6886027e-05, -1.9122519e-05))
set(I[924], "CanCollide", false)
set(I[924], "CanQuery", false)
set(I[924], "CanTouch", false)
set(I[924], "Color", Color3.new(0.30980393, 0.30980393, 0.3019608))
set(I[924], "Material", Enum.Material.SmoothPlastic)
set(I[924], "Size", Vector3.new(0.034881435, 0.0748004, 0.12490147))
set(I[924], "Transparency", 1)
I[925] = Instance.new("Attachment")
I[925].Name = "Att0"
set(I[925], "Axis", Vector3.new(-4.6214734e-07, -3.7414834e-06, 1))
set(I[925], "CFrame", CFrame.new(0.0023936788, -0.019701818, 0.06899025, -4.6214734e-07, 7.0480655e-07, -1, -3.7414834e-06, 1, 7.0480826e-07, 1, 3.7414836e-06, -4.621447e-07))
set(I[925], "Orientation", Vector3.new(-4.038254e-05, -90.00003, -0.0002143712))
set(I[925], "Position", Vector3.new(0.0023936788, -0.019701818, 0.06899025))
set(I[925], "SecondaryAxis", Vector3.new(7.0480655e-07, 1, 3.7414836e-06))
set(I[925], "WorldAxis", Vector3.new(-1, -1.6815444e-05, -1.9584879e-05))
set(I[925], "WorldCFrame", CFrame.new(-85.853325, 7.754445, -22.390196, -1, -1.7957907e-05, 1.9964276e-05, -1.6815444e-05, 1, 5.7261066e-05, -1.9584879e-05, 5.759076e-05, -1))
set(I[925], "WorldOrientation", Vector3.new(-0.0032997278, 179.99887, -0.00096345396))
set(I[925], "WorldPosition", Vector3.new(-85.853325, 7.754445, -22.390196))
set(I[925], "WorldSecondaryAxis", Vector3.new(-1.7957907e-05, 1, 5.759076e-05))
I[926] = Instance.new("Attachment")
I[926].Name = "Att1"
set(I[926], "Axis", Vector3.new(-4.6214734e-07, -3.7414834e-06, 1))
set(I[926], "CFrame", CFrame.new(0.002370663, -0.019793883, 0.06899025, -4.6214734e-07, 7.0480655e-07, -1, -3.7414834e-06, 1, 7.0480826e-07, 1, 3.7414836e-06, -4.621447e-07))
set(I[926], "Orientation", Vector3.new(-4.038254e-05, -90.00003, -0.0002143712))
set(I[926], "Position", Vector3.new(0.002370663, -0.019793883, 0.06899025))
set(I[926], "SecondaryAxis", Vector3.new(7.0480655e-07, 1, 3.7414836e-06))
set(I[926], "WorldAxis", Vector3.new(-1, -1.6815444e-05, -1.9584879e-05))
set(I[926], "WorldCFrame", CFrame.new(-85.853325, 7.754353, -22.390219, -1, -1.7957907e-05, 1.9964276e-05, -1.6815444e-05, 1, 5.7261066e-05, -1.9584879e-05, 5.759076e-05, -1))
set(I[926], "WorldOrientation", Vector3.new(-0.0032997278, 179.99887, -0.00096345396))
set(I[926], "WorldPosition", Vector3.new(-85.853325, 7.754353, -22.390219))
set(I[926], "WorldSecondaryAxis", Vector3.new(-1.7957907e-05, 1, 5.759076e-05))
I[927] = Instance.new("Beam")
I[927].Name = "Beam"
set(I[927], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.7490196, 0.34901962, 0.2509804)), ColorSequenceKeypoint.new(1, Color3.new(0.7490196, 0.34901962, 0.2509804))}))
set(I[927], "FaceCamera", true)
set(I[927], "LightEmission", 1)
set(I[927], "LightInfluence", 1)
set(I[927], "Texture", "rbxasset://textures/particles/sparkles_main.dds")
set(I[927], "TextureContent", Content.fromUri("rbxasset://textures/particles/sparkles_main.dds"))
set(I[927], "TextureSpeed", 10)
set(I[927], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
set(I[927], "Width0", 0.4183411)
set(I[927], "Width1", 0.29283878)
I[928] = Instance.new("Part")
I[928].Name = "MuzzleFlash"
set(I[928], "CFrame", CFrame.new(-86.05957, 7.7788796, -22.391123, 1, 3.1349104e-05, -1.9021721e-07, -3.2490425e-05, 1, 1.6501255e-07, -1.9022248e-07, 1.6500648e-07, 1))
set(I[928], "CanCollide", false)
set(I[928], "CanQuery", false)
set(I[928], "CanTouch", false)
set(I[928], "Size", Vector3.new(0.041834116, 0.041834116, 0.041834116))
set(I[928], "Transparency", 1)
I[929] = Instance.new("ParticleEmitter")
I[929].Name = "PE1"
set(I[929], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.6666667, 0.50980395)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.6666667, 0.50980395))}))
set(I[929], "DetailContent", Content.fromUri("rbxassetid://122825750317644"))
set(I[929], "EmissionDirection", Enum.NormalId.Left)
set(I[929], "Enabled", false)
set(I[929], "Lifetime", NumberRange.new(1, 1))
set(I[929], "LightEmission", 1000)
set(I[929], "LockedToPart", true)
set(I[929], "Rate", 21)
set(I[929], "RotSpeed", NumberRange.new(360, 360))
set(I[929], "Rotation", NumberRange.new(-180, 180))
set(I[929], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.012531328, 0, 0), NumberSequenceKeypoint.new(0.029069766, 1.1250001, 0), NumberSequenceKeypoint.new(0.042606518, 0, 0), NumberSequenceKeypoint.new(0.05263158, 0, 0), NumberSequenceKeypoint.new(0.11528822, 0, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
set(I[929], "Speed", NumberRange.new(20, 20))
set(I[929], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.0723192, 0.33749986, 0), NumberSequenceKeypoint.new(0.26309228, -0.41250014, 0), NumberSequenceKeypoint.new(0.41770574, 0.1875, 0), NumberSequenceKeypoint.new(0.5810474, -0.22500014, 0), NumberSequenceKeypoint.new(0.75436413, 0.2624998, 0), NumberSequenceKeypoint.new(0.894015, -0.41250014, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
set(I[929], "Texture", "rbxassetid://13974662820")
set(I[929], "TextureContent", Content.fromUri("rbxassetid://13974662820"))
set(I[929], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7001167, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
set(I[929], "WarpContent", Content.fromUri("rbxassetid://109051681185542"))
set(I[929], "ZOffset", 1)
I[930] = Instance.new("ParticleEmitter")
I[930].Name = "PE3"
set(I[930], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.43529412, 0.43529412, 0.43529412)), ColorSequenceKeypoint.new(1, Color3.new(0.62352943, 0.62352943, 0.62352943))}))
set(I[930], "DetailContent", Content.fromUri("rbxassetid://122825750317644"))
set(I[930], "Drag", 5)
set(I[930], "EmissionDirection", Enum.NormalId.Left)
set(I[930], "Enabled", false)
set(I[930], "Lifetime", NumberRange.new(0.1, 0.1))
set(I[930], "LightInfluence", 1)
set(I[930], "LockedToPart", true)
set(I[930], "Orientation", Enum.ParticleOrientation.VelocityParallel)
set(I[930], "Rate", 57)
set(I[930], "Rotation", NumberRange.new(-90, -90))
set(I[930], "Speed", NumberRange.new(26, 26))
set(I[930], "SpreadAngle", Vector2.new(40, 40))
set(I[930], "Texture", "rbxassetid://13974905557")
set(I[930], "TextureContent", Content.fromUri("rbxassetid://13974905557"))
set(I[930], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15000004, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
set(I[930], "WarpContent", Content.fromUri("rbxassetid://109051681185542"))
set(I[930], "WindAffectsDrag", true)
I[931] = Instance.new("ParticleEmitter")
I[931].Name = "PE4"
set(I[931], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.39215687, 0.19215687)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.39215687, 0.19215687))}))
set(I[931], "DetailContent", Content.fromUri("rbxassetid://122825750317644"))
set(I[931], "EmissionDirection", Enum.NormalId.Left)
set(I[931], "Enabled", false)
set(I[931], "Lifetime", NumberRange.new(1, 1))
set(I[931], "LightEmission", 0.9)
set(I[931], "LockedToPart", true)
set(I[931], "Rate", 21)
set(I[931], "RotSpeed", NumberRange.new(360, 360))
set(I[931], "Rotation", NumberRange.new(-180, 180))
set(I[931], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.012531328, 0, 0), NumberSequenceKeypoint.new(0.027484143, 1.1250001, 0), NumberSequenceKeypoint.new(0.042606518, 0, 0), NumberSequenceKeypoint.new(0.05263158, 0, 0), NumberSequenceKeypoint.new(0.11528822, 0, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
set(I[931], "Speed", NumberRange.new(29, 29))
set(I[931], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.0723192, 0.33749986, 0), NumberSequenceKeypoint.new(0.26309228, -0.41250014, 0), NumberSequenceKeypoint.new(0.41770574, 0.1875, 0), NumberSequenceKeypoint.new(0.5810474, -0.22500014, 0), NumberSequenceKeypoint.new(0.75436413, 0.2624998, 0), NumberSequenceKeypoint.new(0.894015, -0.41250014, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
set(I[931], "Texture", "rbxassetid://13974662820")
set(I[931], "TextureContent", Content.fromUri("rbxassetid://13974662820"))
set(I[931], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7001167, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
set(I[931], "WarpContent", Content.fromUri("rbxassetid://109051681185542"))
set(I[931], "ZOffset", 1)
I[932] = Instance.new("ParticleEmitter")
I[932].Name = "PE2"
set(I[932], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.5294118, 0.38431373)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.5294118, 0.38431373))}))
set(I[932], "DetailContent", Content.fromUri("rbxassetid://122825750317644"))
set(I[932], "EmissionDirection", Enum.NormalId.Left)
set(I[932], "Enabled", false)
set(I[932], "Lifetime", NumberRange.new(0.05, 0.05))
set(I[932], "LightEmission", 0.8)
set(I[932], "LockedToPart", true)
set(I[932], "Orientation", Enum.ParticleOrientation.VelocityParallel)
set(I[932], "Rate", 100)
set(I[932], "Rotation", NumberRange.new(90, 90))
set(I[932], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.052910447, 0.052910447), NumberSequenceKeypoint.new(1, 0.1, 0.1)}))
set(I[932], "Speed", NumberRange.new(64, 64))
set(I[932], "SpreadAngle", Vector2.new(25, 25))
set(I[932], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 5, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
set(I[932], "Texture", "rbxassetid://13974731802")
set(I[932], "TextureContent", Content.fromUri("rbxassetid://13974731802"))
set(I[932], "WarpContent", Content.fromUri("rbxassetid://109051681185542"))
set(I[932], "ZOffset", 1)
I[933] = Instance.new("Model")
I[933].Name = "G3A3"
set(I[933], "WorldPivot", CFrame.new(-83.25308, 7.4022427, -22.391397, 1, -1.0924449e-05, -3.6414935e-06, -5.30022e-07, 1, 3.1589557e-06, -1.7666949e-07, 1.5326157e-07, 1))
I[934] = Instance.new("MeshPart")
I[934].Name = "Gas Tube"
set(I[934], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[934], "CFrame", CFrame.new(-84.68442, 7.869635, -22.37681, 1, -5.9346473e-07, -1.9781695e-07, -5.9346473e-07, 1, 1.7160531e-07, -1.9781695e-07, 1.7160531e-07, 1))
set(I[934], "CanCollide", false)
set(I[934], "CanQuery", false)
set(I[934], "CanTouch", false)
set(I[934], "PivotOffset", CFrame.new(0, 0, -2.7939677e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[934], "Size", Vector3.new(1.2366827, 0.26833972, 0.114373654))
I[935] = Instance.new("SurfaceAppearance")
I[935].Name = "SurfaceAppearance"
set(I[935], "ColorMap", "rbxassetid://98087903449230")
set(I[935], "ColorMapContent", Content.fromUri("rbxassetid://98087903449230"))
set(I[935], "EmissiveStrength", 0)
set(I[935], "MetalnessMap", "rbxassetid://110614119355324")
set(I[935], "MetalnessMapContent", Content.fromUri("rbxassetid://110614119355324"))
set(I[935], "NormalMap", "rbxassetid://83505547825402")
set(I[935], "NormalMapContent", Content.fromUri("rbxassetid://83505547825402"))
set(I[935], "RoughnessMap", "rbxassetid://133644870159876")
set(I[935], "RoughnessMapContent", Content.fromUri("rbxassetid://133644870159876"))
I[936] = Instance.new("MeshPart")
I[936].Name = "Upper Receiver"
set(I[936], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[936], "CFrame", CFrame.new(-83.60507, 7.744364, -22.391397, 1, -5.707092e-07, -1.9023176e-07, -5.707092e-07, 1, 1.6502517e-07, -1.9023176e-07, 1.6502517e-07, 1))
set(I[936], "CanCollide", false)
set(I[936], "CanQuery", false)
set(I[936], "CanTouch", false)
set(I[936], "PivotOffset", CFrame.new(0, 0, 3.7252903e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[936], "Size", Vector3.new(1.166121, 0.37661457, 0.15125701))
I[937] = Instance.new("SurfaceAppearance")
I[937].Name = "SurfaceAppearance"
set(I[937], "ColorMap", "rbxassetid://126963265421529")
set(I[937], "ColorMapContent", Content.fromUri("rbxassetid://126963265421529"))
set(I[937], "EmissiveStrength", 0)
set(I[937], "MetalnessMap", "rbxassetid://74223483341131")
set(I[937], "MetalnessMapContent", Content.fromUri("rbxassetid://74223483341131"))
set(I[937], "NormalMap", "rbxassetid://128749582438733")
set(I[937], "NormalMapContent", Content.fromUri("rbxassetid://128749582438733"))
set(I[937], "RoughnessMap", "rbxassetid://110257155592637")
set(I[937], "RoughnessMapContent", Content.fromUri("rbxassetid://110257155592637"))
I[938] = Instance.new("MeshPart")
I[938].Name = "Magazine Catch"
set(I[938], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[938], "CFrame", CFrame.new(-83.70856, 7.6388545, -22.39326, 1, -5.740925e-07, -1.9135953e-07, -5.740925e-07, 1, 1.6600352e-07, -1.9135953e-07, 1.6600352e-07, 1))
set(I[938], "CanCollide", false)
set(I[938], "CanQuery", false)
set(I[938], "CanTouch", false)
set(I[938], "PivotOffset", CFrame.new(0, 1.4901161e-08, 3.4924597e-10, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[938], "Size", Vector3.new(0.101103485, 0.046428606, 0.124874905))
I[939] = Instance.new("SurfaceAppearance")
I[939].Name = "SurfaceAppearance"
set(I[939], "ColorMap", "rbxassetid://126963265421529")
set(I[939], "ColorMapContent", Content.fromUri("rbxassetid://126963265421529"))
set(I[939], "EmissiveStrength", 0)
set(I[939], "MetalnessMap", "rbxassetid://74223483341131")
set(I[939], "MetalnessMapContent", Content.fromUri("rbxassetid://74223483341131"))
set(I[939], "NormalMap", "rbxassetid://128749582438733")
set(I[939], "NormalMapContent", Content.fromUri("rbxassetid://128749582438733"))
set(I[939], "RoughnessMap", "rbxassetid://110257155592637")
set(I[939], "RoughnessMapContent", Content.fromUri("rbxassetid://110257155592637"))
I[940] = Instance.new("MeshPart")
I[940].Name = "Trigger"
set(I[940], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[940], "CFrame", CFrame.new(-83.46759, 7.5388246, -22.391428, 1, -5.708183e-07, -1.9026814e-07, -5.708183e-07, 1, 1.6505673e-07, -1.9026814e-07, 1.6505673e-07, 1))
set(I[940], "CanCollide", false)
set(I[940], "CanQuery", false)
set(I[940], "CanTouch", false)
set(I[940], "PivotOffset", CFrame.new(-0.0048285574, 0.07148567, -1.198714e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[940], "Size", Vector3.new(0.05853571, 0.17917842, 0.067717806))
I[941] = Instance.new("SurfaceAppearance")
I[941].Name = "SurfaceAppearance"
set(I[941], "ColorMap", "rbxassetid://111700867168722")
set(I[941], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[941], "EmissiveStrength", 0)
set(I[941], "MetalnessMap", "rbxassetid://75251796769347")
set(I[941], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[941], "NormalMap", "rbxassetid://82872282587648")
set(I[941], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[941], "RoughnessMap", "rbxassetid://89660087789216")
set(I[941], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[942] = Instance.new("MeshPart")
I[942].Name = "Handguard"
set(I[942], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[942], "CFrame", CFrame.new(-84.71207, 7.772067, -22.391184, 1, -5.8454805e-07, -1.9484472e-07, -5.8454805e-07, 1, 1.690269e-07, -1.9484472e-07, 1.690269e-07, 1))
set(I[942], "CanCollide", false)
set(I[942], "CanQuery", false)
set(I[942], "CanTouch", false)
set(I[942], "PivotOffset", CFrame.new(0, 0, -1.1787051e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[942], "Size", Vector3.new(1.060327, 0.1452961, 0.15031347))
I[943] = Instance.new("SurfaceAppearance")
I[943].Name = "SurfaceAppearance"
set(I[943], "ColorMap", "rbxassetid://102384732829032")
set(I[943], "ColorMapContent", Content.fromUri("rbxassetid://102384732829032"))
set(I[943], "EmissiveStrength", 0)
set(I[943], "NormalMap", "rbxassetid://84301546582675")
set(I[943], "NormalMapContent", Content.fromUri("rbxassetid://84301546582675"))
set(I[943], "RoughnessMap", "rbxassetid://130618407127564")
set(I[943], "RoughnessMapContent", Content.fromUri("rbxassetid://130618407127564"))
I[944] = Instance.new("MeshPart")
I[944].Name = "Selector"
set(I[944], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[944], "CFrame", CFrame.new(-83.38501, 7.6709757, -22.379221, 1, -5.715277e-07, -1.9050461e-07, -5.715277e-07, 1, 1.6526187e-07, -1.9050461e-07, 1.6526187e-07, 1))
set(I[944], "CanCollide", false)
set(I[944], "CanQuery", false)
set(I[944], "CanTouch", false)
set(I[944], "PivotOffset", CFrame.new(-0.0315589, -0.02330175, 2.7939677e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[944], "Size", Vector3.new(0.12028556, 0.10340345, 0.124707036))
I[945] = Instance.new("SurfaceAppearance")
I[945].Name = "SurfaceAppearance"
set(I[945], "ColorMap", "rbxassetid://111700867168722")
set(I[945], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[945], "EmissiveStrength", 0)
set(I[945], "MetalnessMap", "rbxassetid://75251796769347")
set(I[945], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[945], "NormalMap", "rbxassetid://82872282587648")
set(I[945], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[945], "RoughnessMap", "rbxassetid://89660087789216")
set(I[945], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[946] = Instance.new("MeshPart")
I[946].Name = "Muzzle Device"
set(I[946], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[946], "CFrame", CFrame.new(-85.70056, 7.7716074, -22.391367, 1, -5.730666e-07, -1.9101756e-07, -5.730666e-07, 1, 1.6570687e-07, -1.9101756e-07, 1.6570687e-07, 1))
set(I[946], "CanCollide", false)
set(I[946], "CanQuery", false)
set(I[946], "CanTouch", false)
set(I[946], "PivotOffset", CFrame.new(2.3841858e-07, -2.9802322e-08, -1.5279511e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[946], "Size", Vector3.new(0.19265532, 0.07666311, 0.076663285))
I[947] = Instance.new("SurfaceAppearance")
I[947].Name = "SurfaceAppearance"
set(I[947], "ColorMap", "rbxassetid://131529180475257")
set(I[947], "ColorMapContent", Content.fromUri("rbxassetid://131529180475257"))
set(I[947], "EmissiveStrength", 0)
set(I[947], "MetalnessMap", "rbxassetid://140299995298567")
set(I[947], "MetalnessMapContent", Content.fromUri("rbxassetid://140299995298567"))
set(I[947], "NormalMap", "rbxassetid://106230169387871")
set(I[947], "NormalMapContent", Content.fromUri("rbxassetid://106230169387871"))
set(I[947], "RoughnessMap", "rbxassetid://102069171701044")
set(I[947], "RoughnessMapContent", Content.fromUri("rbxassetid://102069171701044"))
I[948] = Instance.new("MeshPart")
I[948].Name = "Pistol Grip"
set(I[948], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[948], "CFrame", CFrame.new(-83.256744, 7.4439316, -22.391397, 1, -5.7255363e-07, -1.9084658e-07, -5.7255363e-07, 1, 1.6555853e-07, -1.9084658e-07, 1.6555853e-07, 1))
set(I[948], "CanCollide", false)
set(I[948], "CanQuery", false)
set(I[948], "CanTouch", false)
set(I[948], "PivotOffset", CFrame.new(-4.656613e-10, 3.7252903e-09, 3.7252903e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[948], "Size", Vector3.new(0.30616975, 0.42246914, 0.11614785))
I[949] = Instance.new("SurfaceAppearance")
I[949].Name = "SurfaceAppearance"
set(I[949], "ColorMap", "rbxassetid://97246646777757")
set(I[949], "ColorMapContent", Content.fromUri("rbxassetid://97246646777757"))
set(I[949], "EmissiveStrength", 0)
set(I[949], "MetalnessMap", "rbxassetid://104657583073722")
set(I[949], "MetalnessMapContent", Content.fromUri("rbxassetid://104657583073722"))
set(I[949], "NormalMap", "rbxassetid://92325772565400")
set(I[949], "NormalMapContent", Content.fromUri("rbxassetid://92325772565400"))
set(I[949], "RoughnessMap", "rbxassetid://102739082435503")
set(I[949], "RoughnessMapContent", Content.fromUri("rbxassetid://102739082435503"))
I[950] = Instance.new("MeshPart")
I[950].Name = "Lower Receiver"
set(I[950], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[950], "CFrame", CFrame.new(-83.33826, 7.5741954, -22.39271, 1, -5.662017e-07, -1.8872927e-07, -5.662017e-07, 1, 1.6372178e-07, -1.8872927e-07, 1.6372178e-07, 1))
set(I[950], "CanCollide", false)
set(I[950], "CanQuery", false)
set(I[950], "CanTouch", false)
set(I[950], "PivotOffset", CFrame.new(-7.450581e-09, -1.4901161e-08, 1.4086254e-08, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[950], "Size", Vector3.new(0.7459208, 0.6737708, 0.16133913))
I[951] = Instance.new("SurfaceAppearance")
I[951].Name = "SurfaceAppearance"
set(I[951], "ColorMap", "rbxassetid://111700867168722")
set(I[951], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[951], "EmissiveStrength", 0)
set(I[951], "MetalnessMap", "rbxassetid://75251796769347")
set(I[951], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[951], "NormalMap", "rbxassetid://82872282587648")
set(I[951], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[951], "RoughnessMap", "rbxassetid://89660087789216")
set(I[951], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[952] = Instance.new("MeshPart")
I[952].Name = "Stock"
set(I[952], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[952], "CFrame", CFrame.new(-82.557556, 7.649195, -22.391397, 1, -5.7091654e-07, -1.9030088e-07, -5.7091654e-07, 1, 1.6508514e-07, -1.9030088e-07, 1.6508514e-07, 1))
set(I[952], "CanCollide", false)
set(I[952], "CanQuery", false)
set(I[952], "CanTouch", false)
set(I[952], "PivotOffset", CFrame.new(0, 0, 7.982763e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[952], "Size", Vector3.new(0.9203501, 0.4830534, 0.1581816))
I[953] = Instance.new("SurfaceAppearance")
I[953].Name = "SurfaceAppearance"
set(I[953], "ColorMap", "rbxassetid://128695545321608")
set(I[953], "ColorMapContent", Content.fromUri("rbxassetid://128695545321608"))
set(I[953], "EmissiveStrength", 0)
set(I[953], "MetalnessMap", "rbxassetid://81257500839957")
set(I[953], "MetalnessMapContent", Content.fromUri("rbxassetid://81257500839957"))
set(I[953], "NormalMap", "rbxassetid://74130706964242")
set(I[953], "NormalMapContent", Content.fromUri("rbxassetid://74130706964242"))
set(I[953], "RoughnessMap", "rbxassetid://139539806290118")
set(I[953], "RoughnessMapContent", Content.fromUri("rbxassetid://139539806290118"))
I[954] = Instance.new("MeshPart")
I[954].Name = "Barrel"
set(I[954], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[954], "CFrame", CFrame.new(-84.860596, 7.770997, -22.391397, 1, -6.023814e-07, -2.0078917e-07, -6.023814e-07, 1, 1.7418371e-07, -2.0078917e-07, 1.7418371e-07, 1))
set(I[954], "CanCollide", false)
set(I[954], "CanQuery", false)
set(I[954], "CanTouch", false)
set(I[954], "PivotOffset", CFrame.new(0, 0, 2.6609293e-10, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[954], "Size", Vector3.new(1.5643837, 0.08732408, 0.08732408))
I[955] = Instance.new("SurfaceAppearance")
I[955].Name = "SurfaceAppearance"
set(I[955], "ColorMap", "rbxassetid://102063125253366")
set(I[955], "ColorMapContent", Content.fromUri("rbxassetid://102063125253366"))
set(I[955], "EmissiveStrength", 0)
set(I[955], "MetalnessMap", "rbxassetid://100425469537263")
set(I[955], "MetalnessMapContent", Content.fromUri("rbxassetid://100425469537263"))
set(I[955], "NormalMap", "rbxassetid://107607722016874")
set(I[955], "NormalMapContent", Content.fromUri("rbxassetid://107607722016874"))
set(I[955], "RoughnessMap", "rbxassetid://76972318897759")
set(I[955], "RoughnessMapContent", Content.fromUri("rbxassetid://76972318897759"))
I[956] = Instance.new("MeshPart")
I[956].Name = "Magazine Release"
set(I[956], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[956], "CFrame", CFrame.new(-83.68442, 7.5589957, -22.391428, 1, -5.7357954e-07, -1.9118855e-07, -5.7357954e-07, 1, 1.6585518e-07, -1.9118855e-07, 1.6585518e-07, 1))
set(I[956], "CanCollide", false)
set(I[956], "CanQuery", false)
set(I[956], "CanTouch", false)
set(I[956], "PivotOffset", CFrame.new(-0.00025701523, 0.020808533, 0.018543951, -0.17429525, 4.304232e-08, 0.9846934, 0.9846934, 7.618688e-09, 0.17429525, 1.2059016e-16, 0.99999994, -4.3711395e-08))
set(I[956], "Size", Vector3.new(0.039424986, 0.11419273, 0.050310694))
I[957] = Instance.new("SurfaceAppearance")
I[957].Name = "SurfaceAppearance"
set(I[957], "ColorMap", "rbxassetid://111700867168722")
set(I[957], "ColorMapContent", Content.fromUri("rbxassetid://111700867168722"))
set(I[957], "EmissiveStrength", 0)
set(I[957], "MetalnessMap", "rbxassetid://75251796769347")
set(I[957], "MetalnessMapContent", Content.fromUri("rbxassetid://75251796769347"))
set(I[957], "NormalMap", "rbxassetid://82872282587648")
set(I[957], "NormalMapContent", Content.fromUri("rbxassetid://82872282587648"))
set(I[957], "RoughnessMap", "rbxassetid://89660087789216")
set(I[957], "RoughnessMapContent", Content.fromUri("rbxassetid://89660087789216"))
I[958] = Instance.new("MeshPart")
I[958].Name = "Rear Sight"
set(I[958], "CollisionFidelity", Enum.CollisionFidelity.Default)
set(I[958], "CFrame", CFrame.new(-83.21527, 7.9488487, -22.390543, 1, -5.720407e-07, -1.9067559e-07, -5.720407e-07, 1, 1.654102e-07, -1.9067559e-07, 1.654102e-07, 1))
set(I[958], "CanCollide", false)
set(I[958], "CanQuery", false)
set(I[958], "CanTouch", false)
set(I[958], "PivotOffset", CFrame.new(-3.7252903e-09, 0, -2.0372681e-09, 0.99999994, 9.245825e-24, -2.4492934e-16, -2.4492934e-16, 7.5497894e-08, -0.99999994, 9.245825e-24, 0.99999994, 7.54979e-08))
set(I[958], "Size", Vector3.new(0.1342445, 0.08266276, 0.0804508))
I[959] = Instance.new("SurfaceAppearance")
I[959].Name = "SurfaceAppearance"
set(I[959], "ColorMap", "rbxassetid://77840702516807")
set(I[959], "ColorMapContent", Content.fromUri("rbxassetid://77840702516807"))
set(I[959], "EmissiveStrength", 0)
set(I[959], "MetalnessMap", "rbxassetid://75924154501334")
set(I[959], "MetalnessMapContent", Content.fromUri("rbxassetid://75924154501334"))
set(I[959], "NormalMap", "rbxassetid://89050464398842")
set(I[959], "NormalMapContent", Content.fromUri("rbxassetid://89050464398842"))
set(I[959], "RoughnessMap", "rbxassetid://129553326163042")
set(I[959], "RoughnessMapContent", Content.fromUri("rbxassetid://129553326163042"))
I[960] = Instance.new("Part")
I[960].Name = "Handle"
set(I[960], "BottomSurface", Enum.SurfaceType.Smooth)
set(I[960], "BrickColor", BrickColor.new(1003))
set(I[960], "CFrame", CFrame.new(-83.22098, 7.004064, -22.356638, 1, 1.9021539e-07, -5.7066006e-07, -5.7066006e-07, -1.6501097e-07, 1, -1.9021539e-07, -1, 1.6501097e-07))
set(I[960], "CanCollide", false)
set(I[960], "CanQuery", false)
set(I[960], "CanTouch", false)
set(I[960], "Color", Color3.new(0, 0, 0))
set(I[960], "Material", Enum.Material.SmoothPlastic)
set(I[960], "Size", Vector3.new(0.21335398, 0.1589696, 0.43507472))
set(I[960], "TopSurface", Enum.SurfaceType.Smooth)
set(I[960], "Transparency", 1)
I[961] = Instance.new("Motor6D")
I[961].Name = "Charging Tube"
set(I[961], "C0", CFrame.new(-1.4975891, 0.03479004, 0.8619664, 1, -1.6370905e-11, -5.456968e-12, 5.456968e-12, -4.7339116e-12, -1, -1.6370905e-11, 1, 4.7339016e-12))
I[962] = Instance.new("Motor6D")
I[962].Name = "Bolt"
set(I[962], "C0", CFrame.new(-0.9177246, 0.035003662, 0.81378436, 1, -3.8198777e-11, -1.2732926e-11, 1.2732926e-11, -1.10457875e-11, -1, -3.8198777e-11, 1, 1.1045777e-11))
I[963] = Instance.new("Motor6D")
I[963].Name = "Mag"
set(I[963], "C0", CFrame.new(-0.64224243, 0.03475952, 0.46235728, 1, -5.456968e-12, -1.8189894e-12, 1.8189894e-12, -1.5779739e-12, -1, -5.456968e-12, 1, 1.5779639e-12))
I[964] = Instance.new("Weld")
I[964].Name = "Barrel"
set(I[964], "C0", CFrame.new(-1.6396179, 0.03475952, 0.76693225, 1, -3.1721356e-08, -1.0573785e-08, 1.0573785e-08, -9.172734e-09, -1, -3.1721356e-08, 1, 9.172734e-09))
I[965] = Instance.new("Sound")
I[965].Name = "MagInSound"
set(I[965], "AudioContent", Content.fromUri("rbxassetid://74257804143410"))
set(I[965], "RollOffMaxDistance", 55)
set(I[965], "RollOffMinDistance", 1)
set(I[965], "SoundId", "rbxassetid://74257804143410")
set(I[965], "Volume", 1.3)
I[966] = Instance.new("Weld")
I[966].Name = "Magazine Release"
set(I[966], "C0", CFrame.new(-0.46343994, 0.03479004, 0.5549314, 1, -2.919478e-09, -9.731593e-10, 9.731593e-10, -8.4421337e-10, -1, -2.919478e-09, 1, 8.442133e-10))
I[967] = Instance.new("Sound")
I[967].Name = "GunShot"
set(I[967], "AudioContent", Content.fromUri("rbxassetid://74569750894589"))
set(I[967], "RollOffMaxDistance", 425)
set(I[967], "RollOffMinDistance", 14)
set(I[967], "RollOffMode", Enum.RollOffMode.Linear)
set(I[967], "SoundId", "rbxassetid://74569750894589")
set(I[967], "Volume", 10)
I[968] = Instance.new("Weld")
I[968].Name = "Magazine Catch"
set(I[968], "C0", CFrame.new(-0.48757935, 0.036621094, 0.6347902, 1, -3.432433e-09, -1.1441443e-09, 1.1441443e-09, -9.925424e-10, -1, -3.432433e-09, 1, 9.925424e-10))
I[969] = Instance.new("Weld")
I[969].Name = "Barrel"
set(I[969], "C0", CFrame.new(-2.5633545, 0.035949707, 0.7700827, -1.931196e-05, -1.364574e-05, -1, -1, -5.672101e-05, 1.9312733e-05, -5.6721274e-05, 1, -1.3644643e-05))
I[970] = Instance.new("Sound")
I[970].Name = "BoltSound1"
set(I[970], "AudioContent", Content.fromUri("rbxassetid://108421516654687"))
set(I[970], "RollOffMaxDistance", 75)
set(I[970], "RollOffMinDistance", 1)
set(I[970], "SoundId", "rbxassetid://108421516654687")
set(I[970], "Volume", 1.3)
I[971] = Instance.new("Weld")
I[971].Name = "Lower Receiver"
set(I[971], "C0", CFrame.new(-0.11727905, 0.036071777, 0.57013106, 1, -4.458343e-09, -1.4861143e-09, 1.4861143e-09, -1.2892006e-09, -1, -4.458343e-09, 1, 1.2892006e-09))
I[972] = Instance.new("Sound")
I[972].Name = "FireMode"
set(I[972], "AudioContent", Content.fromUri("rbxassetid://8553570529"))
set(I[972], "RollOffMaxDistance", 55)
set(I[972], "RollOffMinDistance", 1)
set(I[972], "SoundId", "rbxassetid://8553570529")
set(I[972], "Volume", 3)
I[973] = Instance.new("Weld")
I[973].Name = "Rear Sight"
set(I[973], "C0", CFrame.new(0.005706787, 0.03390503, 0.9447844, 1, -1.380613e-09, -4.6020432e-10, 4.6020432e-10, -3.9922612e-10, -1, -1.380613e-09, 1, 3.9922612e-10))
I[974] = Instance.new("Weld")
I[974].Name = "Trigger"
set(I[974], "C0", CFrame.new(-0.24661255, 0.03479004, 0.53476024, 1, -1.5825208e-10, -5.2750693e-11, 5.2750693e-11, -4.5761103e-11, -1, -1.5825208e-10, 1, 4.576109e-11))
I[975] = Instance.new("Weld")
I[975].Name = "Stock"
set(I[975], "C0", CFrame.new(0.66342163, 0.03475952, 0.64513135, 1, -2.564775e-10, -8.54925e-11, 8.54925e-11, -7.416454e-11, -1, -2.564775e-10, 1, 7.416453e-11))
I[976] = Instance.new("Sound")
I[976].Name = "Equip"
set(I[976], "AudioContent", Content.fromUri("rbxassetid://152206246"))
set(I[976], "RollOffMaxDistance", 43)
set(I[976], "RollOffMinDistance", 1)
set(I[976], "SoundId", "rbxassetid://152206246")
set(I[976], "Volume", 0.43)
I[977] = Instance.new("Motor6D")
I[977].Name = "Charging Handle"
set(I[977], "C0", CFrame.new(-1.6217041, 0.012878418, 0.8745854, 1, -2.7284841e-11, -9.094947e-12, 9.094947e-12, -7.889849e-12, -1, -2.7284841e-11, 1, 7.88984e-12))
I[978] = Instance.new("Sound")
I[978].Name = "MagOutSound"
set(I[978], "AudioContent", Content.fromUri("rbxassetid://119091719180341"))
set(I[978], "RollOffMaxDistance", 55)
set(I[978], "RollOffMinDistance", 1)
set(I[978], "SoundId", "rbxassetid://119091719180341")
set(I[978], "Volume", 1.3)
I[979] = Instance.new("Weld")
I[979].Name = "MuzzleFlash"
set(I[979], "C0", CFrame.new(-2.8385925, 0.034484863, 0.7748139, 1, 3.1919764e-05, -1.8189894e-12, 1.81904e-12, -1.580844e-12, -1, -3.1919764e-05, 1, 1.5808743e-12))
I[980] = Instance.new("Weld")
I[980].Name = "DustPart"
set(I[980], "C0", CFrame.new(0.34851074, 0.030395508, 0.5500028, -2.0489367e-07, 4.6789605e-06, -1, -1, -3.1498584e-07, 2.0488855e-07, -3.149817e-07, 1, 4.6789633e-06))
I[981] = Instance.new("Weld")
I[981].Name = "Gas Tube"
set(I[981], "C0", CFrame.new(-1.46344, 0.02017212, 0.8655703, 1, -2.280467e-08, -7.601557e-09, 7.601557e-09, -6.5943326e-09, -1, -2.280467e-08, 1, 6.5943326e-09))
I[982] = Instance.new("Sound")
I[982].Name = "GunShotFar"
set(I[982], "AudioContent", Content.fromUri("rbxassetid://88883241859623"))
set(I[982], "RollOffMaxDistance", 3755)
set(I[982], "RollOffMinDistance", 425)
set(I[982], "RollOffMode", Enum.RollOffMode.Linear)
set(I[982], "SoundId", "rbxassetid://88883241859623")
set(I[982], "Volume", 10)
I[983] = Instance.new("Weld")
I[983].Name = "Handguard"
set(I[983], "C0", CFrame.new(-1.4910889, 0.0345459, 0.7680023, 1, -1.3887984e-08, -4.629328e-09, 4.629328e-09, -4.015931e-09, -1, -1.3887984e-08, 1, 4.015931e-09))
I[984] = Instance.new("Sound")
I[984].Name = "Click"
set(I[984], "AudioContent", Content.fromUri("rbxassetid://108221299985037"))
set(I[984], "RollOffMaxDistance", 9.6)
set(I[984], "RollOffMinDistance", 1)
set(I[984], "SoundId", "rbxassetid://108221299985037")
set(I[984], "Volume", 3)
I[985] = Instance.new("Weld")
I[985].Name = "Selector"
set(I[985], "C0", CFrame.new(-0.16403198, 0.022583008, 0.66691136, 1, -8.6765795e-10, -2.8921932e-10, 2.8921932e-10, -2.5089705e-10, -1, -8.6765795e-10, 1, 2.5089705e-10))
I[986] = Instance.new("Weld")
I[986].Name = "Pistol Grip"
set(I[986], "C0", CFrame.new(-0.0357666, 0.03475952, 0.43986726, 1, -1.893568e-09, -6.311893e-10, 6.311893e-10, -5.475552e-10, -1, -1.893568e-09, 1, 5.4755517e-10))
I[987] = Instance.new("Sound")
I[987].Name = "GunShotClose"
set(I[987], "AudioContent", Content.fromUri("rbxassetid://111492550193009"))
set(I[987], "RollOffMaxDistance", 239)
set(I[987], "RollOffMinDistance", 1)
set(I[987], "RollOffMode", Enum.RollOffMode.Linear)
set(I[987], "SoundId", "rbxassetid://111492550193009")
set(I[987], "Volume", 10)
I[988] = Instance.new("Weld")
I[988].Name = "BulletHolePart"
set(I[988], "C0", CFrame.new(0.096092224, 0.018203735, 0.7213378, -1.9021539e-07, -5.7066e-07, -1, -1, 1.6501109e-07, 1.9021527e-07, 1.6501097e-07, 1, -5.7066006e-07))
I[989] = Instance.new("Sound")
I[989].Name = "BoltSound2"
set(I[989], "AudioContent", Content.fromUri("rbxassetid://117210711656872"))
set(I[989], "RollOffMaxDistance", 75)
set(I[989], "RollOffMinDistance", 1)
set(I[989], "SoundId", "rbxassetid://117210711656872")
set(I[989], "Volume", 1.3)
I[990] = Instance.new("Weld")
I[990].Name = "Muzzle Device"
set(I[990], "C0", CFrame.new(-2.4795837, 0.034729004, 0.7675421, 1, -2.406523e-09, -8.021743e-10, 8.021743e-10, -6.958843e-10, -1, -2.406523e-09, 1, 6.9588424e-10))
I[991] = Instance.new("Weld")
I[991].Name = "Shell762U"
set(I[991], "C0", CFrame.new(0.946167, 0.03604126, 0.4945135, 1.8189894e-12, -1, -5.456968e-12, 1, -1.8189894e-12, -1.5779739e-12, -1.5779639e-12, 5.456968e-12, 1))
I[992] = Instance.new("Weld")
I[992].Name = "Upper Receiver"
set(I[992], "C0", CFrame.new(-0.38409424, 0.03475952, 0.74029946, 1, -4.9112714e-11, -1.6370905e-11, 1.6370905e-11, -1.4201725e-11, -1, -4.9112714e-11, 1, 1.42017145e-11))

-- Instance references (PrimaryPart, Part0, Part1, ...)
set(I[2], "PrimaryPart", I[75])
set(I[6], "Value", I[7])
set(I[10], "Part0", I[7])
set(I[10], "Part1", I[277])
set(I[17], "Value", I[19])
set(I[22], "Part0", I[19])
set(I[22], "Part1", I[148])
set(I[36], "Value", I[38])
set(I[41], "Part0", I[38])
set(I[41], "Part1", I[148])
set(I[45], "Value", I[47])
set(I[51], "Part0", I[47])
set(I[51], "Part1", I[148])
set(I[57], "Value", I[59])
set(I[64], "Part0", I[59])
set(I[64], "Part1", I[148])
set(I[68], "Value", I[70])
set(I[72], "Part0", I[70])
set(I[72], "Part1", I[148])
set(I[77], "Part0", I[75])
set(I[77], "Part1", I[277])
set(I[83], "Part0", I[80])
set(I[83], "Part1", I[148])
set(I[92], "Value", I[94])
set(I[97], "Part0", I[94])
set(I[97], "Part1", I[148])
set(I[123], "Value", I[125])
set(I[126], "Part0", I[125])
set(I[126], "Part1", I[148])
set(I[135], "Part0", I[132])
set(I[135], "Part1", I[277])
set(I[161], "Part0", I[156])
set(I[161], "Part1", I[148])
set(I[168], "Part0", I[164])
set(I[168], "Part1", I[148])
set(I[171], "Value", I[164])
set(I[181], "Part0", I[175])
set(I[181], "Part1", I[277])
set(I[184], "Part0", I[183])
set(I[184], "Part1", I[215])
set(I[185], "Part0", I[183])
set(I[185], "Part1", I[213])
set(I[186], "Part0", I[183])
set(I[186], "Part1", I[231])
set(I[187], "Part0", I[183])
set(I[187], "Part1", I[225])
set(I[188], "Part0", I[183])
set(I[188], "Part1", I[207])
set(I[191], "Part0", I[183])
set(I[191], "Part1", I[205])
set(I[192], "Part0", I[183])
set(I[192], "Part1", I[211])
set(I[193], "Part0", I[183])
set(I[193], "Part1", I[221])
set(I[194], "Part0", I[183])
set(I[194], "Part1", I[233])
set(I[195], "Part0", I[183])
set(I[195], "Part1", I[237])
set(I[196], "Part0", I[183])
set(I[196], "Part1", I[217])
set(I[197], "Part0", I[183])
set(I[197], "Part1", I[223])
set(I[198], "Part0", I[183])
set(I[198], "Part1", I[229])
set(I[199], "Part0", I[183])
set(I[199], "Part1", I[277])
set(I[200], "Part0", I[183])
set(I[200], "Part1", I[219])
set(I[201], "Part0", I[183])
set(I[201], "Part1", I[209])
set(I[202], "Part0", I[183])
set(I[202], "Part1", I[235])
set(I[203], "Part0", I[183])
set(I[203], "Part1", I[227])
set(I[280], "Part0", I[277])
set(I[280], "Part1", I[12])
set(I[281], "Part0", I[277])
set(I[281], "Part1", I[172])
set(I[285], "Part0", I[277])
set(I[285], "Part1", I[291])
set(I[287], "Part0", I[277])
set(I[287], "Part1", I[148])
set(I[290], "Part0", I[277])
set(I[290], "Part1", I[87])
set(I[927], "Attachment0", I[925])
set(I[927], "Attachment1", I[926])
set(I[961], "Part0", I[960])
set(I[961], "Part1", I[912])
set(I[962], "Part0", I[960])
set(I[962], "Part1", I[919])
set(I[963], "Part0", I[960])
set(I[963], "Part1", I[921])
set(I[964], "Part0", I[960])
set(I[964], "Part1", I[954])
set(I[966], "Part0", I[960])
set(I[966], "Part1", I[956])
set(I[968], "Part0", I[960])
set(I[968], "Part1", I[938])
set(I[969], "Part0", I[960])
set(I[969], "Part1", I[924])
set(I[971], "Part0", I[960])
set(I[971], "Part1", I[950])
set(I[973], "Part0", I[960])
set(I[973], "Part1", I[958])
set(I[974], "Part0", I[960])
set(I[974], "Part1", I[940])
set(I[975], "Part0", I[960])
set(I[975], "Part1", I[952])
set(I[977], "Part0", I[960])
set(I[977], "Part1", I[915])
set(I[979], "Part0", I[960])
set(I[979], "Part1", I[928])
set(I[980], "Part0", I[960])
set(I[980], "Part1", I[909])
set(I[981], "Part0", I[960])
set(I[981], "Part1", I[934])
set(I[983], "Part0", I[960])
set(I[983], "Part1", I[942])
set(I[985], "Part0", I[960])
set(I[985], "Part1", I[944])
set(I[986], "Part0", I[960])
set(I[986], "Part1", I[948])
set(I[988], "Part0", I[960])
set(I[988], "Part1", I[907])
set(I[990], "Part0", I[960])
set(I[990], "Part1", I[946])
set(I[991], "Part0", I[960])
set(I[991], "Part1", I[902])
set(I[992], "Part0", I[960])
set(I[992], "Part1", I[936])

-- Parenting (last, so properties are set first)
I[1].Parent = ROOT_PARENT
I[2].Parent = I[1]
I[3].Parent = I[2]
I[4].Parent = I[3]
I[5].Parent = I[4]
I[6].Parent = I[4]
I[7].Parent = I[3]
I[8].Parent = I[7]
I[9].Parent = I[7]
I[10].Parent = I[7]
I[11].Parent = I[7]
I[12].Parent = I[2]
I[13].Parent = I[12]
I[14].Parent = I[12]
I[15].Parent = I[2]
I[16].Parent = I[15]
I[17].Parent = I[16]
I[18].Parent = I[16]
I[19].Parent = I[15]
I[20].Parent = I[19]
I[21].Parent = I[19]
I[22].Parent = I[19]
I[23].Parent = I[19]
I[24].Parent = I[2]
I[25].Parent = I[24]
I[26].Parent = I[24]
I[27].Parent = I[26]
I[28].Parent = I[26]
I[29].Parent = I[24]
I[30].Parent = I[24]
I[31].Parent = I[24]
I[32].Parent = I[24]
I[33].Parent = I[24]
I[34].Parent = I[2]
I[35].Parent = I[34]
I[36].Parent = I[35]
I[37].Parent = I[35]
I[38].Parent = I[34]
I[39].Parent = I[38]
I[40].Parent = I[38]
I[41].Parent = I[38]
I[42].Parent = I[38]
I[43].Parent = I[2]
I[44].Parent = I[43]
I[45].Parent = I[44]
I[46].Parent = I[44]
I[47].Parent = I[43]
I[48].Parent = I[47]
I[49].Parent = I[47]
I[50].Parent = I[47]
I[51].Parent = I[47]
I[52].Parent = I[2]
I[53].Parent = I[2]
I[54].Parent = I[2]
I[55].Parent = I[2]
I[56].Parent = I[55]
I[57].Parent = I[56]
I[58].Parent = I[56]
I[59].Parent = I[55]
I[60].Parent = I[59]
I[61].Parent = I[59]
I[62].Parent = I[59]
I[63].Parent = I[59]
I[64].Parent = I[59]
I[65].Parent = I[2]
I[66].Parent = I[2]
I[67].Parent = I[66]
I[68].Parent = I[67]
I[69].Parent = I[67]
I[70].Parent = I[66]
I[71].Parent = I[70]
I[72].Parent = I[70]
I[73].Parent = I[70]
I[74].Parent = I[70]
I[75].Parent = I[2]
I[76].Parent = I[75]
I[77].Parent = I[75]
I[78].Parent = I[2]
I[79].Parent = I[2]
I[80].Parent = I[79]
I[81].Parent = I[80]
I[82].Parent = I[80]
I[83].Parent = I[80]
I[84].Parent = I[80]
I[85].Parent = I[84]
I[86].Parent = I[80]
I[87].Parent = I[2]
I[88].Parent = I[87]
I[89].Parent = I[87]
I[90].Parent = I[2]
I[91].Parent = I[90]
I[92].Parent = I[91]
I[93].Parent = I[91]
I[94].Parent = I[90]
I[95].Parent = I[94]
I[96].Parent = I[94]
I[97].Parent = I[94]
I[98].Parent = I[94]
I[99].Parent = I[2]
I[100].Parent = I[99]
I[101].Parent = I[100]
I[102].Parent = I[99]
I[103].Parent = I[102]
I[104].Parent = I[99]
I[105].Parent = I[104]
I[106].Parent = I[99]
I[107].Parent = I[99]
I[108].Parent = I[107]
I[109].Parent = I[99]
I[110].Parent = I[109]
I[111].Parent = I[99]
I[112].Parent = I[111]
I[113].Parent = I[99]
I[114].Parent = I[113]
I[115].Parent = I[114]
I[116].Parent = I[113]
I[117].Parent = I[116]
I[118].Parent = I[99]
I[119].Parent = I[99]
I[120].Parent = I[119]
I[121].Parent = I[2]
I[122].Parent = I[121]
I[123].Parent = I[122]
I[124].Parent = I[122]
I[125].Parent = I[121]
I[126].Parent = I[125]
I[127].Parent = I[125]
I[128].Parent = I[125]
I[129].Parent = I[125]
I[130].Parent = I[125]
I[131].Parent = I[2]
I[132].Parent = I[131]
I[133].Parent = I[132]
I[134].Parent = I[133]
I[135].Parent = I[132]
I[136].Parent = I[132]
I[137].Parent = I[132]
I[138].Parent = I[132]
I[139].Parent = I[2]
I[140].Parent = I[139]
I[141].Parent = I[139]
I[142].Parent = I[141]
I[143].Parent = I[141]
I[144].Parent = I[141]
I[145].Parent = I[141]
I[146].Parent = I[141]
I[147].Parent = I[141]
I[148].Parent = I[2]
I[149].Parent = I[148]
I[150].Parent = I[148]
I[151].Parent = I[148]
I[152].Parent = I[148]
I[153].Parent = I[148]
I[154].Parent = I[148]
I[155].Parent = I[2]
I[156].Parent = I[155]
I[157].Parent = I[156]
I[158].Parent = I[156]
I[159].Parent = I[156]
I[160].Parent = I[159]
I[161].Parent = I[156]
I[162].Parent = I[156]
I[163].Parent = I[2]
I[164].Parent = I[163]
I[165].Parent = I[164]
I[166].Parent = I[164]
I[167].Parent = I[164]
I[168].Parent = I[164]
I[169].Parent = I[163]
I[170].Parent = I[169]
I[171].Parent = I[169]
I[172].Parent = I[2]
I[173].Parent = I[172]
I[174].Parent = I[2]
I[175].Parent = I[174]
I[176].Parent = I[175]
I[177].Parent = I[175]
I[178].Parent = I[175]
I[179].Parent = I[178]
I[180].Parent = I[175]
I[181].Parent = I[175]
I[182].Parent = I[2]
I[183].Parent = I[182]
I[184].Parent = I[183]
I[185].Parent = I[183]
I[186].Parent = I[183]
I[187].Parent = I[183]
I[188].Parent = I[183]
I[189].Parent = I[183]
I[190].Parent = I[183]
I[191].Parent = I[183]
I[192].Parent = I[183]
I[193].Parent = I[183]
I[194].Parent = I[183]
I[195].Parent = I[183]
I[196].Parent = I[183]
I[197].Parent = I[183]
I[198].Parent = I[183]
I[199].Parent = I[183]
I[200].Parent = I[183]
I[201].Parent = I[183]
I[202].Parent = I[183]
I[203].Parent = I[183]
I[204].Parent = I[182]
I[205].Parent = I[204]
I[206].Parent = I[205]
I[207].Parent = I[204]
I[208].Parent = I[207]
I[209].Parent = I[204]
I[210].Parent = I[209]
I[211].Parent = I[204]
I[212].Parent = I[211]
I[213].Parent = I[204]
I[214].Parent = I[213]
I[215].Parent = I[204]
I[216].Parent = I[215]
I[217].Parent = I[204]
I[218].Parent = I[217]
I[219].Parent = I[204]
I[220].Parent = I[219]
I[221].Parent = I[204]
I[222].Parent = I[221]
I[223].Parent = I[204]
I[224].Parent = I[223]
I[225].Parent = I[204]
I[226].Parent = I[225]
I[227].Parent = I[204]
I[228].Parent = I[227]
I[229].Parent = I[204]
I[230].Parent = I[229]
I[231].Parent = I[204]
I[232].Parent = I[231]
I[233].Parent = I[204]
I[234].Parent = I[233]
I[235].Parent = I[204]
I[236].Parent = I[235]
I[237].Parent = I[204]
I[238].Parent = I[237]
I[239].Parent = I[2]
I[240].Parent = I[2]
I[241].Parent = I[2]
I[242].Parent = I[241]
I[243].Parent = I[242]
I[244].Parent = I[242]
I[245].Parent = I[242]
I[246].Parent = I[242]
I[247].Parent = I[242]
I[248].Parent = I[242]
I[249].Parent = I[242]
I[250].Parent = I[242]
I[251].Parent = I[242]
I[252].Parent = I[242]
I[253].Parent = I[242]
I[254].Parent = I[241]
I[255].Parent = I[254]
I[256].Parent = I[254]
I[257].Parent = I[254]
I[258].Parent = I[254]
I[259].Parent = I[254]
I[260].Parent = I[254]
I[261].Parent = I[260]
I[262].Parent = I[254]
I[263].Parent = I[254]
I[264].Parent = I[254]
I[265].Parent = I[254]
I[266].Parent = I[254]
I[267].Parent = I[266]
I[268].Parent = I[266]
I[269].Parent = I[254]
I[270].Parent = I[269]
I[271].Parent = I[254]
I[272].Parent = I[254]
I[273].Parent = I[254]
I[274].Parent = I[254]
I[275].Parent = I[254]
I[276].Parent = I[254]
I[277].Parent = I[2]
I[278].Parent = I[277]
I[279].Parent = I[277]
I[280].Parent = I[277]
I[281].Parent = I[277]
I[282].Parent = I[277]
I[283].Parent = I[277]
I[284].Parent = I[277]
I[285].Parent = I[277]
I[286].Parent = I[277]
I[287].Parent = I[277]
I[288].Parent = I[277]
I[289].Parent = I[277]
I[290].Parent = I[277]
I[291].Parent = I[2]
I[292].Parent = I[291]
I[293].Parent = I[1]
I[294].Parent = I[293]
I[295].Parent = I[294]
I[296].Parent = I[295]
I[297].Parent = I[296]
I[298].Parent = I[297]
I[299].Parent = I[298]
I[300].Parent = I[298]
I[301].Parent = I[300]
I[302].Parent = I[301]
I[303].Parent = I[301]
I[304].Parent = I[298]
I[305].Parent = I[297]
I[306].Parent = I[295]
I[307].Parent = I[306]
I[308].Parent = I[307]
I[309].Parent = I[308]
I[310].Parent = I[308]
I[311].Parent = I[308]
I[312].Parent = I[307]
I[313].Parent = I[295]
I[314].Parent = I[313]
I[315].Parent = I[314]
I[316].Parent = I[315]
I[317].Parent = I[315]
I[318].Parent = I[315]
I[319].Parent = I[314]
I[320].Parent = I[295]
I[321].Parent = I[320]
I[322].Parent = I[321]
I[323].Parent = I[321]
I[324].Parent = I[323]
I[325].Parent = I[323]
I[326].Parent = I[325]
I[327].Parent = I[326]
I[328].Parent = I[326]
I[329].Parent = I[323]
I[330].Parent = I[295]
I[331].Parent = I[330]
I[332].Parent = I[331]
I[333].Parent = I[331]
I[334].Parent = I[333]
I[335].Parent = I[333]
I[336].Parent = I[333]
I[337].Parent = I[294]
I[338].Parent = I[337]
I[339].Parent = I[338]
I[340].Parent = I[339]
I[341].Parent = I[339]
I[342].Parent = I[341]
I[343].Parent = I[341]
I[344].Parent = I[341]
I[345].Parent = I[294]
I[346].Parent = I[345]
I[347].Parent = I[346]
I[348].Parent = I[347]
I[349].Parent = I[347]
I[350].Parent = I[349]
I[351].Parent = I[349]
I[352].Parent = I[351]
I[353].Parent = I[351]
I[354].Parent = I[353]
I[355].Parent = I[353]
I[356].Parent = I[349]
I[357].Parent = I[345]
I[358].Parent = I[357]
I[359].Parent = I[358]
I[360].Parent = I[358]
I[361].Parent = I[360]
I[362].Parent = I[360]
I[363].Parent = I[360]
I[364].Parent = I[363]
I[365].Parent = I[363]
I[366].Parent = I[365]
I[367].Parent = I[365]
I[368].Parent = I[345]
I[369].Parent = I[368]
I[370].Parent = I[369]
I[371].Parent = I[369]
I[372].Parent = I[371]
I[373].Parent = I[371]
I[374].Parent = I[373]
I[375].Parent = I[374]
I[376].Parent = I[374]
I[377].Parent = I[371]
I[378].Parent = I[345]
I[379].Parent = I[378]
I[380].Parent = I[379]
I[381].Parent = I[380]
I[382].Parent = I[380]
I[383].Parent = I[379]
I[384].Parent = I[345]
I[385].Parent = I[384]
I[386].Parent = I[385]
I[387].Parent = I[386]
I[388].Parent = I[387]
I[389].Parent = I[388]
I[390].Parent = I[388]
I[391].Parent = I[386]
I[392].Parent = I[386]
I[393].Parent = I[385]
I[394].Parent = I[345]
I[395].Parent = I[394]
I[396].Parent = I[395]
I[397].Parent = I[396]
I[398].Parent = I[396]
I[399].Parent = I[396]
I[400].Parent = I[399]
I[401].Parent = I[399]
I[402].Parent = I[401]
I[403].Parent = I[401]
I[404].Parent = I[395]
I[405].Parent = I[345]
I[406].Parent = I[405]
I[407].Parent = I[406]
I[408].Parent = I[406]
I[409].Parent = I[408]
I[410].Parent = I[408]
I[411].Parent = I[410]
I[412].Parent = I[410]
I[413].Parent = I[412]
I[414].Parent = I[412]
I[415].Parent = I[408]
I[416].Parent = I[345]
I[417].Parent = I[416]
I[418].Parent = I[417]
I[419].Parent = I[418]
I[420].Parent = I[418]
I[421].Parent = I[418]
I[422].Parent = I[417]
I[423].Parent = I[345]
I[424].Parent = I[423]
I[425].Parent = I[424]
I[426].Parent = I[425]
I[427].Parent = I[425]
I[428].Parent = I[427]
I[429].Parent = I[428]
I[430].Parent = I[428]
I[431].Parent = I[427]
I[432].Parent = I[425]
I[433].Parent = I[424]
I[434].Parent = I[345]
I[435].Parent = I[434]
I[436].Parent = I[435]
I[437].Parent = I[436]
I[438].Parent = I[436]
I[439].Parent = I[438]
I[440].Parent = I[438]
I[441].Parent = I[440]
I[442].Parent = I[440]
I[443].Parent = I[436]
I[444].Parent = I[435]
I[445].Parent = I[345]
I[446].Parent = I[445]
I[447].Parent = I[446]
I[448].Parent = I[447]
I[449].Parent = I[447]
I[450].Parent = I[449]
I[451].Parent = I[450]
I[452].Parent = I[450]
I[453].Parent = I[447]
I[454].Parent = I[446]
I[455].Parent = I[345]
I[456].Parent = I[455]
I[457].Parent = I[456]
I[458].Parent = I[457]
I[459].Parent = I[457]
I[460].Parent = I[459]
I[461].Parent = I[460]
I[462].Parent = I[460]
I[463].Parent = I[457]
I[464].Parent = I[456]
I[465].Parent = I[294]
I[466].Parent = I[465]
I[467].Parent = I[466]
I[468].Parent = I[467]
I[469].Parent = I[468]
I[470].Parent = I[468]
I[471].Parent = I[468]
I[472].Parent = I[467]
I[473].Parent = I[294]
I[474].Parent = I[473]
I[475].Parent = I[474]
I[476].Parent = I[475]
I[477].Parent = I[476]
I[478].Parent = I[477]
I[479].Parent = I[478]
I[480].Parent = I[478]
I[481].Parent = I[478]
I[482].Parent = I[478]
I[483].Parent = I[477]
I[484].Parent = I[476]
I[485].Parent = I[476]
I[486].Parent = I[475]
I[487].Parent = I[473]
I[488].Parent = I[487]
I[489].Parent = I[488]
I[490].Parent = I[488]
I[491].Parent = I[490]
I[492].Parent = I[490]
I[493].Parent = I[492]
I[494].Parent = I[492]
I[495].Parent = I[494]
I[496].Parent = I[494]
I[497].Parent = I[494]
I[498].Parent = I[494]
I[499].Parent = I[490]
I[500].Parent = I[473]
I[501].Parent = I[500]
I[502].Parent = I[501]
I[503].Parent = I[501]
I[504].Parent = I[503]
I[505].Parent = I[503]
I[506].Parent = I[505]
I[507].Parent = I[505]
I[508].Parent = I[507]
I[509].Parent = I[507]
I[510].Parent = I[507]
I[511].Parent = I[503]
I[512].Parent = I[473]
I[513].Parent = I[512]
I[514].Parent = I[513]
I[515].Parent = I[513]
I[516].Parent = I[515]
I[517].Parent = I[515]
I[518].Parent = I[515]
I[519].Parent = I[518]
I[520].Parent = I[519]
I[521].Parent = I[519]
I[522].Parent = I[519]
I[523].Parent = I[519]
I[524].Parent = I[473]
I[525].Parent = I[524]
I[526].Parent = I[525]
I[527].Parent = I[525]
I[528].Parent = I[527]
I[529].Parent = I[527]
I[530].Parent = I[527]
I[531].Parent = I[473]
I[532].Parent = I[531]
I[533].Parent = I[532]
I[534].Parent = I[533]
I[535].Parent = I[534]
I[536].Parent = I[535]
I[537].Parent = I[535]
I[538].Parent = I[533]
I[539].Parent = I[533]
I[540].Parent = I[532]
I[541].Parent = I[473]
I[542].Parent = I[541]
I[543].Parent = I[542]
I[544].Parent = I[542]
I[545].Parent = I[544]
I[546].Parent = I[544]
I[547].Parent = I[546]
I[548].Parent = I[546]
I[549].Parent = I[548]
I[550].Parent = I[548]
I[551].Parent = I[294]
I[552].Parent = I[551]
I[553].Parent = I[552]
I[554].Parent = I[553]
I[555].Parent = I[553]
I[556].Parent = I[555]
I[557].Parent = I[555]
I[558].Parent = I[551]
I[559].Parent = I[558]
I[560].Parent = I[559]
I[561].Parent = I[560]
I[562].Parent = I[560]
I[563].Parent = I[560]
I[564].Parent = I[559]
I[565].Parent = I[551]
I[566].Parent = I[565]
I[567].Parent = I[566]
I[568].Parent = I[567]
I[569].Parent = I[567]
I[570].Parent = I[567]
I[571].Parent = I[566]
I[572].Parent = I[551]
I[573].Parent = I[572]
I[574].Parent = I[573]
I[575].Parent = I[574]
I[576].Parent = I[574]
I[577].Parent = I[576]
I[578].Parent = I[577]
I[579].Parent = I[577]
I[580].Parent = I[574]
I[581].Parent = I[573]
I[582].Parent = I[551]
I[583].Parent = I[582]
I[584].Parent = I[583]
I[585].Parent = I[584]
I[586].Parent = I[584]
I[587].Parent = I[584]
I[588].Parent = I[587]
I[589].Parent = I[588]
I[590].Parent = I[588]
I[591].Parent = I[584]
I[592].Parent = I[583]
I[593].Parent = I[294]
I[594].Parent = I[593]
I[595].Parent = I[594]
I[596].Parent = I[595]
I[597].Parent = I[595]
I[598].Parent = I[597]
I[599].Parent = I[597]
I[600].Parent = I[597]
I[601].Parent = I[593]
I[602].Parent = I[601]
I[603].Parent = I[602]
I[604].Parent = I[602]
I[605].Parent = I[604]
I[606].Parent = I[604]
I[607].Parent = I[604]
I[608].Parent = I[607]
I[609].Parent = I[608]
I[610].Parent = I[608]
I[611].Parent = I[593]
I[612].Parent = I[611]
I[613].Parent = I[612]
I[614].Parent = I[612]
I[615].Parent = I[614]
I[616].Parent = I[614]
I[617].Parent = I[614]
I[618].Parent = I[614]
I[619].Parent = I[618]
I[620].Parent = I[619]
I[621].Parent = I[619]
I[622].Parent = I[593]
I[623].Parent = I[622]
I[624].Parent = I[623]
I[625].Parent = I[623]
I[626].Parent = I[625]
I[627].Parent = I[625]
I[628].Parent = I[625]
I[629].Parent = I[593]
I[630].Parent = I[629]
I[631].Parent = I[630]
I[632].Parent = I[631]
I[633].Parent = I[631]
I[634].Parent = I[630]
I[635].Parent = I[294]
I[636].Parent = I[635]
I[637].Parent = I[636]
I[638].Parent = I[637]
I[639].Parent = I[638]
I[640].Parent = I[638]
I[641].Parent = I[638]
I[642].Parent = I[637]
I[643].Parent = I[635]
I[644].Parent = I[643]
I[645].Parent = I[644]
I[646].Parent = I[644]
I[647].Parent = I[646]
I[648].Parent = I[646]
I[649].Parent = I[646]
I[650].Parent = I[649]
I[651].Parent = I[650]
I[652].Parent = I[650]
I[653].Parent = I[635]
I[654].Parent = I[653]
I[655].Parent = I[654]
I[656].Parent = I[654]
I[657].Parent = I[656]
I[658].Parent = I[656]
I[659].Parent = I[656]
I[660].Parent = I[635]
I[661].Parent = I[660]
I[662].Parent = I[661]
I[663].Parent = I[661]
I[664].Parent = I[663]
I[665].Parent = I[663]
I[666].Parent = I[665]
I[667].Parent = I[666]
I[668].Parent = I[666]
I[669].Parent = I[663]
I[670].Parent = I[635]
I[671].Parent = I[670]
I[672].Parent = I[671]
I[673].Parent = I[671]
I[674].Parent = I[673]
I[675].Parent = I[673]
I[676].Parent = I[673]
I[677].Parent = I[294]
I[678].Parent = I[677]
I[679].Parent = I[678]
I[680].Parent = I[679]
I[681].Parent = I[680]
I[682].Parent = I[680]
I[683].Parent = I[680]
I[684].Parent = I[680]
I[685].Parent = I[679]
I[686].Parent = I[294]
I[687].Parent = I[686]
I[688].Parent = I[687]
I[689].Parent = I[688]
I[690].Parent = I[689]
I[691].Parent = I[689]
I[692].Parent = I[689]
I[693].Parent = I[688]
I[694].Parent = I[294]
I[695].Parent = I[694]
I[696].Parent = I[695]
I[697].Parent = I[696]
I[698].Parent = I[696]
I[699].Parent = I[698]
I[700].Parent = I[698]
I[701].Parent = I[698]
I[702].Parent = I[694]
I[703].Parent = I[702]
I[704].Parent = I[703]
I[705].Parent = I[703]
I[706].Parent = I[705]
I[707].Parent = I[705]
I[708].Parent = I[705]
I[709].Parent = I[694]
I[710].Parent = I[709]
I[711].Parent = I[710]
I[712].Parent = I[710]
I[713].Parent = I[712]
I[714].Parent = I[712]
I[715].Parent = I[694]
I[716].Parent = I[715]
I[717].Parent = I[716]
I[718].Parent = I[717]
I[719].Parent = I[717]
I[720].Parent = I[719]
I[721].Parent = I[720]
I[722].Parent = I[720]
I[723].Parent = I[717]
I[724].Parent = I[716]
I[725].Parent = I[694]
I[726].Parent = I[725]
I[727].Parent = I[726]
I[728].Parent = I[727]
I[729].Parent = I[728]
I[730].Parent = I[729]
I[731].Parent = I[729]
I[732].Parent = I[727]
I[733].Parent = I[727]
I[734].Parent = I[727]
I[735].Parent = I[726]
I[736].Parent = I[294]
I[737].Parent = I[736]
I[738].Parent = I[737]
I[739].Parent = I[738]
I[740].Parent = I[738]
I[741].Parent = I[740]
I[742].Parent = I[740]
I[743].Parent = I[740]
I[744].Parent = I[743]
I[745].Parent = I[744]
I[746].Parent = I[744]
I[747].Parent = I[736]
I[748].Parent = I[747]
I[749].Parent = I[748]
I[750].Parent = I[749]
I[751].Parent = I[749]
I[752].Parent = I[749]
I[753].Parent = I[748]
I[754].Parent = I[736]
I[755].Parent = I[754]
I[756].Parent = I[755]
I[757].Parent = I[755]
I[758].Parent = I[757]
I[759].Parent = I[757]
I[760].Parent = I[757]
I[761].Parent = I[760]
I[762].Parent = I[760]
I[763].Parent = I[762]
I[764].Parent = I[762]
I[765].Parent = I[762]
I[766].Parent = I[736]
I[767].Parent = I[766]
I[768].Parent = I[767]
I[769].Parent = I[768]
I[770].Parent = I[768]
I[771].Parent = I[770]
I[772].Parent = I[771]
I[773].Parent = I[771]
I[774].Parent = I[771]
I[775].Parent = I[771]
I[776].Parent = I[770]
I[777].Parent = I[768]
I[778].Parent = I[767]
I[779].Parent = I[736]
I[780].Parent = I[779]
I[781].Parent = I[780]
I[782].Parent = I[781]
I[783].Parent = I[782]
I[784].Parent = I[783]
I[785].Parent = I[783]
I[786].Parent = I[783]
I[787].Parent = I[783]
I[788].Parent = I[781]
I[789].Parent = I[781]
I[790].Parent = I[780]
I[791].Parent = I[736]
I[792].Parent = I[791]
I[793].Parent = I[792]
I[794].Parent = I[793]
I[795].Parent = I[794]
I[796].Parent = I[795]
I[797].Parent = I[795]
I[798].Parent = I[795]
I[799].Parent = I[795]
I[800].Parent = I[794]
I[801].Parent = I[793]
I[802].Parent = I[793]
I[803].Parent = I[792]
I[804].Parent = I[736]
I[805].Parent = I[804]
I[806].Parent = I[805]
I[807].Parent = I[806]
I[808].Parent = I[807]
I[809].Parent = I[808]
I[810].Parent = I[808]
I[811].Parent = I[807]
I[812].Parent = I[806]
I[813].Parent = I[805]
I[814].Parent = I[294]
I[815].Parent = I[814]
I[816].Parent = I[815]
I[817].Parent = I[816]
I[818].Parent = I[817]
I[819].Parent = I[817]
I[820].Parent = I[817]
I[821].Parent = I[816]
I[822].Parent = I[814]
I[823].Parent = I[822]
I[824].Parent = I[823]
I[825].Parent = I[824]
I[826].Parent = I[825]
I[827].Parent = I[826]
I[828].Parent = I[826]
I[829].Parent = I[824]
I[830].Parent = I[824]
I[831].Parent = I[823]
I[832].Parent = I[814]
I[833].Parent = I[832]
I[834].Parent = I[833]
I[835].Parent = I[833]
I[836].Parent = I[835]
I[837].Parent = I[835]
I[838].Parent = I[835]
I[839].Parent = I[814]
I[840].Parent = I[839]
I[841].Parent = I[840]
I[842].Parent = I[841]
I[843].Parent = I[842]
I[844].Parent = I[843]
I[845].Parent = I[843]
I[846].Parent = I[841]
I[847].Parent = I[841]
I[848].Parent = I[840]
I[849].Parent = I[814]
I[850].Parent = I[849]
I[851].Parent = I[850]
I[852].Parent = I[851]
I[853].Parent = I[851]
I[854].Parent = I[851]
I[855].Parent = I[850]
I[856].Parent = I[294]
I[857].Parent = I[856]
I[858].Parent = I[857]
I[859].Parent = I[858]
I[860].Parent = I[859]
I[861].Parent = I[860]
I[862].Parent = I[859]
I[863].Parent = I[859]
I[864].Parent = I[858]
I[865].Parent = I[856]
I[866].Parent = I[865]
I[867].Parent = I[866]
I[868].Parent = I[867]
I[869].Parent = I[868]
I[870].Parent = I[867]
I[871].Parent = I[867]
I[872].Parent = I[866]
I[873].Parent = I[856]
I[874].Parent = I[873]
I[875].Parent = I[874]
I[876].Parent = I[874]
I[877].Parent = I[876]
I[878].Parent = I[876]
I[879].Parent = I[878]
I[880].Parent = I[878]
I[881].Parent = I[856]
I[882].Parent = I[881]
I[883].Parent = I[882]
I[884].Parent = I[882]
I[885].Parent = I[884]
I[886].Parent = I[884]
I[887].Parent = I[886]
I[888].Parent = I[884]
I[889].Parent = I[856]
I[890].Parent = I[889]
I[891].Parent = I[890]
I[892].Parent = I[890]
I[893].Parent = I[892]
I[894].Parent = I[892]
I[895].Parent = I[293]
I[896].Parent = I[293]
I[897].Parent = I[293]
I[898].Parent = I[293]
I[899].Parent = I[293]
I[900].Parent = I[899]
I[901].Parent = I[293]
I[902].Parent = I[901]
I[903].Parent = I[902]
I[904].Parent = I[902]
I[905].Parent = I[902]
I[906].Parent = I[902]
I[907].Parent = I[901]
I[908].Parent = I[907]
I[909].Parent = I[901]
I[910].Parent = I[909]
I[911].Parent = I[909]
I[912].Parent = I[293]
I[913].Parent = I[912]
I[914].Parent = I[293]
I[915].Parent = I[293]
I[916].Parent = I[915]
I[917].Parent = I[293]
I[918].Parent = I[917]
I[919].Parent = I[293]
I[920].Parent = I[919]
I[921].Parent = I[293]
I[922].Parent = I[921]
I[923].Parent = I[293]
I[924].Parent = I[293]
I[925].Parent = I[924]
I[926].Parent = I[924]
I[927].Parent = I[924]
I[928].Parent = I[293]
I[929].Parent = I[928]
I[930].Parent = I[928]
I[931].Parent = I[928]
I[932].Parent = I[928]
I[933].Parent = I[293]
I[934].Parent = I[933]
I[935].Parent = I[934]
I[936].Parent = I[933]
I[937].Parent = I[936]
I[938].Parent = I[933]
I[939].Parent = I[938]
I[940].Parent = I[933]
I[941].Parent = I[940]
I[942].Parent = I[933]
I[943].Parent = I[942]
I[944].Parent = I[933]
I[945].Parent = I[944]
I[946].Parent = I[933]
I[947].Parent = I[946]
I[948].Parent = I[933]
I[949].Parent = I[948]
I[950].Parent = I[933]
I[951].Parent = I[950]
I[952].Parent = I[933]
I[953].Parent = I[952]
I[954].Parent = I[933]
I[955].Parent = I[954]
I[956].Parent = I[933]
I[957].Parent = I[956]
I[958].Parent = I[933]
I[959].Parent = I[958]
I[960].Parent = I[293]
I[961].Parent = I[960]
I[962].Parent = I[960]
I[963].Parent = I[960]
I[964].Parent = I[960]
I[965].Parent = I[960]
I[966].Parent = I[960]
I[967].Parent = I[960]
I[968].Parent = I[960]
I[969].Parent = I[960]
I[970].Parent = I[960]
I[971].Parent = I[960]
I[972].Parent = I[960]
I[973].Parent = I[960]
I[974].Parent = I[960]
I[975].Parent = I[960]
I[976].Parent = I[960]
I[977].Parent = I[960]
I[978].Parent = I[960]
I[979].Parent = I[960]
I[980].Parent = I[960]
I[981].Parent = I[960]
I[982].Parent = I[960]
I[983].Parent = I[960]
I[984].Parent = I[960]
I[985].Parent = I[960]
I[986].Parent = I[960]
I[987].Parent = I[960]
I[988].Parent = I[960]
I[989].Parent = I[960]
I[990].Parent = I[960]
I[991].Parent = I[960]
I[992].Parent = I[960]
end
return function()
-- Generated from Studio selection
local CS = game:GetService("CollectionService")
local ROOT_PARENT = workspace
local I = {}
local function set(o, p, v)
	local ok, err = pcall(function() o[p] = v end)
	if not ok then warn(`Could not set {o.ClassName}.{p}: {err}`) end
end
local parts = {}
for _, m in script.Parent:GetChildren() do
	if m:IsA("ModuleScript") and m.Name:match("^Part%d+$") then
		table.insert(parts, m)
	end
end
table.sort(parts, function(a, b) return a.Name < b.Name end)
for _, m in parts do
	require(m)(I, set, CS, ROOT_PARENT)
end
print("Rebuilt " .. #parts .. " part(s).")
end
