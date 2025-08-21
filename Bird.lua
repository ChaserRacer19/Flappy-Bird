
Bird = Class{}

local Gravity = 20


function Bird:init()
    self.image = love.graphics.newImage('bird.png')
    self.width = self.image:getWidth()
    self.height = self.image:getHeight()

    self.x = VirtualWidth/2 - (self.width/2)
    self.y = VirtualHeight/2  - (self.height/2)

    self.dy = 0 

end

function Bird:render()
    love.graphics.draw(self.image,self.x,self.y)
end

function Bird:collides(pipe)
    if (self.x+2) +(self.width-4) >= pipe.x and self.x + 2 <= pipe.x +pipeWidth then
        if (self.y+2) +(self.height-4) >= pipe.y and self.y +2 <= pipe.y + pipeHeight then
            return true
        end
    end

    return false
end

function Bird:scores(pipe)
    if self.x+self.width/2>=pipe.x+pipeWidth then
        return true
    end
    return false
end

function Bird:update(dt)

    if love.keyboard.wasPressed('space') or love.mouse.wasPressed(1) then
        sounds['jump1']:play()
        sounds['jump2']:play()
        self.dy = -5
    else
        self.dy = self.dy + Gravity * dt
    end

    self.y = self.y + self.dy
end