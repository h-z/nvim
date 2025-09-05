return {
  { -- Collection of various small independent plugins/modules
    "echasnovski/mini.nvim",
    config = function()
      -- Better Around/Inside textobjects
      --
      -- Examples:
      --  - va)  - [V]isually select [A]round [)]paren
      --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
      --  - ci'  - [C]hange [I]nside [']quote
      require("mini.ai").setup({ n_lines = 500 })

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      --
      -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
      -- - sd'   - [S]urround [D]elete [']quotes
      -- - sr)'  - [S]urround [R]eplace [)] [']
      require("mini.surround").setup()

      -- Simple and easy statusline.
      --  You could remove this setup call if you don't like it,
      --  and try some other statusline plugin
      local statusline = require("mini.statusline")
      -- set use_icons to true if you have a Nerd Font

      local combine_groups = function(groups)
        local parts = vim.tbl_map(function(s)
          if type(s) == "string" then
            return s
          end
          if type(s) ~= "table" then
            return ""
          end

          local string_arr = vim.tbl_filter(function(x)
            return type(x) == "string" and x ~= ""
          end, s.strings or {})
          local str = table.concat(string_arr, " ")

          -- Use previous highlight group
          if s.hl == nil then
            return " " .. str .. " "
          end

          -- Allow using this highlight group later
          if str:len() == 0 then
            return "%#" .. s.hl .. "#"
          end

          return string.format("%%#%s#%s", s.hl, str)
        end, groups)

        return table.concat(parts, "")
      end

      -- This function takes a hl class and updates the class with the BG
      -- of another class. The result is stored in a new group
      --@param hl_fg string : The highlight name of the highlight class
      --@param hl_bg string : The highlight name of a highlight class
      local make_color = function(hl_fg, hl_bg)
        ---@class vim.api.keyset.highlight
        local fghl = vim.api.nvim_get_hl(0, { name = hl_fg })
        local bghl = vim.api.nvim_get_hl(0, { name = hl_bg })
        fghl.fg = fghl.bg
        fghl.bg = bghl.bg
        fghl.force = true
        vim.api.nvim_set_hl(0, hl_fg .. "2", fghl)
      end

      local function compact_path(path)
        if path == "" then
          return "[No Name]"
        end
        path = vim.fn.fnamemodify(path, ":~:.") -- relative to cwd, shorten $HOME

        local parts = vim.split(path, "/")
        for i = 1, #parts - 1 do
          if #parts[i] > 1 then
            parts[i] = parts[i]:sub(1, 1)
          end
        end
        return table.concat(parts, "/")
      end

      statusline.setup({

        content = {
          -- Content for active window
          active = function()
            local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 50 })
            local git = MiniStatusline.section_git({ trunc_width = 40 })
            local diff = MiniStatusline.section_diff({ trunc_width = 75 })
            local diagnostics = MiniStatusline.section_diagnostics({ trunc_width = 75 })
            local lsp = MiniStatusline.section_lsp({ trunc_width = 75 })
            -- local filename = MiniStatusline.section_filename({ trunc_width = 140 })
            local filename = compact_path(vim.api.nvim_buf_get_name(0))
            local fileinfo = MiniStatusline.section_fileinfo({ trunc_width = 120 })
            local location = MiniStatusline.section_location({ trunc_width = 75 })
            local search = MiniStatusline.section_searchcount({ trunc_width = 75 })

            -- Usage of `MiniStatusline.combine_groups()` ensures highlighting and
            -- correct padding with spaces between groups (accounts for 'missing'
            -- sections, etc.)
            --

            -- global flag
            vim.g.show_treesitter_statusline = true

            -- toggle function
            function _G.ToggleTreesitterStatusline()
              vim.g.show_treesitter_statusline = not vim.g.show_treesitter_statusline
              vim.notify(
                "Treesitter statusline: " .. (vim.g.show_treesitter_statusline and "ON" or "OFF")
              )
              vim.cmd("redrawstatus")
            end
            vim.keymap.set(
              "n",
              "<leader>ts",
              ToggleTreesitterStatusline,
              { desc = "Toggle TS in statusline" }
            )

            local ts = ""
            if vim.g.show_treesitter_statusline and vim.fn.winwidth(0) > 80 then
              local ok, tsline = pcall(require("nvim-treesitter").statusline, {
                indicator_size = 90,
                type_patterns = { "class", "function", "method" },
                separator = " → ",
                transform_fn = function(line, node, _)
                  -- Example: "function profile(id: int)" → "profile"
                  local name = line:gsub("%b()", "") -- strip ( ... )
                  name = name:gsub("^%s*[%w_]+%s+", "") -- strip keywords like "def " / "function "
                  name = vim.trim(name)
                  return name
                end,
              })
              if ok then
                ts = tsline
              end
            end
            make_color(mode_hl, "MiniStatuslineFilename")
            make_color("MiniStatuslineDevinfo", "MiniStatuslineFilename")
            make_color("MiniStatuslineFileInfo", "MiniStatuslineFilename")

            local tab = {
              { hl = mode_hl, strings = { mode } },
              { hl = mode_hl .. "2", strings = { "█" } },
              "%<", -- Mark general truncate point
            }
            if table.concat({ git, diff, diagnostics, lsp }):len() > 0 then
              table.insert(tab, { hl = "MiniStatuslineDevinfo2", strings = { "█" } })
              table.insert(
                tab,
                { hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics, lsp } }
              )
              table.insert(tab, { hl = "MiniStatuslineDevinfo2", strings = { "█" } })
              table.insert(tab, "%<") -- Mark general truncate point
            end
            table.insert(tab, { hl = "MiniStatuslineFilename", strings = { " ", filename, " " } })
            table.insert(tab, { hl = "MiniStatuslineFilename", strings = { ts } })
            table.insert(tab, "%=")
            if fileinfo:len() > 0 then
              table.insert(tab, { hl = "MiniStatuslineFileinfo2", strings = { "█" } })
              table.insert(tab, { hl = "MiniStatuslineFileinfo", strings = { fileinfo } })
              table.insert(tab, { hl = "MiniStatuslineFileinfo2", strings = { "█" } })
            end

            table.insert(tab, { hl = mode_hl .. "2", strings = { "█" } })
            table.insert(tab, { hl = mode_hl, strings = { search, location } })
            return combine_groups(tab)
            -- return combine_groups {
            --   { hl = mode_hl, strings = { mode } },
            --   { hl = mode_hl .. '2', strings = { '█' } },
            --   '%<', -- Mark general truncate point
            --   { hl = 'MiniStatuslineDevinfo2', strings = { '█' } },
            --   { hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics, lsp } },
            --   { hl = 'MiniStatuslineDevinfo2', strings = { '█' } },
            --   '%<', -- Mark general truncate point
            --   { hl = 'MiniStatuslineFilename', strings = { ' ', filename, ' ' } },
            --   '%=', -- End left alignment
            --   { hl = 'MiniStatuslineFileinfo2', strings = { '█' } },
            --   { hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
            --   { hl = 'MiniStatuslineFileinfo2', strings = { '█' } },
            --   { hl = mode_hl .. '2', strings = { '█' } },
            --   { hl = mode_hl, strings = { search, location } },
            -- }
          end,
          -- Content for inactive window(s)
          inactive = nil,
        },
        use_icons = vim.g.have_nerd_font,
        set_vim_settings = true,
      })

      -- You can configure sections in the statusline by overriding their
      -- default behavior. For example, here we set the section for
      -- cursor location to LINE:COLUMN
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return "%2l:%-2v"
      end

      -- ... and there is more!
      --  Check out: https://github.com/echasnovski/mini.nvim
    end,
  },
}
