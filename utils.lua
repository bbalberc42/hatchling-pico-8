function collide_map(obj, aim, flag)
  local x = obj.x
  local y = obj.y
  local w = obj.w
  local h = obj.h

  local p1 = {x = 0, y = 0}
  local p2 = {x = 0, y = 0}

  -- put hitbox in front of dir that object is facing
  if aim == "left" then
    hb_p1.x = x - 1
    hb_p1.y = y + 1
    hb_p2.x = x
    hb_p2.y = y + h - 1

  elseif aim == "right" then
    hb_p1.x = x + w - 1
    hb_p1.y = y + 1
    hb_p2.x = x + w
    hb_p2.y = y + h - 1

  elseif aim == "up" then
    hb_p1.x = x + 2
    hb_p1.y = y - 1
    hb_p2.x = x + w - 3
    hb_p2.y = y

  elseif aim == "down" then
    hb_p1.x = x + 2
    hb_p1.y = y + h
    hb_p2.x = x + w - 3
    hb_p2.y = y + h
  end

  -- pixels to tiles
  p1.x = hb_p1.x / 8
  p1.y = hb_p1.y / 8
  p2.x = hb_p2.x / 8
  p2.y = hb_p2.y / 8

  -- check collision
  if fget(mget(p1.x, p1.y), flag)
  -- or fget(mget(p1.x, p2.y), flag)
  -- or fget(mget(p2.x, p1.y), flag)
  or fget(mget(p2.x, p2.y), flag) then
    return true
  else
    return false
  end
end

-- checks for tile collision w/ flag 0, or if obj is just above tile w/ flag 1
function is_landed(obj)
  local landed  = false
  local hitbox  = {x = obj.x + (obj.w / 2), y = (obj.y + obj.h + 1)}
  -- convert pixels to tiles
  local tile    = {x = hitbox.x \ 8, y = hitbox.y \ 8}

  -- fixme: this logic returns false if dy is too high
  landed =  fget(mget(tile.x, tile.y), 1)
            and abs(flr(hitbox.y) - (tile.y * 8)) <= 2

  return landed or collide_map(obj, "down", 0)
end


-- note: both args must be tables w/ the following info:
-- - x: x pos
-- - y: y pos
-- - w: width
-- - h: height
function collide_obj(obj, other)
  if  (other.x + other.w > obj.x)
  and (other.y + other.h > obj.y)
  and (other.x < obj.x + obj.w)
  and (other.y < obj.y + obj.h)
  then
    return true
  end
  
  return false
end


function limit_speed(spd, max_spd)
  -- account for negative spd
  return mid(-max_spd, spd, max_spd)
end


function print_debug_info()
  print("x_state: " .. player.x_state, cam.x + 8, cam.y + 16, 7)
  print("y_state: " .. player.y_state, cam.x + 8, cam.y + 24, 7)
  -- print("jumps_left: " .. player.jumps_left, cam.x + 8, cam.y + 32, 7)
  -- print("player: [" .. player.x .. "," .. player.y .. "]", cam.x + 8, cam.y + 32, 7)
  -- print("room_saved: "  .. tostring(room_saved), cam.x + 8, cam.y + 32, 7)
  print("map: [" .. map_pt.x .. "," .. map_pt.y .. "]", cam.x + 8, cam.y + 32, 7)
  print("cam: [" .. cam.x .. "," .. cam.y .. "]", cam.x + 8, cam.y + 40, 7)
  print("cam_diff: [" .. cam_diff.x .. "," .. cam_diff.y .. "]", cam.x + 8, cam.y + 48, 7)
end