ScoreState = Class{__includes = BaseState}

function ScoreState:enter(paramas)
    self.score = paramas.score
    self.trophy = Trophy(self.score)
end

function ScoreState:update(dt)
    if love.keyboard.wasPressed('enter') or love.keyboard.wasPressed('return') then
        previousState = 'score'
        gStateMachine:change('countDown')
    end


    self.trophy:Update(dt)
end

function ScoreState:render()
    love.graphics.setFont(flappyFont)
    love.graphics.printf('Ooh You lost',0,64,VirtualWidth,'center')

    love.graphics.setFont(mediumFont)
    love.graphics.printf('Your score '..tostring(self.score), 0,100,VirtualWidth,'center')

    self.trophy:render()

    love.graphics.printf(('Press Enter to Play Again!'),0,200,VirtualWidth,'center')
end
