local TileManager = require("tile_manager")
local Camera = require("lib.hump.camera")

-- Base window size
local BASE_WINDOW_WIDTH = 2560
local BASE_WINDOW_HEIGHT = 1440

-- Current window size
local windowWidth = BASE_WINDOW_WIDTH
local windowHeight = BASE_WINDOW_HEIGHT

local scale = {x = 1, y = 1}
local camera
local font
local zoomSpeed = 1.1

-- Conveter from HEX to RGBA
function HEX(hex)
	hex = hex:gsub("#", "") -- '#' を削除

	local r = tonumber(hex:sub(1, 2), 16) / 255
	local g = tonumber(hex:sub(3, 4), 16) / 255
	local b = tonumber(hex:sub(5, 6), 16) / 255
	local a = #hex >= 8 and (tonumber(hex:sub(7, 8), 16) / 255) or 1

	return r, g, b, a
end

------------------------------------------------------------------------------------
--- Resize
------------------------------------------------------------------------------------
function love.resize(w, h)

    scale.x = w / BASE_WINDOW_WIDTH
    scale.y = h / BASE_WINDOW_HEIGHT

    windowWidth = scale.x * w;
    windowHeight = scale.y * h;


    font = love.graphics.newFont(70 * ((scale.x + scale.y) / 2))

    font:setFilter("nearest", "nearest")

    love.graphics.setFont(font)
end

------------------------------------------------------------------------------------
--- Mouse Wheel
------------------------------------------------------------------------------------
function love.wheelmoved(_, y)
    if(y > 0) then
        camera:zoomTo(camera.scale * zoomSpeed)
    else
        camera:zoomTo(camera.scale / zoomSpeed)
    end
end


------------------------------------------------------------------------------------
--- Load
------------------------------------------------------------------------------------
function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
 
    font = love.graphics.newFont(70 * ((scale.x + scale.y) / 2.0))
    love.graphics.setFont(font)

    love.graphics.setBackgroundColor(HEX("#1d2b53"))

    TileManager.init(30,30)

    camera = Camera(0,0, 1.0)
    camera:lookAt(TileManager.centerPosition.x, TileManager.centerPosition.y)
    camera.scale = 7.0

    TileManager.getTileFromCell(14,14):setUnit("Human")
end

------------------------------------------------------------------------------------
--- Update
------------------------------------------------------------------------------------
function love.update(dt)

end

------------------------------------------------------------------------------------
--- Events
------------------------------------------------------------------------------------

-- pushe
function love.mousepressed(_, _, button)
    if button == 3 then
        camera.isDragging = true
    end
end

-- released
function love.mousereleased(_, _,button)
    if button == 3 then
        camera.isDragging = false
    end
end

-- moved
function love.mousemoved(_, _, dx, dy)
    if camera.isDragging then
        camera.x = camera.x + -dx
        camera.y = camera.y + -dy
    end
end


-- ESC to quit
love.keypressed = function(key)
    if key == "escape" then
        love.event.quit()
    end
end

------------------------------------------------------------------------------------
--- Draw
------------------------------------------------------------------------------------
function love.draw()
camera:attach()
    love.graphics.setColor(HEX("#ffffff"))
    TileManager.render()

camera:detach()
end
