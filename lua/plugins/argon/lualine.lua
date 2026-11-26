local function memoize_with_ttl(fn, ttl_ms)
  local cache = nil
  local expires_at = 0

  return function()
    local now = vim.uv.now()
    if cache == nil or now >= expires_at then
      cache = fn()
      expires_at = now + ttl_ms
    end
    return cache
  end
end

local function battery_status()
  local battery = vim.fn.system('/usr/bin/python3 /etc/argon/argononeupd.py GETBATTERY'):gsub('%s+$', ''):gsub('%%', '%%%%')
  return battery
end

return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  lazy = false,
  opts = {
    sections = {
      lualine_x = {memoize_with_ttl(battery_status, 60000), 'datetime'},
    },
  }
}
