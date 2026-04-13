-- local vars
local feather_tmr       = 0
local feather_anim      = {1, -1, -1, 1}
local feather_anim_ndx  = 0
local feather_tmr_thres = 10

function init_items()
  feathers = 
  {
    {
      mx        = 2,
      my        = 5,
      w         = 6,
      h         = 6,
      collected = false
    },
    {
      mx        = 3,
      my        = 25,
      w         = 6,
      h         = 6,
      collected = false
    },
    {
      mx        = 31,
      my        = 54,
      w         = 6,
      h         = 6,
      collected = false
    },
    {
      mx        = 2,
      my        = 43,
      w         = 6,
      h         = 6,
      collected = false
    }
  }

  for feather in all(feathers) do
    feather.x = feather.mx * 8
    feather.y = feather.my * 8
  end
end


function animate_feathers()
  feather_tmr += 1

  if feather_tmr >= feather_tmr_thres then
    feather_anim_ndx += 1
    feather_anim_ndx = ((feather_anim_ndx - 1) % #feather_anim) + 1
    -- update all uncollected feathers
    for feather in all(feathers) do
      if not feather.collected then
        feather.y += feather_anim[feather_anim_ndx]
      end
    end

    feather_tmr = 0
  end
end


function draw_items()
  -- draw feathers
  for feather in all(feathers) do
    if not feather.collected then
      spr(49,
          feather.x, 
          feather.y, 
          1, 
          1, 
          false)
    end
  end
end