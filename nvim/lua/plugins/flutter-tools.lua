return {
  'akinsho/flutter-tools.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'stevearc/dressing.nvim',
  },
  config = function()
    require('flutter-tools').setup {
      lsp = {
        color = {
          enabled = true,
          background = true,
          background_color = nil,
          foreground = true,
          virtual_text = true,
          virtual_text_str = "■",
        },
        on_attach = function(client, bufnr)
        end,
      },
      decorations = {
        statusline = {
          app_version = true,
          device = true,
          project_config = true,
        }
      },

      root_patterns = { ".git", "pubspec.yaml" },

      widget_guides = {
        enabled = false,
      },

      settings = {
        completeFunctionCalls = true,
        analysisExcludedFolders = {"<path-to-flutter-sdk-packages>"},
        renameFilesWithClasses = "prompt",
        enableSnippets = true,
        updateImportsOnRename = true,
      }
    }
  end
}
