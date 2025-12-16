local monster, super = Class(Object, "monster2")

function monster:init()
	super.init(self)
	
	Mod.monster2_spawned = true
	
	self.face = 1
	self.facetime = .1
	
	self.x = Game.world.player.x + 2000
	
	Assets.playSound("impact", .6, .01)
	
	self.despawn = 0
	
	self.afterimages = {}
	
	self.layer = WORLD_LAYERS.below_ui
end

function monster:update()
	self.facetime = self.facetime - DT
	
	for i=#self.afterimages,1,-1 do
		local img = self.afterimages[i]
		img.alpha = img.alpha - DT*2
		if img.alpha <= 0 then
			img:remove()
			table.remove(self.afterimages, i)
		end
	end
	
	if self.facetime <= 0 then
		self.facetime = .15
		self.face = self.face%5+1
		local s = Sprite("monster2/"..self.face)
		Game.world:addChild(s)
		s.x = self.x
		s.y = self.y
		s:setScale(2,2)
		s:setOrigin(.5,.5)
		s:setLayer(self.layer)
		s.alpha = 1-math.abs(self.x - Game.world.player.x)*.003
		table.insert(self.afterimages, s)
	end
	
	if Game.world.player.alpha == 1 then
		self.despawn = 0
		self.x = Utils.approach(self.x, Game.world.player.x, 10*DTMULT)
		self.y = Utils.approach(Game.world.player.y-32, 240, math.abs(self.x - Game.world.player.x))
		if self.x == Game.world.player.x then
			Game.world:hurtParty(20)
		end
	else
		self.despawn = self.despawn + DT
		if self.despawn > 7.5 then
			self:remove()
		end
		self.x = Utils.approach(self.x, Game.world.player.x+2000, 10*DTMULT)
		self.y = Utils.approach(Game.world.player.y-32, 240, math.abs(self.x - Game.world.player.x))
	end
	
	super.update(self)
end

function monster:remove()
	Mod.monster2_spawned = false
	for i=#self.afterimages,1,-1 do
		self.afterimages[i]:remove()
	end
	Assets.playSound("deathnoise", .3, .2)
	super.remove(self)
end

return monster