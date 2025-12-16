local DarkCover, super = Class(Object, "DarkCover")

function DarkCover:init(x, y, radius, options)
	super.init(self, x, y)
	
	self.flashlight = false
	
	self.layer = WORLD_LAYERS.above_soul

    self.parallax_x = 0
    self.parallax_y = 0
end

function DarkCover:update()
	if Input.pressed("menu") and not OVERLAY_OPEN and Mod.charge > 0 then
		self.flashlight = not self.flashlight
		Assets.playSound("noise", .2)
	end
	if self.flashlight and Game.world.player.alpha > 0 then
		Mod.charge = Mod.charge - DT
	end
	if Mod.charge <= 0 then
		if Mod.batteries > 0 then
			Mod.charge = 80
			Mod.batteries = Mod.batteries - 1
		else
			self.flashlight = false
		end
	end
end

function DarkCover:draw()
	super.draw(self)
	
	local angle = 0
	if Game.world.player.facing == "down" then
		angle = math.pi*.5
	elseif Game.world.player.facing == "left" then
		angle = math.pi
	elseif Game.world.player.facing == "up" then
		angle = math.pi*1.5
	end
    --love.graphics.setColor(0,0,0,Mod.room/100)
	--love.graphics.arc("fill", "pie", 0, 0, 1000, angle - 1, angle + math.pi + 1, 25)
	
	local red = 0
	for k,v in ipairs(Game.world.children) do
		if v.id == "monster" then
			red = red + math.max(0, 1 - math.abs(v.x - Game.world.player.x)/500)
		end
	end
	
    love.graphics.setBlendMode("alpha")
	local screen_canvas = Draw.pushCanvas(SCREEN_WIDTH, SCREEN_HEIGHT)
	local a = math.max(0, 1-Mod.room*.01)
	love.graphics.setColor(a+red,a,a,1)
	love.graphics.rectangle("fill", 0, 0, SCREEN_WIDTH, SCREEN_HEIGHT)
	if self.flashlight and Game.world.player.alpha > 0 then
		local b = .05+a*.95
		love.graphics.setColor(b+red,b,b,1)
		love.graphics.circle("fill",SCREEN_WIDTH*.5, SCREEN_HEIGHT*.5, 250)
		
		b = .1+a*.9
		love.graphics.setColor(b+red,b,b,1)
		love.graphics.circle("fill",SCREEN_WIDTH*.5, SCREEN_HEIGHT*.5, 150)
		
		b = .5+a*.5
		love.graphics.setColor(b+red,b,b,1)
		love.graphics.circle("fill",SCREEN_WIDTH*.5, SCREEN_HEIGHT*.5, 80)
		
		b = .75+a*.25
		love.graphics.setColor(b+red,b,b,1)
		love.graphics.circle("fill",SCREEN_WIDTH*.5, SCREEN_HEIGHT*.5, 60)
		
		love.graphics.setColor(1,1,1,1)
		love.graphics.circle("fill",SCREEN_WIDTH*.5, SCREEN_HEIGHT*.5, 50)
	end
	Draw.popCanvas()
	love.graphics.setBlendMode("multiply", "premultiplied")
    love.graphics.setColor(1,1,1,1)
	Draw.draw(screen_canvas, 0, 0)
	love.graphics.setBlendMode("alpha")
end

return DarkCover