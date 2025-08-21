Trophy = Class{}

local images ={
    copper = love.graphics.newImage('trophies/copperTrophy.png'),
    silver = love.graphics.newImage('trophies/silverTrophy.png'),
    gold = love.graphics.newImage('trophies/goldTrophy.png'),
    cry = love.graphics.newImage('trophies/cry.png')

}

function Trophy:init(score)
    self.score = score
    self.trophies = {
        ['copper'] = images.copper,
        ['silver'] = images.silver,
        ['gold'] = images.gold
    }
    self.x=VirtualWidth/2-33
    self.y=120
    self.scaleX=.017
    self.scaleY=.017
    self.image = images.cry
end

function Trophy:Update(dt)
    if self.score>=30 then
        self.image = self.trophies['gold']
        self.x=VirtualWidth/2-25
        self.y=130
        self.scaleX=.15
        self.scaleY=.15
    elseif self.score>=20 then
        self.image = self.trophies['silver']
        self.x=VirtualWidth/2-25
        self.y=130
        self.scaleX=.15
        self.scaleY=.15
    elseif self.score>=10 then
        self.image = self.trophies['copper']
        self.x=VirtualWidth/2-25
        self.y=130
        self.scaleX=.15
        self.scaleY=.15
    end
end

function Trophy:render()
    love.graphics.draw(self.image,self.x,self.y,0,self.scaleX,self.scaleY)
end