local e, super = Class(Event)

function e:init(data)
    super.init(self, data)
	
	if math.random() < 0.2 and Mod.room >= 90 then
		self:setSprite("world/stick")
		self.exists = true
	end
	
	self:setOrigin(0,1)
	
    self.collider = Hitbox(self, 2, 2, 10, 24)
	
	self.active = false
end

function e:onCollide(player, DT)
	if self.exists then
		self.exists = false
		self:setSprite("world/stick_broken")
		Assets.playSound("sticksnap")
		Mod.monster_speed = Mod.monster_speed + 20
	end
	self:remove()
end

return e