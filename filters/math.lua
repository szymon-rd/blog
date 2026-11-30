-- Set `has-math` when a page contains math, so the template can preload
-- the math font only where it is needed.

local found = false

function Math()
  found = true
end

function Meta(meta)
  if found then meta['has-math'] = true end
  return meta
end
