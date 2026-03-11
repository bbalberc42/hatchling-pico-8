-- save data functions
function init_save_data()
  cartdata("hatchling_data_00")

  room_saved = false
end

-- reset all cart data
function reset_save_data()
  dset(0, 0)
  dset(1, 0)
end


function load_save_data()
  local save_location   = dget(0)
  local items_collected = dget(1)

  -- set initial location
  if save_location != 0 then
    local mx, my = decode_map_loc(save_location)
    player.x = mx * 8
    player.y = my * 8
    room_saved = true
  end

  -- set items collected
  local item_ndx = 0

  for feather in all(feathers) do
    if (items_collected & (1 << item_ndx)) > 0 then
      feather.collected = true
      player.feathers += 1
    end
    item_ndx += 1
  end
end


function write_save_data(mx, my)
  local items_collected = 0
  local item_ndx        = 0

  -- save location
  local save_loc = encode_map_loc(mx, my)

  -- set items collected
  for feather in all(feathers) do
    if feather.collected then 
      items_collected |= (1 << item_ndx) 
    end
    item_ndx += 1
  end

  dset(0, save_loc)
  dset(1, items_collected)
end

-- encodes the map location of the given map coordinates
function encode_map_loc(mx, my)
  -- my: 0 - 63, shifted up by 7
  -- mx: 0 - 127
  local map_loc = (my << 7) | mx

  return map_loc
end


function decode_map_loc(map_loc)
  local mx = map_loc & ((1 << 7) - 1)
  local my = (map_loc >> 7) & ((1 << 6) - 1)
  return mx, my
end