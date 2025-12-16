local UI, super = Class(Object, "RoomUI")

function UI:init()
	super.init(self)
	
	self.layer = WORLD_LAYERS.ui

    self.parallax_x = 0
    self.parallax_y = 0
	
	self.battery = Assets.getTexture("ui/battery")
end

function UI:update()
	
	
	super.update(self)
end

function UI:draw()
	Draw.setColor(0,0,0,.8)
	love.graphics.rectangle("fill", 630-150, 450, 150, 20)
	Draw.setColor(1,1,1,1)
	love.graphics.rectangle("fill", 630-Mod.stamina*30, 450, Mod.stamina*30, 20)
	
	love.graphics.setFont(Assets.getFont("main"))
	love.graphics.print(Mod.batteries, 100, 434)
	love.graphics.draw(self.battery, 10, 430)
	
	for i=0,4 do
		if Mod.charge/80 > i*.2 then
			Draw.setColor(1,1,1,1)
			if Mod.charge/80 < i*.2+.05 then
				Draw.setColor(1,0,0,love.timer.getTime()%1 > .5 and 1 or 0)
			end
			love.graphics.rectangle("fill", 18+i*12, 438, 8, 24)
		end
	end
	
	super.draw(self)
end

return UI
