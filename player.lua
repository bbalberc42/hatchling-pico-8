function init_player()
  player = 
  {
    sp          = 1,
    -- x           = 16,
    -- y           = (29 * 8),
    x           = (17 * 8),
    y           = (46 * 8),
    w           = 8,
    h           = 8,
    flp         = false,
    dx          = 0,
    dy          = 0,
    max_dx      = 2,
    max_dy      = 5.0,
    acc         = 0.5,
    boost       = 3.5,
    anim        = 0,
    ani_frame   = 1,
    x_state     = "idle",
    y_state     = "landed",
    feathers    = 0,
    jumps_left  = 1,
  }

  idle_sprites  = {1, 2}
  run_sprites   = {17, 18, 19}
end


function player_update()
  -- physics
  player.dy += gravity
  player.dx *= friction

  -- controls
  if btn(⬅️) then
    player.dx       -= player.acc
    player.x_state  = "running"
    player.flp      = true
  end

  if btn(➡️) then
    player.dx       += player.acc
    player.x_state  = "running"
    player.flp      = false
  end

  -- slide
  if player.x_state == "running"
  and player.y_state == "landed"
  and not btn(⬅️)
  and not btn(➡️) then
    player.x_state  = "sliding"
  end

  -- jump
  if btnp(❎)
  and (player.y_state == "landed"
  or player.jumps_left > 0) then
    -- player.dy         -= player.boost
    player.dy         = -player.boost
    player.jumps_left -= 1
    player.y_state    = "jumping"
    sfx(0)
  end

  -- check vertical collision(s)
  if player.dy > 0 then
    -- falling state
    player.y_state = "falling"
    player.dy = limit_speed(player.dy, player.max_dy)

    if player.jumps_left == (player.feathers + 1) then
      -- falling off a ledge subs 1 jump
      -- player.jumps_left -= 1
    end

    if is_landed(player) then
      -- play sound if state changed
      if not prev_landed then
        sfx(1)
      end
      
      player.y_state    = "landed"
      player.jumps_left = player.feathers + 1
      player.dy         = 0
      -- set player position above a ground tile
      player.y          -= ((player.y + player.h + 1) % 8) - 1
    end

  elseif player.dy < 0 then
    -- jumping state
    player.y_state = "jumping"

    if collide_map(player, "up", 0) then
      player.dy = 0
    end
  end

  prev_landed = (player.y_state == "landed")

  -- check horizontal collision(s)
  if player.dx < 0 then
    player.dx = limit_speed(player.dx, player.max_dx)

    if collide_map(player, "left", 0) then
      player.dx = 0
    end
  
  elseif player.dx > 0 then
    player.dx = limit_speed(player.dx, player.max_dx)

    if collide_map(player, "right", 0) then
      player.dx = 0
    end
  end

  -- stop sliding
  if player.x_state == "sliding" then

    if abs(player.dx) < 0.2 then
    -- or player.running then
      player.dx       = 0
      player.x_state  = "idle"
    end
  end

  player.x += player.dx
  player.y += player.dy

  -- limit player to map
  player.x = mid(0, player.x, ((map_limit.mx * 8) - player.w))
  player.y = mid(0, player.y, ((map_limit.my * 8) - player.h))

  -- check item collision
  for feather in all(feathers) do

    if collide_obj(player, feather) 
    and not feather.collected then
      feather.collected = true
      player.feathers   += 1
      sfx(2)
    end
  end

  -- check save point
  if (collide_map(player, "left", 3)
  or  collide_map(player, "right", 3))
  and not room_saved then
    local mx = flr(player.x / 8)
    local my = flr(player.y / 8)

    write_save_data(mx, my)
    room_saved = true
    sfx(3)
  end

end


function player_animate()
  local anim_dt = time() - player.anim

  if player.y_state == "jumping" then
    player.sp = 33
  elseif player.y_state == "falling" then
    player.sp = 34
  elseif player.x_state == "sliding" then
    player.sp = 35

  elseif player.x_state == "running" then

    if anim_dt > 0.1 then
      player.anim = time()
      player.ani_frame += 1
      player.ani_frame = ((player.ani_frame - 1) % #run_sprites) + 1
      player.sp = run_sprites[player.ani_frame]
    end

  else -- player idle

    if anim_dt > 0.3 then
      player.anim = time()
      player.ani_frame += 1
      player.ani_frame = ((player.ani_frame - 1) % #idle_sprites) + 1
      player.sp = idle_sprites[player.ani_frame]
    end
  end
end


function draw_player()
  spr(player.sp, 
      player.x, 
      player.y, 
      1, 
      1, 
      player.flp)
end