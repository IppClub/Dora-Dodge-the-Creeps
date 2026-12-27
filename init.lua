-- [tsx]: init.tsx
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith -- 1
local ____exports = {} -- 1
local StartUp, Game -- 1
local ____DoraX = require("DoraX") -- 2
local React = ____DoraX.React -- 2
local toNode = ____DoraX.toNode -- 2
local reference = ____DoraX.reference -- 2
local ____Dora = require("Dora") -- 3
local Audio = ____Dora.Audio -- 3
local Director = ____Dora.Director -- 3
local Node = ____Dora.Node -- 3
local Sprite = ____Dora.Sprite -- 3
local Vec2 = ____Dora.Vec2 -- 3
local View = ____Dora.View -- 3
local emit = ____Dora.emit -- 3
local sleep = ____Dora.sleep -- 3
local thread = ____Dora.thread -- 3
local tolua = ____Dora.tolua -- 3
local App = ____Dora.App -- 3
local ____InputManager = require("InputManager") -- 4
local CreateManager = ____InputManager.CreateManager -- 4
local Trigger = ____InputManager.Trigger -- 4
local GamePad = ____InputManager.GamePad -- 4
local function Pressed(keyName, buttonName) -- 6
	return Trigger.Selector({ -- 7
		Trigger.KeyPressed(keyName), -- 8
		Trigger.ButtonPressed(buttonName) -- 9
	}) -- 9
end -- 6
local inputManager = CreateManager({ -- 26
	Game = { -- 27
		Up = Pressed("W", "dpup"), -- 28
		Down = Pressed("S", "dpdown"), -- 29
		Left = Pressed("A", "dpleft"), -- 30
		Right = Pressed("D", "dpright") -- 31
	}, -- 31
	UI = {Start = Trigger.Selector({ -- 33
		Trigger.KeyDown("Return"), -- 35
		Trigger.ButtonDown("start"), -- 36
		Trigger.ButtonDown("a") -- 37
	})} -- 37
}) -- 37
local InputUp = inputManager:getEventName("Up") -- 42
local InputDown = inputManager:getEventName("Down") -- 43
local InputLeft = inputManager:getEventName("Left") -- 44
local InputRight = inputManager:getEventName("Right") -- 45
local InputStart = inputManager:getEventName("Start") -- 46
inputManager:getNode():addTo(Director.ui) -- 48
local ____opt_0 = toNode(React.createElement(GamePad, { -- 48
	inputManager = inputManager, -- 48
	noLeftStick = true, -- 48
	noRightStick = true, -- 48
	noButtonPad = true, -- 48
	noTriggerPad = true, -- 48
	noControlPad = true -- 48
})) -- 48
if ____opt_0 ~= nil then -- 48
	____opt_0:addTo(Director.ui) -- 50
end -- 50
local function playAnimation(node, name) -- 62
	node:removeAllChildren() -- 63
	local interval = 0.2 -- 64
	local frames = { -- 65
		Sprite(("Image/art.clip|" .. name) .. "1") or Sprite(), -- 66
		Sprite(("Image/art.clip|" .. name) .. "2") or Sprite() -- 67
	} -- 67
	for ____, frame in ipairs(frames) do -- 69
		if __TS__StringStartsWith(name, "enemy") then -- 69
			frame.angle = -90 -- 71
		end -- 71
		frame:addTo(node) -- 73
	end -- 73
	local i = 0 -- 75
	node:loop(function() -- 76
		frames[i + 1].visible = true -- 77
		i = (i + 1) % 2 -- 78
		frames[i + 1].visible = false -- 79
		sleep(interval) -- 80
		return false -- 81
	end) -- 76
end -- 62
local width = 480 -- 85
local height = 700 -- 86
local hw = width / 2 -- 87
local hh = height / 2 -- 88
local DesignSceneHeight = height -- 90
local function updateViewSize() -- 91
	local camera = tolua.cast(Director.currentCamera, "Camera2D") -- 92
	if camera then -- 92
		camera.zoom = View.size.height / DesignSceneHeight -- 94
	end -- 94
