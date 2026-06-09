-- ================================================================================================
-- TITLE : snacks.nvim
-- ABOUT : QoL plugins for nvim
-- LINKS :
--   > github: https://github.com/folke/snacks.nvim
-- ================================================================================================
return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    dashboard = {
      enabled = function()
        -- Disable dashboard when opening a directory
        local argc = vim.fn.argc()
        if argc == 1 then
          local arg = vim.fn.argv(0)
          local stat = vim.loop.fs_stat(arg)
          if stat and stat.type == 'directory' then
            return false
          end
        end
        return true
      end,
      preset = {
        header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
      },
      sections = {
        { section = 'header' },
        { section = 'keys', gap = 1, padding = 1 },
        { section = 'startup', icon = '🚀 ' },
      },
    },
    explorer = {
      enabled = true,
      -- Use saved directory if available, otherwise current working directory
      cwd = vim.g.snacks_explorer_cwd or vim.fn.getcwd(),
    },
    indent = { enabled = false },
    image = { enabled = true },
    input = { enabled = true },
    notifier = {
      enabled = true,
      timeout = 3000,
    },
    picker = {
      enabled = true,
      sources = {
        files = {
          confirm = 'tab',
        },
        explorer = {
          auto_close = false, -- Don't close explorer when opening files
          jump = { close = false }, -- Keep explorer open on file jump
          hidden = true, -- Show dotfiles by default
          -- Track directory changes to persist between sessions
          on_change = function(picker)
            vim.g.snacks_explorer_cwd = picker:cwd()
          end,
          -- Fix: Override delete keybinding in the list window (not input)
          -- Use default sidebar layout (no custom layout config needed)
          -- Override the list window keymaps
          win = {
            list = {
              keys = {
                ["d"] = { "explorer_delete", mode = { "n" } },
                ["A"] = { "explorer_add", mode = { "n" } },
                ["r"] = { "explorer_rename", mode = { "n" } },
              },
            },
          },
          -- Custom actions
          actions = {
            explorer_delete = function(picker)
              local item = picker:current()
              if not item then
                Snacks.notify.warn("No item selected", { title = "Explorer" })
                return
              end

              -- Get the file path from the item
              local path = item.file
              if not path or path == "" then
                Snacks.notify.warn("Cannot delete: no file path", { title = "Explorer" })
                return
              end

              -- Show confirmation dialog
              local name = vim.fn.fnamemodify(path, ":t")
              local choice = vim.fn.confirm("Delete " .. name .. "?", "&Yes\n&No", 2)

              if choice == 1 then
                -- Delete the file/directory
                local stat = vim.loop.fs_stat(path)
                local ok, err

                if stat and stat.type == "directory" then
                  ok, err = pcall(vim.fn.delete, path, "rf")
                else
                  ok, err = pcall(vim.fn.delete, path)
                end

                if ok then
                  Snacks.notify.info("Deleted: " .. name, { title = "Explorer" })
                  -- Refresh without jumping (this avoids the error)
                  picker:find({
                    on_done = function()
                      -- Don't jump to the deleted item
                    end,
                  })
                else
                  Snacks.notify.error("Failed to delete: " .. tostring(err), { title = "Explorer" })
                end
              end
            end,
            explorer_menu = function(picker)
              local item = picker:current()
              local items = {
                { label = "📁 Add new file/dir", action = "explorer_add" },
                { label = "✏️  Rename", action = "explorer_rename" },
                { label = "📋 Copy", action = "explorer_copy" },
                { label = "📑 Paste", action = "explorer_paste" },
                { label = "📤 Move", action = "explorer_move" },
                { label = "🗑️  Delete", action = "explorer_del" },
                { label = "📎 Yank path", action = "explorer_yank" },
                { label = "🔓 Open with system", action = "explorer_open" },
                { label = "📂 Close directory", action = "explorer_close" },
                { label = "🔄 Refresh", action = "explorer_update" },
              }

              vim.ui.select(items, {
                prompt = "File Menu",
                format_item = function(item)
                  return item.label
                end,
              }, function(choice)
                if choice then
                  local action_fn = picker.opts.actions and picker.opts.actions[choice.action]
                  if action_fn then
                    action_fn(picker)
                  end
                end
              end)
            end,
          },
        },
      },
    },
    quickfile = { enabled = true },
    scope = { enabled = true },
    scroll = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
    styles = {
      notification = {
        wo = { wrap = true }, -- Wrap notifications
      },
    },
  },

  -- stylua: ignore start
  keys = {
    -- Top Pickers & Explorer
    { "<leader><space>", function() Snacks.picker.man() end, desc = "Man Pages" },
    { "<leader>e", function() Snacks.explorer({ cwd = vim.g.snacks_explorer_cwd }) end, desc = "File Explorer" },
    -- find
    { "<leader>fg", function() Snacks.picker.grep() end, desc = "Grep" },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
    { "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
    { "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
    { "<leader>fr", function() Snacks.rename.rename_file() end, desc = "Rename File" },
    -- buffers
    { "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete Buffer" },
    -- Other
    { "<leader>u", function() Snacks.picker.undo() end, desc = "Undo History" },
    { "<leader>h", function() Snacks.picker.help() end, desc = "Help Pages" },
    {
      "<leader>N",
      desc = "Neovim News",
      function()
        Snacks.win({
          file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
          width = 0.6,
          height = 0.6,
          wo = {
            spell = false,
            wrap = false,
            signcolumn = "yes",
            statuscolumn = " ",
            conceallevel = 3,
          },
        })
      end,
    }
  },
  -- stylua: ignore end
  init = function()
    vim.api.nvim_create_autocmd('User', {
      pattern = 'VeryLazy',
      callback = function()
        -- Setup some globals for debugging (lazy-loaded)
        _G.dd = function(...)
          Snacks.debug.inspect(...)
        end
        _G.bt = function()
          Snacks.debug.backtrace()
        end

        -- Override print to use snacks for `:=` command
        if vim.fn.has 'nvim-0.11' == 1 then
          vim._print = function(_, ...)
            dd(...)
          end
        else
          vim.print = _G.dd
        end

        -- Create some toggle mappings
        Snacks.toggle.profiler():map '<leader>pp'
        Snacks.toggle.profiler_highlights():map '<leader>ph'
        Snacks.toggle.option('spell', { name = 'Spelling' }):map '<leader>Ss'
        Snacks.toggle.option('wrap', { name = 'Wrap' }):map '<leader>Sw'
        Snacks.toggle.option('relativenumber', { name = 'Relative Number' }):map '<leader>SL'
        Snacks.toggle.diagnostics():map '<leader>Sd'
        Snacks.toggle.line_number():map '<leader>Sl'
        Snacks.toggle.option('conceallevel', { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map '<leader>Sc'
        Snacks.toggle.treesitter():map '<leader>ST'
        Snacks.toggle.option('background', { off = 'light', on = 'dark', name = 'Dark Background' }):map '<leader>Sb'
        Snacks.toggle.inlay_hints():map '<leader>Sh'
        Snacks.toggle.indent():map '<leader>Sg'
        Snacks.toggle.dim():map '<leader>SD'
      end,
    })

  end,
}
