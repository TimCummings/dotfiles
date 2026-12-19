-- SearchCount
return {
  condition = function()
    return vim.v.hlsearch ~= 0
  end,

  hl = { bg = 'dark_black', fg = 'dark_yellow' },

  provider = function()
    local ok, count = pcall(vim.fn.searchcount)
    if not ok or not count.total then return '' end

    return string.format('  %d/%d', count.current, math.min(count.total, count.maxcount))
  end,
}
