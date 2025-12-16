local e, super = Class(Event)

function e:init(data)
    super.init(self, data)
	
	Mod.blue_count = Mod.blue_count + 1
	self.blue = data.properties.blue and Mod.blue_count < math.random(8,10)
	if not self.blue then
		Mod.blue_count = 0
	end
	
    self:setSprite("world/locker_"..data.properties.dir..(self.blue and "_b" or ""))
	
	self:setOrigin(0,.5)
	
    self.collider = Hitbox(self, 0, 40, 40, 40)

    self.solid = true
end

function e:onInteract(player, dir)
	if not self.blue and not Game.world:hasCutscene() then
		Input.clear("confirm")
		Game.world:startCutscene(function(c)
			Assets.playSound("locker")
			Game.world.player.alpha = 0
			c:wait(.5)
			c:wait(function() return not OVERLAY_OPEN and Input.pressed("confirm") end)
			Game.world.player.alpha = 1
			Assets.playSound("locker")
		end)
	end
end

return e