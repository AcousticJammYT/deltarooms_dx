local e, super = Class(Event)

function e:init(data)
    super.init(self, data)
	
	if math.random() < (Mod.room-Mod.last_battery)/1000 then
		self:setSprite("world/battery")
		Mod.last_battery = Mod.room
		self.exists = true
	end
	
	self:setOrigin(0,1)
	
    self.collider = Hitbox(self, 0, 0, 14, 6)
end

function e:onInteract(player, dir)
	if self.exists then
		Mod.batteries = Mod.batteries + 1
	end
	self:remove()
end

return e