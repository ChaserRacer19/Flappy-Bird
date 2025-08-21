PipePair = Class{}

local gapHeight = 90

function PipePair:init(y)
    self.x = VirtualWidth + 32

    self.y = y

    if self.y+pipeHeight+gapHeight>VirtualHeight-56 then
        self.y=self.y-(self.y+pipeHeight+gapHeight-(VirtualHeight-56))
    end

    if self.y+pipeHeight<40 then
        self.y=self.y+(40-(self.y+pipeHeight))
    end

    self.pipes = {
        ['upper'] = Pipe('top',self.y),
        ['lower'] = Pipe('bottom',self.y + pipeHeight + gapHeight)
    }

    self.removes = false
    self.scored = false
end

function PipePair:update(dt)
    gapHeight = math.random(80,150)
    if self.x > - pipeWidth then
        self.x = self.x - pipeSpeed*dt
        self.pipes['lower'].x = self.x
        self.pipes['upper'].x = self.x
    else 
        self.remove = true
    end
end

function PipePair:render()
    for k, pipe in pairs(self.pipes) do
        pipe:render()
    end
end