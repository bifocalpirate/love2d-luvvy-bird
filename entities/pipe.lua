require("colors")
Pipe = {}
Pipe.__index = Pipe

Pipe.WIDTH = 150

Pipe.new = function(x, height, ground, top)
    local self       = setmetatable({}, Pipe)
    self.SPEED       = 200
    self.x           = x
    self.top         = top or false
    self.height      = height
    self.ground      = ground
    self.not_visible = false
    return self
end

function Pipe:update(dt)
    self.x = self.x - self.SPEED * dt
    if (self.x + Pipe.WIDTH) < 0 and not self:expired() then --passed the left edge
        self.not_visible = true
    end
end

function Pipe:expired()
    return self.not_visible
end

function Pipe:draw()
    if not self.top then
        local sx = Pipe.WIDTH / Pipe.up:getWidth()
        local sy = self.height / Pipe.up:getHeight()
        local y = love.graphics.getHeight() - self.ground - self.height
        love.graphics.draw(Pipe.shaft, self.x, y, 0, sx, sy)
    else
        local sx = Pipe.WIDTH / Pipe.down:getWidth()
        local sy = self.height / Pipe.down:getHeight()
        love.graphics.draw(Pipe.shaft, self.x, 0, 0, sx, sy)
    end
end

return Pipe
