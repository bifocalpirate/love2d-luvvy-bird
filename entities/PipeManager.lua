local Pipe                      = require("entities.pipe")
PipeManager                     = {}
PipeManager.__index             = PipeManager
PipeManager.SPACE_BETWEEN_PIPES = 150
PipeManager.MAX_PIPES           = 4

PipeManager.new                 = function()
    local self = setmetatable({}, PipeManager)
    self.pipes = {}
    self.count = 0
    math.randomseed(os.clock())

    return self
end

function PipeManager:insert_pipe()
    --add it to the front to make removing it from the last position easier
    local window_height = love.graphics.getHeight() / 2
    table.insert(self.pipes, 1,
        Pipe.new(PipeManager.SPACE_BETWEEN_PIPES + (Pipe.WIDTH * self.count),
            (math.random(50, 80) / 100) * window_height, 40,
            true))

    table.insert(self.pipes, 1,
        Pipe.new(PipeManager.SPACE_BETWEEN_PIPES + (Pipe.WIDTH * self.count),
            (math.random(50, 80) / 100) * window_height, 40,
            false))
    self.count = self.count + 2
end

function PipeManager:get_pipes()
    return self.pipes
end

function PipeManager:update(dt)
    for _ = 1, self.count do
        self.pipes[_]:update(dt)
        if self.pipes[_]:expired() then
            --the last item in the list
            self.pipes[_] = nil
            self.count = self.count - 1
        end
    end
    if (self.MAX_PIPES > self.count) then
        self:insert_pipe()
    end
end

function PipeManager:size()
    return self.count
end

function PipeManager:draw()
    for _ = 1, self.count do
        self.pipes[_]:draw()
    end
end

return PipeManager
