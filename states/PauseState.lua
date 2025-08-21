PauseState = Class{__includes = BaseState}

function PauseState:enter(paramas)
    self.bird = paramas.bird
    self.pipePairs = paramas.pairs
    self.timer = paramas.timer

    self.score = paramas.score
    self.lastY = paramas.lastY
    self.start = paramas.start

    self.pipeSpace = paramas.pipeSpace
end

function PauseState:update()
    Scrolling = false

    if love.keyboard.wasPressed('p') then
        previousState = 'pause'
        Scrolling = true
        gStateMachine:change('play',{
            bird = self.bird,
            pairs = self.pipePairs,
            timer = self.timer,

            score = self.score,
            lastY = self.lastY,
            start = self.start,

            pipeSpace = self.pipeSpace
        })
    end
end

function PauseState:render()

    love.graphics.printf('Pause',0,100,VirtualWidth,'center')

   love.graphics.setColor(190/255,230/255,255/255,.5)


    for k, pair in pairs(self.pipePairs) do
        pair:render()
    end

    self.bird:render()
end