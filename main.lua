

function love.load()
  playerX = 400
  playerY = 300
  playerSpeed = 200
  playerHealth = 100
  damagetimer = 0
  damagedelay = 1
  playerDead = false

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
  enemies ={}
  enemySpeed = 80
  enemytime=0
  enemydelay = 4


bullet = love.graphics.newImage("sprites/bullet.png")
bullet:setFilter("nearest","nearest")
bullets ={}
bulletSpeed = 400
lastDirection="down"

energy = love.graphics.newImage("sprites/energy.png")
energy:setFilter("nearest","nearest")
energies={}
energycollected = 0

  for i =1 ,5 do
    table.insert(energies,{
        x= love.math.random(50,love.graphics.getWidth() - 50),
        y = love.math.random(50,love.graphics.getHeight() -50)
    })
end
 rocket = love.graphics.newImage("sprites/rocket.png")
  rocket:setFilter("nearest","nearest")
  rocketX =400
  rocketY = 150
gamewon = false
end

function love.update(dt)
   if gamewon then
    return
  end

  if playerDead then
    return
  end
  player = playerIdle

  if love.keyboard.isDown("a")then
    playerX = playerX - playerSpeed * dt
    player = playerLeft
    lastDirection ="left"
  end
   if love.keyboard.isDown("d")then
    playerX = playerX + playerSpeed * dt
    player = playerRight
    lastDirection ="right"
  end
   if love.keyboard.isDown("w")then
    playerY = playerY - playerSpeed * dt
    player = playerUp
    lastDirection = "up"
  end
   if love.keyboard.isDown("s")then
    playerY = playerY + playerSpeed * dt
    player = playerDown
    lastDirection = "down"

  end
  if damagetimer > 0 then
    damagetimer = damagetimer - dt
  end
for i,e in ipairs(enemies) do
    if e.x < playerX then
      e.x =e.x + enemySpeed * dt
    end
    if e.x > playerX then
      e.x = e.x -enemySpeed * dt
    end
    if e.y < playerY then
      e.y = e.y + enemySpeed * dt
    end
    if e.y > playerY then
      e.y = e.y - enemySpeed * dt
    end
    local distanceX = playerX - e.x
    local distanceY = playerY - e.y
     if distanceX * distanceX + distanceY * distanceY < 30 * 30 then
     if damagetimer <= 0 and not playerDead then
        playerHealth = playerHealth - 10
        damagetimer = damagedelay

        if playerHealth <= 0 then
          playerHealth =0
          playerDead = true
        end
        end

    end
  end
   enemytime = enemytime + dt
    if enemytime >= enemydelay then
      enemytime=0
     table.insert(enemies,{
        x = love.math.random(100,love.graphics.getWidth() -100),
        y= love.math.random(100,love.graphics.getHeight() - 100),
        health =2
    })
end
 for i = #enemies,1,-1 do
      if enemies[i].health <= 0 then
        table.remove(enemies,i)
      end
      end
  for i = #bullets,1,-1 do
    bullets[i].x=bullets[i].x + bullets[i].dx * bulletSpeed * dt
     bullets[i].y=bullets[i].y + bullets[i].dy * bulletSpeed * dt

  if bullets[i].x<0 or bullets[i].x > love.graphics.getWidth()
   or bullets[i].y<0 or bullets[i].y>love.graphics.getHeight() then
     table.remove(bullets,i)
    else
  for j,e in ipairs(enemies) do
        local distanceX = bullets[i].x -e.x
        local distanceY = bullets[i].y - e.y

    if e.health > 0 and distanceX * distanceX + distanceY * distanceY < 25 * 25 then
          e.health = e.health - 1
          table.remove(bullets,i)
          break
        end
      end
  end


  end


   for i = #energies,1,-1 do
      local distanceX=playerX - energies[i].x
      local distanceY = playerY - energies[i].y
  if distanceX * distanceX + distanceY * distanceY < 25 * 25 then
        energycollected = energycollected + 1
        table.remove(energies,i)

      table.insert(energies,{
            x = love.math.random(50,love.graphics.getWidth() -50),
            y = love.math.random(50,love.graphics.getHeight() - 50)
      })

      end

    end
  if energycollected >=5 and gamewon == false then
      local distanceX = playerX - rocketX
      local distanceY = playerY - rocketY

    if distanceX * distanceX + distanceY * distanceY < 40 * 40 then
        gamewon = true
      end
    end
end



function love.draw()
    love.graphics.clear(0.02,0.02,0.08)
  if gamewon then
    love.graphics.setColor(1,1,1)
    love.graphics.printf(
        "MISSION COMPLETE",
      0,
      200,
      love.graphics.getWidth(),
      "center"
    )
  return
  end
 if playerDead then
   love.graphics.setColor(1,1,1)
  love.graphics.printf(
    "GAME OVER",
    0,
    200,
    love.graphics.getWidth(),
    "center"
  )
  return
end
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
  for i,e in ipairs(enemies) do
    love.graphics.draw(
        enemy,
        e.x,
        e.y,
        0,
        4,
        4,
        enemy:getWidth() / 2,
        enemy:getHeight() / 2
      )
  end
  for i,b in ipairs(bullets) do
      love.graphics.draw(
        bullet,
        b.x,
        b.y,
        0,
        2,
        2,
        bullet:getWidth() / 2,
        bullet:getHeight() / 2
      )
  end
   for i,e in ipairs(energies) do
      love.graphics.draw(
        energy,
        e.x,
        e.y,
        0,
        3,
        3,
        16,
        16
      )
    end
    love.graphics.print("Energy:" ..energycollected.. "/5",20,20,0,2,2)
   love.graphics.setColor(1,1,1)
   love.graphics.print("Health: "..playerHealth,20,65,0,2,2)

  if energycollected >= 5 then
    love.graphics.draw (
      rocket,
      rocketX,
      rocketY,
      0,
      3,
      3,
    rocket:getWidth() / 2,
    rocket:getHeight() / 2
    )
  end
end
function love.keypressed(key)
  if key == "space" then
    local bulletX = playerX
    local bulletY=playerY
    local bulletDx =0
    local bulletDy=0

    if lastDirection == "right" then
      bulletDx =1
    elseif lastDirection == "left" then
      bulletDx =-1
    elseif lastDirection == "up" then
      bulletDy =-1
    elseif lastDirection == "down" then
      bulletDy=1
  end
    table.insert(bullets,{
        x= bulletX,
        y = bulletY,
        dx = bulletDx,
        dy= bulletDy
    }
    )
  end
  end





