Pipe = Class{}

local PipeImage = love.graphics.newImage('pipe.png')

pipeSpeed = 60

pipeHeight = 288
pipeWidth = 70

function Pipe:init(orientation, y)
    self.x = VirtualWidth
    self.y = y

    self.width = PipeImage:getWidth()
    self.height = pipeHeight

    self.orientation = orientation
end

function Pipe:update(dt)

end

function Pipe:render()
    love.graphics.draw(PipeImage,self.x,
        (self.orientation == 'top' and self.y + pipeHeight or self.y),
        0,1,self.orientation == 'top' and -1 or 1)
end