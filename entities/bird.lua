package.path = package.path .. ";./../?.lua"

local Animation = require("lib.animation_system")
require("colors")

Bird = {}
Bird.__index = Bird



function Bird.new(bird_images)
    local self = setmetatable({}, Bird)
    self.x = 75
    self.y = 180
    self.width = 30
    self.height = 20
    self.vy = 0
    self.rotation = 0
    self.GRAVITY = 1200    -- pixels per second^2
    self.JUMP_FORCE = -400 -- negative = upward
    self.MAX_FALL_SPEED = 600
    self.ROTATION_SPEED = 4
    self.current_frame = 1
    self.animation_system = Animation.new(bird_images, 0.1)
    return self
end

function Bird:draw()
    love.graphics.push()
    love.graphics.translate(self.x + self.width / 2, self.y + self.height / 2)
    self.animation_system:draw(-self.width / 2, -self.height / 2, self.rotation, 3, 3, 0, 0)
    love.graphics.pop()
end

function Bird:update(dt)
    self.vy = self.vy + self.GRAVITY * dt

    if self.vy > self.MAX_FALL_SPEED then
        self.vy = self.MAX_FALL_SPEED
    end

    self.y = self.y + self.vy * dt

    local targetRotation = math.atan2(self.vy, 300)
    self.rotation = self.rotation + (targetRotation - self.rotation) * self.ROTATION_SPEED * dt
    self.animation_system:update(dt)
end

function Bird:jump()
    self.vy = self.JUMP_FORCE
end

return Bird