end -- 91
updateViewSize() -- 97
Director.entry:onAppChange(function(settingName) -- 98
	if settingName == "Size" then -- 98
		updateViewSize() -- 100
	end -- 100
end) -- 98
local function Enemy(world, score) -- 104
	local dir = math.random(0, 3) -- 105
	local angle = math.random(dir * 90 + 25, dir * 90 + 180 - 25) -- 106
	local pos = Vec2.zero -- 107
	local minW = -hw - 40 -- 108
	local maxW = hw + 40 -- 108
	local minH = -hh - 40 -- 109
	local maxH = hh + 40 -- 109
	local randW = math.random(minW, maxW) -- 110
	local randH = math.random(minH, maxH) -- 111
	repeat -- 111
		local ____switch13 = dir -- 111
		local ____cond13 = ____switch13 == 0 -- 111
		if ____cond13 then -- 111
			pos = Vec2(minW, randH) -- 113
			break -- 113
		end -- 113
		____cond13 = ____cond13 or ____switch13 == 1 -- 113
		if ____cond13 then -- 113
			pos = Vec2(randW, maxH) -- 114
			break -- 114
		end -- 114
		____cond13 = ____cond13 or ____switch13 == 2 -- 114
		if ____cond13 then -- 114
			pos = Vec2(maxW, randH) -- 115
			break -- 115
		end -- 115
		____cond13 = ____cond13 or ____switch13 == 3 -- 115
		if ____cond13 then -- 115
			pos = Vec2(randW, minH) -- 116
			break -- 116
		end -- 116
	until true -- 116
	local radian = math.rad(angle) -- 118
	local velocity = Vec2( -- 119
		math.sin(radian), -- 119
		math.cos(radian) -- 119
	):normalize():mul(200 + score * 2) -- 119
	local ____opt_2 = toNode(React.createElement( -- 119
		"body", -- 119
		{ -- 119
			world = world, -- 119
			group = 0, -- 119
			type = "Dynamic", -- 119
			linearAcceleration = Vec2.zero, -- 119
			x = pos.x, -- 119
			y = pos.y, -- 119
			velocityX = velocity.x, -- 119
			velocityY = velocity.y, -- 119
			angle = angle, -- 119
			onMount = function(node) -- 119
				local enemys = {"enemyFlyingAlt_", "enemySwimming_", "enemyWalking_"} -- 124
				playAnimation( -- 125
					node, -- 125
					enemys[math.random(0, 2) + 1] -- 125
				) -- 125
			end -- 123
		}, -- 123
		React.createElement("disk-fixture", {radius = 40}) -- 123
	)) -- 123
	if ____opt_2 ~= nil then -- 123
		____opt_2:addTo(world) -- 120
	end -- 120
end -- 104
local function Player(world) -- 132
	local node -- 133
	node = toNode(React.createElement( -- 133
		"body", -- 133
		{ -- 133
			world = world, -- 133
			group = 1, -- 133
			type = "Dynamic", -- 133
			linearAcceleration = Vec2.zero, -- 133
			onContactStart = function(other) -- 133
				if other.group == 0 then -- 133
					toNode(React.createElement("label", {fontName = "Xolonium-Regular", fontSize = 80, text = "Game Over", textWidth = 300})) -- 137
					if node ~= nil then -- 137
						node:removeFromParent() -- 138
					end -- 138
					thread(function() -- 139
						sleep(2) -- 140
						Director.entry:removeAllChildren() -- 141
						toNode(React.createElement(StartUp, nil)) -- 142
					end) -- 139
					Audio:stopStream(0.5) -- 144
					Audio:play("Audio/gameover.wav") -- 145
				end -- 145
			end -- 135
		}, -- 135
		React.createElement("disk-fixture", {radius = 40}) -- 135
	)) -- 135
	if not node then -- 135
		error("failed to create player!") -- 151
	end -- 151
	node:addTo(world) -- 152
	local x = 0 -- 153
	local y = 0 -- 153
	node:gslot( -- 154
		InputUp, -- 154
		function() -- 154
			y = 1 -- 154
			return y -- 154
		end -- 154
	) -- 154
	node:gslot( -- 155
		InputDown, -- 155
		function() -- 155
			y = -1 -- 155
			return y -- 155
		end -- 155
	) -- 155
	node:gslot( -- 156
		InputLeft, -- 156
		function() -- 156
			x = -1 -- 156
			return x -- 156
		end -- 156
	) -- 156
	node:gslot( -- 157
		InputRight, -- 157
		function() -- 157
			x = 1 -- 157
			return x -- 157
		end -- 157
	) -- 157
	node:loop(function() -- 158
		local direction = Vec2(x, y):normalize() -- 159
		if direction.length > 0 then -- 159
			node.angle = -math.deg(math.atan(direction.y, direction.x)) + 90 -- 161
		end -- 161
		local newPos = node.position:add(Vec2(x, y):normalize():mul(10 * 60 * App.deltaTime)) -- 163
		node.position = newPos:clamp( -- 164
			Vec2(-hw + 40, -hh + 40), -- 164
			Vec2(hw - 40, hh - 40) -- 164
		) -- 164
		x = 0 -- 165
		y = 0 -- 165
		return false -- 166
	end) -- 158
	local animNode = Node():addTo(node) -- 168
	playAnimation(animNode, "playerGrey_walk") -- 169
