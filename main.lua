-- based on the platformer tutorial from nerdyteachers.com

function _init()

  -- change the default transparency color
  palt(0, false)
  palt(14, true)

  init_player()
  init_items()
  init_save_data()
  -- debug
  -- reset_save_data()

  load_save_data()

  gravity = 0.4         -- increase falling speed (dy) over time
  friction = 0.8        -- decrease horizontal mvmt (dx) over time
  map_trans_spd = 0.30  -- should be between 0 and 1

  -- simple camera
  -- cam_x = 0
  -- cam_y = 0

  -- map coordinates
  map_pt  = {x = 0, y = 0}
  cam     = {x = 0, y = 0}

  -- hitbox corners
  hb_p1 = {x = 0, y = 0}
  hb_p2 = {x = 0, y = 0}

  -- map limits
  map_start = 0
  map_end   = (50 * 8)

  -- play music
  music(0, 0, 0)
end


function _update()
  player_update()
  player_animate()
  -- free_camera_update()
  camera_update()
  map_update()
end


function _draw()
  cls(12)

  map(0, 0, 0, 0, 128, 32)

  -- draw_sky()

  -- draw items
  draw_items()

  -- draw player
  draw_player()

  -- draw hitbox
  -- rect(hb_p1.x, hb_p1.y, hb_p2.x, hb_p2.y, 8)

  -- debug
  print_debug_info()
end


function draw_sky()
  rectfill(0, 96, 128, 128, 7)

  for row = 1, 14 do
    spr(68, row * 8, 32, 1, 1)
  end
end


function free_camera_update()
  -- center camera on player
  cam_x = player.x - 64 + (player.w / 2)
  cam_y = player.y - 64 + (player.h / 2)

  if cam_x < map_start then
    cam_x = map_start
  end
  if cam_x > map_end - 128 then
    cam_x = map_end - 128
  end

  camera(cam_x, cam_y)
end


function camera_update()
  --normally we'd just set cx,cy
  --to mx*8,my*8 which would snap
  --the camera to the current map
  --location. instead we're going
  --to smoothly change cx,cy over
  --time to match mx*8,my*8. we
  --will be reducing the distance
  --between cx,cy and mx*8,my*8
  --by a percentage each time, so
  --when they are far apart, it
  --will change a lot, but as
  --cx,cy gets closer and closer,
  --they'll change less and less.
  --this makes it seem like the 
  --camera smoothly slows down 
  --to a stop when moving.
 
  --first we need to know how far
  --from cx,cy is from mx*8,my*8.
  cx_diff = map_pt.x * 8 - cam.x
  cy_diff = map_pt.y * 8 - cam.y
  
  --it's not worth dealing with
  --tiny amounts of difference
  --between the camera and map
  --location, so just set it to
  --zero if the difference is
  --low enough.
  if (abs(cx_diff) < 0.05) cx_diff = 0
  if (abs(cy_diff) < 0.05) cy_diff = 0
  
  --instead of reducing the
  --distance by a set amount each
  --time, we're going to reduce
  --the distance by a percentage
  --of the distance. this means
  --when it's far away, the
  --camera will move a lot, but
  --as it gets closer, it will
  --only move a little each time.
  --we find that percentage by
  --multiplying the difference
  --in distance by the transition
  --speed that was set in _init()
  cx_diff *= map_trans_spd
  cy_diff *= map_trans_spd
  
  --now we add that reduced
  --distance to cx,cy to move
  --them closer to mx*8,my*8
  cam.x += cx_diff
  cam.y += cy_diff
  
  camera(cam.x, cam.y)
end


function map_update()
  local prev_map_pt = 
  { 
    x = map_pt.x, 
    y = map_pt.y
  }

  map_pt.x = flr(player.x / 128) * 16
  map_pt.y = flr(player.y / 128) * 16

  if prev_map_pt.x != map_pt.x
  or prev_map_pt.y != map_pt.y then
    -- room changed; reset saved flag
    room_saved = false
  end
end
