
Class = require 'class'
push = require 'push'

require 'Bird'

require 'Pipe'

require 'PipePair'

require 'Trophy'

require 'StateMachine'
require 'states/BaseState'
require 'states/PlayState'
require 'states/TitleScreenState'
require 'states/ScoreState'
require 'states/CountDownState'
require 'states/PauseState'

WindowWidth =1280
WindowHeight= 720

VirtualWidth = 512
VirtualHeight = 288

local background = love.graphics.newImage('background.png')
local backgroundScroll = 0

local ground = love.graphics.newImage('ground.png')
local groundScroll = 0

local BackgroundSpeed = 30
local GroundSpeed = 60

local BackgroundLoopingPoint = 413
local GroundLoopingPoint = 100

local bird = Bird()

local pipePairs = {}

local startTimer = 0

local lastY = -pipeHeight + math.random(80) + 20

Scrolling = true 


function love.load()
    love.graphics.setDefaultFilter('nearest','nearest')

    love.window.setTitle('Flappy Bird')
    
    smallFont = love.graphics.newFont('font.ttf',8)
    mediumFont = love.graphics.newFont('flappy.ttf',14)
    flappyFont = love.graphics.newFont('flappy.ttf',28)
    hugeFont = love.graphics.newFont('flappy.ttf',56)
    love.graphics.setFont(flappyFont)

    math.randomseed(os.time())

    push:setupScreen(VirtualWidth,VirtualHeight,WindowWidth,WindowHeight,{
        vsync = true,
        fullscreen = false,
        resizable = true
    })
    gStateMachine = StateMachine{
        ['title'] = function() return TitleScreenState() end,
        ['play'] = function() return PlayState() end,
        ['score'] = function() return ScoreState() end,
        ['countDown'] = function() return CountDownState() end,
        ['pause'] = function() return PauseState() end,
            
    }

    sounds = {
        ['jump1'] = love.audio.newSource('sounds/jump.wav','static'),
        ['jump2'] = love.audio.newSource('sounds/jump2.wav','static'),
        ['death'] = love.audio.newSource('sounds/Crash.wav','static'),
        ['point'] = love.audio.newSource('sounds/Jump12.wav','static'),

        ['music'] = love.audio.newSource('marios_way.mp3','static')
    }
    previousState = 'title'

    gStateMachine:change('title')

    sounds['music']:setVolume(.35)
    sounds['jump2']:setVolume(.5)

    sounds['music']:setLooping(true)
    sounds['music']:play()

    love.keyboard.keysPressed = {}

end

function love.resize(w,h)
    push:resize(w,h)
end

function love.keypressed(key)

    love.keyboard.keysPressed[key] = true

    if key == 'escape' then
        love.event.quit()
    end

end

function love.keyboard.wasPressed(key)
    if love.keyboard.keysPressed[key] then
        return true
    else 
        return false
    end
end

function love.mousepressed(x,y,button)
    love.mouse.buttonsPressed[button] = true
end

function love.mouse.wasPressed(button)
    return love.mouse.buttonsPressed[button]
end

function love.update(dt)
    if Scrolling == true then
        backgroundScroll = (backgroundScroll + BackgroundSpeed * dt) % BackgroundLoopingPoint
        groundScroll = (groundScroll + GroundSpeed * dt) % VirtualWidth
    else
        
    end
    gStateMachine:update(dt)

    love.keyboard.keysPressed = {}
    love.mouse.buttonsPressed = {}
end

function love.draw()
    push:start()

    love.graphics.draw(background,-backgroundScroll,0)
    gStateMachine:render()
    love.graphics.draw(ground,-groundScroll,VirtualHeight-16)
    


    push:finish()
end