end -- 132
local function Background() -- 172
	return React.createElement( -- 172
		"draw-node", -- 172
		nil, -- 172
		React.createElement("rect-shape", {width = width, height = height, fillColor = 4283132780}) -- 172
	) -- 172
end -- 172
StartUp = function() -- 174
	inputManager:popContext() -- 175
	inputManager:pushContext("UI") -- 176
	return React.createElement( -- 177
		React.Fragment, -- 177
		nil, -- 177
		React.createElement(Background, nil), -- 177
		React.createElement("label", {fontName = "Xolonium-Regular", fontSize = 80, text = "Dodge the Creeps!", textWidth = 400}), -- 177
		React.createElement( -- 177
			"draw-node", -- 177
			{y = -150}, -- 177
			React.createElement("rect-shape", {width = 250, height = 80, fillColor = 4282006074}), -- 177
			React.createElement("label", {fontName = "Xolonium-Regular", fontSize = 60, text = "Start"}), -- 177
			React.createElement( -- 177
				"node", -- 177
				{ -- 177
					width = 250, -- 177
					height = 80, -- 177
					onTapped = function() return emit(InputStart) end, -- 177
					onMount = function(node) -- 177
						node:gslot( -- 185
							InputStart, -- 185
							function() -- 185
								Director.entry:removeAllChildren() -- 186
								toNode(React.createElement(Game, nil)) -- 187
							end -- 185
						) -- 185
					end -- 184
				} -- 184
			) -- 184
		) -- 184
	) -- 184
end -- 174
Game = function() -- 195
	inputManager:popContext() -- 196
	inputManager:pushContext("Game") -- 197
	local score = 0 -- 198
	local label = reference() -- 199
	Audio:playStream("Audio/House In a Forest Loop.ogg", true) -- 200
	return React.createElement( -- 201
		"clip-node", -- 201
		{stencil = React.createElement(Background, nil)}, -- 201
		React.createElement(Background, nil), -- 201
		React.createElement( -- 201
			"physics-world", -- 201
			{onMount = function(world) -- 201
				Player(world) -- 205
				world:once(function() -- 206
					local msg = toNode(React.createElement("label", {fontName = "Xolonium-Regular", fontSize = 80, text = "Get Ready!", y = 200})) -- 207
					sleep(1) -- 210
					if msg ~= nil then -- 210
						msg:removeFromParent() -- 211
					end -- 211
					if label.current then -- 211
						label.current.visible = true -- 213
					end -- 213
					world:loop(function() -- 215
						sleep(0.5) -- 216
						Enemy(world, score) -- 217
						return false -- 218
					end) -- 215
				end) -- 206
			end}, -- 204
			React.createElement("contact", {groupA = 0, groupB = 0, enabled = false}), -- 204
			React.createElement("contact", {groupA = 0, groupB = 1, enabled = true}), -- 204
			React.createElement( -- 204
				"body", -- 204
				{ -- 204
					type = "Static", -- 204
					group = 1, -- 204
					onBodyLeave = function() -- 204
						score = score + 1 -- 225
						if label.current then -- 225
							label.current.text = tostring(score) -- 227
						end -- 227
					end -- 224
				}, -- 224
				React.createElement("rect-fixture", {sensorTag = 0, width = width, height = height}) -- 224
			) -- 224
		), -- 224
		React.createElement("label", { -- 224
			ref = label, -- 224
			fontName = "Xolonium-Regular", -- 224
			fontSize = 60, -- 224
			text = "0", -- 224
			y = 300, -- 224
			visible = false -- 224
		}) -- 224
	) -- 224
end -- 195
toNode(React.createElement(StartUp, nil)) -- 238
return ____exports -- 238