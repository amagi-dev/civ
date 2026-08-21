------------------------------------------------------------------------------------
--- Tile Manager
------------------------------------------------------------------------------------

local Tile = require("tile")

local TileManager = { }


TileManager.tiles = { }

TileManager.tileSize = {
    width = Tile.size.width,
    height = Tile.size.height,
}

TileManager.centerPosition = {
    x = 0,
    y = 0
}

function TileManager.init(Wcount,Hcount)


    for y = 0, Hcount - 1 do
        for x = 0, Wcount - 1 do

            local tile = Tile.new({x = x,y = y})
            table.insert(TileManager.tiles, tile)
        end
    end

    TileManager.centerPosition.y = Hcount * (((TileManager.tileSize.height / 3.0) * 2.0) - 1) / 2.0
    TileManager.centerPosition.x = (Wcount) * ((TileManager.tileSize.width) / 2.0) + (TileManager.tileSize.width / 2.0) - 8

end








function TileManager.render()

    for _, tile in ipairs(TileManager.tiles) do
        love.graphics.draw(tile.sprite, tile.position.x, tile.position.y,0,1,1)
        --love.graphics.draw(tile.sprite, tile.position.x, tile.position.y,0,10,10)
    end
end


return TileManager
