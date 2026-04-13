-- based on the platformer tutorial from nerdyteachers.com

function _init()

  -- change the default transparency color
  palt(0, false)
  palt(14, true)

  init_player()
  init_items()
  init_save_data()
  -- debug
  reset_save_data()

  -- load_save_data()

  gravity = 0.4         -- increase falling speed (dy) over time
  friction = 0.76       -- decrease horizontal mvmt (dx) over time
  map_trans_spd = 0.15  -- should be between 0 and 1
  cam_trans_spd = 10

  -- map coordinates
  map_pt  = {x = 0, y = 0}
  cam     = {x = 0, y = 0}

  -- hitbox corners
  hb_p1 = {x = 0, y = 0}
  hb_p2 = {x = 0, y = 0}

  -- map limits
  map_limit = {mx = 128, my = 64}

  -- play music
  music(0, 0, 0)
end


function _update()
  player_update()
  player_animate()
  animate_feathers()
  camera_update()
  map_update()
end


function _draw()
  cls(12)

  map(0, 0, 0, 0, 128, 64)

  -- draw_sky()

  -- draw items
  draw_items()

  -- draw player
  draw_player()

  -- draw hitbox
  -- rect(hb_p1.x, hb_p1.y, hb_p2.x, hb_p2.y, 8)

  -- debug
  -- print_debug_info()
end


function draw_sky()
  rectfill(0, 96, 128, 128, 7)

  for row = 1, 14 do
    spr(68, row * 8, 32, 1, 1)
  end
end


function camera_update()
  --first we need to know how far
  --from cx,cy is from mx*8, my*8.
  cam_diff = 
  {
    x = map_pt.x * 8 - cam.x,
    y = map_pt.y * 8 - cam.y
  }

  --now we add that reduced
  --distance to cx,cy to move
  --them closer to mx*8,my*8
  cam_trans = 
  {
    x = min(abs(cam_diff.x), cam_trans_spd),
    y = min(abs(cam_diff.y), cam_trans_spd)
  }

  if      cam_diff.x > 0  then cam.x += cam_trans.x
  elseif  cam_diff.x < 0  then cam.x -= cam_trans.x
  end

  if      cam_diff.y > 0  then cam.y += cam_trans.y
  elseif  cam_diff.y < 0  then cam.y -= cam_trans.y
  end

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
