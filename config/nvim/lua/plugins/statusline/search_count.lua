-- SearchCount
return {
  condition = function()
    return vim.v.hlsearch ~= 0
  end,

  hl = { bg = 'dark_black', fg = 'dark_yellow' },

  provider = function()
    local ok, count = pcall(vim.fn.searchcount)
    if not ok or not count.total then return '' end

    local function format_count(value)
      if count.maxcount > 0 and value > count.maxcount then
        return count.maxcount .. '+'
      end
      return value
    end

    return string.format('  %s/%s', format_count(count.current), format_count(count.total))
  end,
}
