return { -- Highlight, edit, and navigate code
  -- NOTE: nvim-treesitter `main` branch is a full rewrite (no `nvim-treesitter.configs`).
  -- Highlighting is done by Neovim itself (`vim.treesitter.start`), this plugin only
  -- installs parsers/queries and provides an (experimental) indentexpr.
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false, -- plugin does not support lazy-loading
  build = ':TSUpdate',
  config = function()
    local ts = require 'nvim-treesitter'

    local ensure_installed = { 'bash', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }
    -- Languages that keep vim regex highlighting alongside treesitter and skip treesitter indent
    local regex_langs = { ruby = true }

    ts.install(ensure_installed)

    local function enable(buf, lang)
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      if not pcall(vim.treesitter.start, buf, lang) then
        return
      end
      if regex_langs[lang] then
        vim.bo[buf].syntax = 'ON'
      else
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('custom-treesitter', { clear = true }),
      callback = function(args)
        local buf = args.buf
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then
          return
        end

        if vim.list_contains(ts.get_installed(), lang) then
          enable(buf, lang)
        elseif vim.list_contains(ts.get_available(), lang) then
          -- Autoinstall languages that are not installed
          ts.install(lang):await(function(err)
            if not err then
              vim.schedule(function() enable(buf, lang) end)
            end
          end)
        end
      end,
    })
  end,
  -- There are additional nvim-treesitter modules that you can use to interact
  -- with nvim-treesitter. You should go explore a few and see what interests you:
  --
  --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
  --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects (use its `main` branch)
}
