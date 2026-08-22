local Tile = { }


love.graphics.setDefaultFilter("nearest", "nearest")
local sprite = love.graphics.newImage("sprite.png")


Tile.__index = Tile


Tile.size =
{
    width = 32,
    height = 27
}



function Tile.new(pos)

    local self = setmetatable({}, Tile)
    --self.quad = love.graphics.newQuad(32, 0,32,27, sprite:getDimensions())

    self.quad = love.graphics.newQuad(0, 0,Tile.size.width,Tile.size.height, sprite:getDimensions())

    local offsetSize = 0
    if(pos.y % 2 == 1) then
        offsetSize = self.size.width / 2
    else
        offsetSize = 0
    end

    self.position =
    {
        x =  offsetSize + pos.x * self.size.width,
        y = pos.y * (((self.size.height / 3) * 2) - 1) -- Correction
    }

    self.sprite = sprite

    return self
end


-- Quad setting
function Tile:setUnit(unitType)

    if(unitType == "Human") then
        self.quad = love.graphics.newQuad(Tile.size.width, 0,Tile.size.width,Tile.size.height, sprite:getDimensions())
    end


end



return Tile
