return {
  "neovim/nvim-lspconfig", -- still useful, but we won't use require("lspconfig").setup()
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-cmdline",
    "hrsh7th/nvim-cmp",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "j-hui/fidget.nvim",
  },
  config = function()
    require("mason").setup()
    require("fidget").setup({})

    -- nvim-cmp
    local cmp = require("cmp")
    local cmp_select = { behavior = cmp.SelectBehavior.Select }

    cmp.setup({
      snippet = {
        expand = function(args)
          require("luasnip").lsp_expand(args.body)
        end,
      },
 -- ... inside cmp.setup({ ...

      mapping = cmp.mapping.preset.insert({
        ["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
        ["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<C-Space>"] = cmp.mapping.complete(),

        -- NEW: Tab navigation
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item(cmp_select)
          elseif require("luasnip").expand_or_jumpable() then
            require("luasnip").expand_or_jump()
          else
            fallback()
          end
        end, { "i", "s" }),

        -- NEW: Shift-Tab navigation
        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item(cmp_select)
          elseif require("luasnip").jumpable(-1) then
            require("luasnip").jump(-1)
          else
            fallback()
          end
        end, { "i", "s" }),
      }),

    -- ... remaining config
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
      }, {
        { name = "buffer" },
      }),
    })

    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- Mason installs
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "html",
        "cssls",
        "vue_ls", -- "volar" was renamed to "vue_ls"
      },
      automatic_enable = false, -- we enable manually below
    })

    -- Resolve Mason path for the Vue TS plugin
    local mason_root = vim.fn.expand("$MASON")
    if mason_root == nil or mason_root == "" then
      mason_root = vim.fn.stdpath("data") .. "/mason"
    end

    local vue_ts_plugin_path =
      mason_root .. "/packages/vue-language-server/node_modules/@vue/language-server"

    -- TypeScript LSP (required for Vue script setup)
    vim.lsp.config("ts_ls", {
      capabilities = capabilities,
      cmd = { "typescript-language-server", "--stdio" },
      filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "vue", -- IMPORTANT: makes ts_ls attach in .vue buffers
      },
      init_options = {
        hostInfo = "neovim",
        plugins = {
          {
            name = "@vue/typescript-plugin",
            location = vue_ts_plugin_path,
            languages = { "vue" },
          },
        },
      },
      root_markers = { "package.json", "tsconfig.json", "jsconfig.json", ".git" },
    })

    -- Vue LSP
    vim.lsp.config("vue_ls", {
      capabilities = capabilities,
      cmd = { "vue-language-server", "--stdio" },
      filetypes = { "vue" },
      root_markers = { "package.json", ".git" },
    })

    -- HTML / CSS
    vim.lsp.config("html", {
      capabilities = capabilities,
      cmd = { "vscode-html-language-server", "--stdio" },
      filetypes = { "html" },
      root_markers = { "package.json", ".git" },
    })

    vim.lsp.config("cssls", {
      capabilities = capabilities,
      cmd = { "vscode-css-language-server", "--stdio" },
      filetypes = { "css", "scss", "less" },
      root_markers = { "package.json", ".git" },
      init_options = { provideFormatter = true },
    })

    -- Lua
    vim.lsp.config("lua_ls", {
      capabilities = capabilities,
      cmd = { "lua-language-server" },
      filetypes = { "lua" },
      settings = {
        Lua = {
          diagnostics = { globals = { "vim" } },
        },
      },
    })

    -- Enable servers
    for _, server in ipairs({ "lua_ls", "ts_ls", "vue_ls", "html", "cssls" }) do
      vim.lsp.enable(server)
    end
  end,
}
