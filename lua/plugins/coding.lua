return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  {
    "nvim-mini/mini.surround",
    event = "InsertEnter",
    opts = {},
  },

  {
    "saghen/blink.cmp",
    version = vim.version.range("1"),
    event = "InsertEnter",
    ---@module "blink.cmp"
    ---@type blink.cmp.Config
    opts = {
      keymap = {
        preset = "default",
        ["<C-j>"] = { "select_next" },
        ["<C-k>"] = { "select_prev" },
        ["<C-u>"] = { "select_and_accept" },
      },
      sources = {
        default = { "lsp", "buffer", "snippets", "path" },
        per_filetype = { lua = { inherit_defaults = true, "lazydev" } },
        providers = {
          lazydev = {
            name = "LazyDev",
            module = "lazydev.integrations.blink",
            score_offset = 100,
          },
        },
      },
      signature = { enabled = true },
    },
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = "BufReadPost",
    opts = {
      indent = {
        char = "│",
        tab_char = "│",
      },
      scope = { show_start = false, show_end = false },
      exclude = {
        filetypes = {
          "help",
          "alpha",
          "dashboard",
          "neo-tree",
          "Trouble",
          "trouble",
          "lazy",
          "mason",
          "notify",
        },
      },
    },
  },

  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "snacks.nvim", words = { "Snacks" } },
      },
    },
  },

  -- {
  --   "milanglacier/minuet-ai.nvim",
  --   main = "minuet",
  --   opts = {
  --     virtualtext = {
  --       auto_trigger_ft = { "*" },
  --       keymap = {
  --         -- accept whole completion
  --         accept = "<C-y>",
  --         -- accept one line
  --         accept_line = "<C-l>",
  --         -- accept n lines (prompts for number)
  --         -- e.g. "A-z 2 CR" will accept 2 lines
  --         accept_n_lines = "<C-z>",
  --         -- Cycle to prev completion item, or manually invoke completion
  --         prev = "<C-[>",
  --         -- Cycle to next completion item, or manually invoke completion
  --         next = "<C-]>",
  --         dismiss = "<C-e>",
  --       },
  --     },
  --     provider = "openai_fim_compatible",
  --     n_completions = 1,
  --     -- context_window = 4096, -- M2 Pro handles larger file context smoothly
  --     context_window = 4096, -- M2 Pro handles larger file context smoothly
  --     -- throttle = 250, -- Wait 250ms after typing before requesting
  --     -- debounce = 150,
  --     provider_options = {
  --       openai_fim_compatible = {
  --         api_key = "TERM",
  --         name = "Ollama",
  --         end_point = "http://localhost:11434/v1/completions",
  --         model = "qwen2.5-coder:7b",
  --         optional = {
  --           max_tokens = 56,
  --           top_p = 0.9,
  --           num_ctx = 2048, -- Keeps Ollama's KV cache small and fast
  --         },
  --       },
  --     },
  --   },
  -- },
}
