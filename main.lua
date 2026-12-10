

function love.load()
  playerX = 400
  playerY = 300
  playerSpeed = 200

  playerIdle = love.graphics.newImage("sprites/player.png")
  player = playerIdle

playerRight = {
    image = love.graphics.newImage("sprites/player_right.png"),
    quads = {},
    fps = 8,
    time = 0
}
  playerLeft = {
    image = love.graphics.newImage("sprites/player_left.png"),
    quads = {},
    fps = 8,
    time = 0
}
  playerUp = {
    image = love.graphics.newImage("sprites/player_up.png"),
    quads= {},
    fps = 8,
    time = 0
  }
  playerDown = {
    image = love.graphics.newImage("sprites/player_down.png"),
    quads = {},
    fps = 8,
    time = 0
  }
player = playerIdle
playerRight.image:setFilter("nearest","nearest")
playerLeft.image:setFilter("nearest","nearest")
playerUp.image:setFilter("nearest","nearest")
playerDown.image:setFilter("nearest","nearest")

  for i = 0, 1 do
    playerRight.quads[i + 1] = love.graphics.newQuad(i * 32,0,32,32,64,32)
    playerLeft.quads[i + 1] = love.graphics.newQuad(i * 32,0,32,32,64,32)
    playerUp.quads[i + 1] = love.graphics.newQuad(i * 32,0,32,32,64,32)
    playerDown.quads[i + 1] = love.graphics.newQuad(i * 32,0,32,32,64,32)
  end
  player = playerDown

enemy = love.graphics.newImage("sprites/enemy.png")
  enemyX = 600
  enemyY = 200
  enemySpeed = 80

end

function love.update(dt)
  player = playerIdle
  if love.keyboard.isDown("a")then
    playerX = playerX - playerSpeed * dt
    player = playerLeft
  end
   if love.keyboard.isDown("d")then
    playerX = playerX + playerSpeed * dt
    player = playerRight
  end
   if love.keyboard.isDown("w")then
    playerY = playerY - playerSpeed * dt
    player = playerUp
  end
   if love.keyboard.isDown("s")then
    playerY = playerY + playerSpeed * dt
    player = playerDown

  end

  if enemyX < playerX then
    enemyX = enemyX + enemySpeed * dt
  end
  if enemyX > playerX then
    enemyX = enemyX - enemySpeed * dt
  end
  if enemyY < playerY then
    enemyY = enemyY + enemySpeed * dt
  end
  if enemyY> playerY then
    enemyY = enemyY- enemySpeed * dt
  end
  if player ~= playerIdle then
    player.time = player.time + dt
  end
end


function love.draw()
    love.graphics.clear(0.02,0.02,0.08)
    love.graphics.setColor(1,1,1)
if player == playerIdle then
    love.graphics.draw(
        player,
        playerX,
        playerY,
        0,
        4,
        4,
        player:getWidth() / 2,
        player:getHeight() / 2
    )
else
local frame = math.floor(player.time*player.fps) % 2 + 1
    love.graphics.draw(
      player.image,
      player.quads[frame],
      playerX,
      playerY,
      0,
      4,
      4,
      16,
      16
      )
  end
    love.graphics.draw(
        enemy,
        enemyX,
        enemyY,
        0,
        4,
        4,
        enemy:getWidth() / 2,
        enemy:getHeight() / 2
      )

  end



