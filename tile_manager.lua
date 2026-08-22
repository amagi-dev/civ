------------------------------------------------------------------------------------
--- Tile Manager
------------------------------------------------------------------------------------

local Tile = require("tile")

local TileManager = { }

local width = 0
local height = 0

TileManager.tiles = { }

TileManager.centerPosition = {
    x = 0,
    y = 0
}

function TileManager.getTileFromCell(x,y)

    local tile = TileManager.tiles[y * width + x + 1]
    if(tile) then
        return tile
    end
    return nil

end

function TileManager.init(Wcount,Hcount)
    width = Wcount
    height = Hcount

    for y = 0, Hcount - 1 do
        for x = 0, Wcount - 1 do

            local tile = Tile.new({x = x,y = y})
            table.insert(TileManager.tiles, tile)
        end
    end

    TileManager.centerPosition.y = Hcount * (((Tile.size.height / 3.0) * 2.0) - 1) / 2.0
    TileManager.centerPosition.x = (Wcount) * ((Tile.size.width) / 2.0) + (Tile.size.width / 2.0) - 8

end

function TileManager.render()

    for _, tile in ipairs(TileManager.tiles) do
        love.graphics.draw(tile.sprite,tile.quad,tile.position.x, tile.position.y)
    end
end


return TileManager
