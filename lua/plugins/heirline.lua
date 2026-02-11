---@type LazySpec
return {
  "rebelot/heirline.nvim",
  opts = function(_, opts)
    local status = require "astroui.status"

    -- Customize the statusline to show relative file path
    opts.statusline = {
      hl = { fg = "fg", bg = "bg" },
      status.component.mode({ mode_text = { padding = { left = 1, right = 1 }}}),
      status.component.git_branch(),
      status.component.git_diff(),
      status.component.diagnostics(),
      status.component.file_info {
        filename = { modify = ":." },
        filetype = false,
      },
      status.component.fill(),
      status.component.cmd_info(),
      status.component.fill(),
      -- Use file_info with relative path modifier
      status.component.lsp(),
      status.component.virtual_env(),
      status.component.treesitter(),
      status.component.nav(),
      status.component.mode { surround = { separator = "right" } },
    }

    return opts
  end,
}
