local Bird = require("entities.bird")
local Ground = require("entities.ground")
local Pipe = require("entities.pipe")
local PipeManager = require("entities.PipeManager")
local GAME_STATE = require("game_state")
local Menu = require("ui.menu")
local SHARED_FONTS = require("fonts.shared_fonts")

local bird = nil
local ground = Ground.new()
local PIPE_START_TIMER = 200
local timer = 0
local pipe_manager = nil
local bg = nil
local pipe_up_image = nil
local pipe_shaft_image = nil
local pipe_down_image = nil

local game_state = GAME_STATE.MENU

local menu_options = {
  { label = "New Game", action = function() game_state = GAME_STATE.PLAYING end },
  { label = "Options",  action = 2 },
  { label = "Quit",     action = love.event.quit }
}
local menu = Menu.new(menu_options, "LUVVY BIRD")

local bird_images = {}
local grass_image = nil


----------------------------------------------------------------------
-- LÖVE callbacks
----------------------------------------------------------------------

local function reset()
  bird = nil
  pipe_manager = nil
  timer = 0
  bird = Bird.new(Bird.bird_images)
  pipe_manager = PipeManager.new()
end

function love.load()
  bg = love.graphics.newImage('/assets/background/background.png')
  bg:setFilter("nearest", "nearest") -- Pixel art

  pipe_up_image    = love.graphics.newImage('/assets/pipe/pipe.png')
  pipe_shaft_image = love.graphics.newImage('/assets/pipe/pipe1.png')
  pipe_down_image  = love.graphics.newImage('/assets/pipe/pipe2.png')

  Pipe.up          = pipe_up_image
  Pipe.shaft       = pipe_shaft_image
  Pipe.down        = pipe_down_image

  table.insert(bird_images, love.graphics.newImage('/assets/bird/bird1.png'))
  table.insert(bird_images, love.graphics.newImage('/assets/bird/bird2.png'))
  table.insert(bird_images, love.graphics.newImage('/assets/bird/bird3.png'))

  Bird.bird_images  = bird_images

  grass_image       = love.graphics.newImage('/assets/foreground/foreground.png')
  Ground.ground     = grass_image
  Ground.tile_width = Ground.ground:getWidth()

  reset()

  SHARED_FONTS.menu_font = love.graphics.newFont("fonts/04B_30__.TTF", 30)
  SHARED_FONTS.title_font = love.graphics.newFont("fonts/04B_30__.TTF", 40)
end

function love.update(dt)
  if game_state == GAME_STATE.PLAYING then
    bird:update(dt)
    timer = timer + 1
    if (timer > PIPE_START_TIMER) then
      pipe_manager:update(dt)
    end
    ground:update(dt)
  elseif game_state == GAME_STATE.MENU then
    menu:update(dt)
  end
end

function love.keypressed(key)
  if game_state == GAME_STATE.PLAYING then
    if key == "q" then
      reset()
      game_state = GAME_STATE.MENU
    end
    if key == "a" then bird:jump() end
  elseif game_state == GAME_STATE.MENU then
    if key == "down" then menu:menu_down() end
    if key == "up" then menu:menu_up() end
    if key == "q" then love.event.quit() end
    if key == "return" then
      menu_options[menu:get_selected_item()].action()
    end
  end
end

function love.mousepressed(x, y, button)

end

function play_game()
  if bg then
    love.graphics.draw(bg, 0, 0, 0, 4, 3, 0, 0)
  end
  pipe_manager:draw()
  bird:draw()
  ground:draw()
end

function love.draw()
  love.graphics.setBackgroundColor(0, 0, 0)
  if game_state == GAME_STATE.PLAYING then
    play_game()
  elseif game_state == GAME_STATE.MENU then
    menu:draw()
  else
    play_game()
  end
end
