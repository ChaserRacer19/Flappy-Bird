PlayState = Class{__includes = BaseState}

pipeSpeed = 60

pipeHeight = 288
pipeWidth = 70





function PlayState:init(paramas)
    if previousState == 'pause' then
      
    else
        self.bird = Bird()
        self.pipePairs = {}
        self.timer = 0

        self.score = 0
        self.lastY = -pipeHeight + math.random(80) + 2
        self.start = true

        self.pipeSpace = 2
    end
end

function PlayState:enter(paramas)
    if previousState == 'pause' then
        self.bird = paramas.bird
        self.pipePairs = paramas.pairs
        self.timer = paramas.timer

        self.score = paramas.score
        self.lastY = paramas.lastY
        self.start = paramas.start

        self.pipeSpace = paramas.pipeSpace
    end
end

function PlayState:update(dt)
    self.timer = self.timer + dt
    if self.start then
        if self.timer > 2 then
            local y = math.max(-pipeHeight +10, math.min(self.lastY+math.random(-50,50), VirtualHeight-90-pipeHeight))
            self.lastY = y

            table.insert(self.pipePairs,PipePair(y))
            self.timer = 0
            self.start=false

        end
    else 
        if self.timer > self.pipeSpace then
            local y = math.max(-pipeHeight +10, math.min(self.lastY+math.random(-50,50), VirtualHeight-90-pipeHeight))
            self.lastY = y

            table.insert(self.pipePairs,PipePair(y))
            self.timer = 0
            if self.score <20 then
                self.pipeSpace = 1+math.random()*(5-1)
            elseif self.score <=30 then
                self.pipeSpace = 1+math.random()*(4-1)
            elseif self.score <=40 then
                self.pipeSpace = 1+math.random()*(3-1)
            end

        end
    end


    self.bird:update(dt)

    for k, pair in pairs(self.pipePairs) do 
        pair:update(dt)

        for l, pipe in pairs(pair.pipes) do 
            if self.bird:scores(pipe) and not pair.scored then
                self.score = self.score + 1
                pair.scored = true
                sounds['point']:play()
            end

            if self.bird:collides(pipe) then
                sounds['death']:play()
                gStateMachine:change('score', {
                    score = self.score
                })
            end
        end

        if pair.remove then
            table.remove(self.pipePairs, k)
        end

    end
        
    if self.bird.y > VirtualHeight-15 then 
        gStateMachine:change('score', {
            score = self.score,
        })
    end

    if love.keyboard.wasPressed('p') then
        previousState = 'play'
        gStateMachine:change('pause', {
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



function PlayState:render()


    for k, pair in pairs(self.pipePairs) do
        pair:render()
    end

    love.graphics.setFont(flappyFont)
    love.graphics.printf(tostring(self.score), 0,64,VirtualWidth,'center')
    --love.graphics.printf(tostring(self.pipeSpace),8,8,VirtualWidth,'center')

    self.bird:render()
end