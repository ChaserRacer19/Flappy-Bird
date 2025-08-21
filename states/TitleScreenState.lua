TitleScreenState = Class{__includes = BaseState}

function TitleScreenState:update(dt)
    if love.keyboard.wasPressed('enter') or love.keyboard.wasPressed('return') then
        previousState = 'TitleScreen'
        gStateMachine:change('countDown')
    end
end

function TitleScreenState:render()
    love.graphics.setFont(flappyFont)
    love.graphics.printf('Flappy Bird', 0,64,VirtualWidth,'center')

    love.graphics.setFont(mediumFont)
    love.graphics.printf('Press Enter',0,100,VirtualWidth,'center')
end