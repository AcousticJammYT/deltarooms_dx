local e, super = Class(Event)

function e:init(data)
    super.init(self, data)
	
	if data.properties.chance and math.random() > data.properties.chance then
		return
	end
	
	if data.properties.long then
		self:setSprite("world/table_long")
	else
		self:setSprite("world/table")
	end
	
	self:setOrigin(.5,1)
	
    self.collider = Hitbox(self, 4, 14, data.properties.long and 72 or 32, 36)

    self.solid = true
end

return e