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
      mx        = 39,
      my        = 52,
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