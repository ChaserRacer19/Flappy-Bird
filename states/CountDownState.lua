CountDownState = Class{__includes = BaseState}

function CountDownState:init()
    self.count = 3
    self.timer = 0

    self.bird =  Bird()
end

function CountDownState:update(dt)
    self.timer = self.timer + dt

    if self.timer>1 then
        self.count= self.count-1
        self.timer=0
    end
    
    if self.count == 0 then
        previousState ='countDown'
        gStateMachine:change('play')
    end
end

function CountDownState:render()
    love.graphics.setFont(hugeFont)
    love.graphics.printf(tostring(self.count),0,64,VirtualWidth,'center')

    self.bird:render()
end