local monster, super = Class(Object, "monster")

function monster:init()
	super.init(self)
	
	Mod.monster_spawned = true
	
	self.faces = {}
	
	for i=1,6 do
		self.faces[i] = Assets.getTexture("monster/"..i)
	end
	
	self.face1 = math.random(1,6)
	self.face2 = math.random(1,6)
	
	self.facetime = .5
	
	self.x = Game.world.player.x - 40000
	
	self.sound = Assets.getSound("static"):clone()
	self.sound:setVolume(10)
	self.sound:setPitch(.5)
	self.sound:setPosition(-500000,-20)
	self.sound:setLooping(true)
	self.sound:play()
	
	self.despawn = 0
	
	self.layer = WORLD_LAYERS.below_ui
end

function monster:update()
	self.facetime = self.facetime - DT
	
	if self.facetime <= 0 then
		self.facetime = math.random()*.5+.25
		self.face1 = math.random(1,6)
		self.face2 = math.random(1,6)
	end
	
	if Game.world.player.alpha == 1 then
		self.despawn = 0
		self.x = Utils.approach(self.x, Game.world.player.x, 100*DTMULT)
		self.y = Utils.approach(Game.world.player.y-32, 240, math.abs(self.x - Game.world.player.x))
		if self.x == Game.world.player.x then
			Game.world:hurtParty(DTMULT*2)
			Game.world.player.hurt_timer = 0
		end
	else
		self.despawn = self.despawn + DT
		if self.despawn > 7.5 then
			self:remove()
		end
	end
	
	self.sound:setPosition((self.x - Game.world.player.x)*.1, -20)
	
	super.update(self)
end

function monster:draw()
	super.draw(self)
	
	Draw.setColor(1,0,0,1)
	Draw.draw(self.faces[self.face1],-48,-48,0,2)
	Draw.draw(self.faces[self.face2],-48,-48,0,2)
end

function monster:remove()
	Mod.monster_spawned = false
	
	self.sound:stop()
	super.remove(self)
end

return monster