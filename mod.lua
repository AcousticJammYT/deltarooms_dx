Mod.stamina = 5
Mod.charge = 80
Mod.batteries = 0

Mod.last_battery = 0
Mod.blue_count = 0

Mod.spawnt = 100

local crucial = {RoomUI=true, monster=true, monster2=true, DarkCover=true}

function Mod:init()
	love.window.setTitle("A-000")
	--love.window.setIcon()
	
	Utils.hook(World, "openMenu", function(orig, self) end)
	Utils.hook(World, "loadMap", function(orig, self, ...)
		orig(self, ...)
		self.camera:setBounds(-3200,-2400,math.huge,math.huge)
		
		self:addChild(RoomUI())
		
		self:addChild(Mod.back_collision)
		
		Game.world:addChild(DarkCover())
		
		Game:setBorder()
		
		-- reset health for quickreloads
		Game.party[1].lw_health = 20
	end)
	Utils.hook(World, "addChild", function(orig, self, child)
		orig(self, child)
		if not crucial[child.id] then
			child.x = child.x + Mod.room*11*40
		end
	end)
	Utils.hook(World, "update", function(orig, self, ...)
		Mod.stamina = math.min(Mod.stamina + DT, 5)
		
		orig(self, ...)
		
		Mod.spawnt = Mod.spawnt - DT
		if Mod.spawnt < 0 then
			Mod.spawnt = math.random(100,200)
			if Mod.room >= 200 and not Mod.monster2_spawned then
				Game.world:addChild(monster2())
			end
		end
	end)
	
	Utils.hook(Player, "handleMovement", function(orig, self)
		local walk_x = 0
		local walk_y = 0

		if     Input.down("left")  then walk_x = walk_x - 1
		elseif Input.down("right") then walk_x = walk_x + 1 end
		if     Input.down("up")    then walk_y = walk_y - 1
		elseif Input.down("down")  then walk_y = walk_y + 1 end

		self.moving_x = walk_x
		self.moving_y = walk_y

		local running = Input.down("cancel")
		if running and (walk_x ~= 0 or walk_y ~= 0) then
			Mod.stamina = math.max(Mod.stamina - DT*2, 0)
		end
		running = running and Mod.stamina > 0

		local speed = 5
		if running then
			speed = 8
		end

		self:move(walk_x, walk_y, speed * DTMULT)
	end)
	
	Mod.amb = Assets.getSound("paper_surf"):clone()
	Mod.amb:setLooping(true)
	Mod.amb:setPitch(.1)
	Mod.amb:setVolume(.1)
	Mod.amb:play()
	
	Mod.amb2 = Assets.getSound("error"):clone()
	Mod.amb2:setLooping(true)
	Mod.amb2:setPitch(.05)
	Mod.amb2:setVolume(.02)
	Mod.amb2:play()
	
    print("Loaded "..self.info.name.."!")
end

local step = 0
function Mod:onFootstep()
	step = step%2+1
	Assets.playSound("step"..step, 1)
end

local rooms = {"lockers","2lockers","3lockers","sideroom","table","cornerlockers","eroom"}

Mod.back_collision = Event()
Mod.back_collision.solid = true
Mod.back_collision.collider = Hitbox(Mod.back_collision, 0,0,40,400)

Mod.room = 0

function Mod:openDoor()
	Mod.room = Mod.room + 1
	Mod.amb:setVolume(math.min(.5, .1+Mod.room/200))
	Mod.amb2:setVolume(Mod.amb:getVolume()/5)
	
	Mod.blue_count = Mod.blue_count + 2
	
	if Mod.room >= 60 and math.random() < 1/40 and not Mod.monster_spawned then
		Game.world:addChild(monster())
	end
	
	love.window.setTitle("A-"..string.format("%.3d",Mod.room))
	
	local map = Registry.createMap(Utils.pick(rooms))
	Utils.hook(map, "loadHitboxes", function(orig, self, layer)
		layer.offsetx = layer.offsetx + Mod.room*11*40
		return orig(self, layer)
	end)
	map:loadMapData(map.data)
	Utils.merge(Game.world.map.collision, map.collision)
	Mod.back_collision.x = Mod.room*11*40 - 2000 + 240
	for i=#Game.world.map.collision,1,-1 do
		if Game.world.map.collision[i].x < Mod.back_collision.x then
			table.remove(Game.world.map.collision, i)
		end
	end
	for i=#Game.world.children,1,-1 do
		if not crucial[Game.world.children[i].id] and Game.world.children[i].x < Mod.back_collision.x then
			Game.world.children[i]:remove()
		end
	end
end