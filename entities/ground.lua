package.path = package.path .. ";./../?.lua"
local Animation = require("lib.animation_system")

require("colors")
local Ground   = {}
Ground.__index = Ground


function Ground.new()
    local self = setmetatable({}, Ground)
    self.ground_height = 20
    self.grass_height = 40
    self.ground_y=0
    self.x = 0
    return self
end

function Ground:update(dt)
    self.x = self.x - 5
    if self.x < (-Ground.tile_width) then
        self.x = 0
    end
end

function Ground:collides_with_bird(bird)
    
end

function Ground:draw()
    love.graphics.push()

    if Ground.ground then
        self.ground_y = love.graphics.getHeight() - 70
        love.graphics.draw(Ground.ground, self.x,self.ground_y, 0, 3, 2, 2, 0, 0, 0)
        love.graphics.draw(Ground.ground, self.x + Ground.tile_width,
            love.graphics.getHeight() - 70, 0, 3, 2, 2, 0, 0, 0)
    end
  
    love.graphics.pop()
end

return Ground
