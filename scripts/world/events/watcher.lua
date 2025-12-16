local e, super = Class(Event)

function e:init(data)
    super.init(self, data)
	
	if data.properties.chance and math.random() > data.properties.chance and Mod.room >= 50 then
		self:setSprite("monster3/", 1/15)
	
        self:setScale(1)
        self:setOrigin(0.5)

        self.solid = true
        self.layer = WORLD_LAYERS.below_ui
        self:imageshit()
	end

end

function e:update()
    super.update(self)
    if self.solid then
        self.sprite.alpha = self.sprite.alpha - DT
        if self.sprite.alpha < 0 then
            self:remove()
        end
    end
end

function e:imageshit()
    Game.world.timer:every(1/10, function()
        local afterimage1 = AfterImage(self.sprite, 0.6, 0.05)
        --safterimage1:setOrigin(0.8, 0.8)
        afterimage1.graphics.grow_x = 0.05
        afterimage1.graphics.grow_y = 0.05
        

        self:addChild(afterimage1)
    end)
end

return e
