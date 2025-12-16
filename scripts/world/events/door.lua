local e, super = Class(Event)

function e:init(data)
    super.init(self, data)

    self.collider = Hitbox(self, 0, 0, 40, 80)

    self.solid = true
end

function e:onInteract(player, dir)
	Assets.playSound("dooropen", .4, .3 + math.random()*.02)
    self:remove()
	Mod:openDoor()
end

return e