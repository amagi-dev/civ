local Tile = { }


love.graphics.setDefaultFilter("nearest", "nearest")
local sprite = love.graphics.newImage("sprite.png")


Tile.__index = Tile


Tile.size =
{
    width = sprite:getWidth(),
    height = sprite:getHeight()
}



function Tile.new(pos)

    local self = setmetatable({}, Tile)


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


return Tile
