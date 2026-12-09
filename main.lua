function love.load()
  player = love.graphics.newImage("sprites/player.png")
  playerX = 400
  playerY = 300
  playerSpeed = 200

end

function love.update(dt)
  if love.keyboard.isDown("a")then
    playerX = playerX - playerSpeed * dt
  end
   if love.keyboard.isDown("d")then
    playerX = playerX + playerSpeed * dt
  end
   if love.keyboard.isDown("w")then
    playerY = playerY - playerSpeed * dt
  end
   if love.keyboard.isDown("s")then
    playerY = playerY + playerSpeed * dt
  end

function love.draw()
    love.graphics.clear(0.02,0.02,0.08)
    love.graphics.setColor(1,1,1)
    love.graphics.draw(
      player,
      playerX,
      playerY,
      0,
      2,
      2,
      player:getWidth() / 2,
      player:getHeight() / 2
    )
  end
end
