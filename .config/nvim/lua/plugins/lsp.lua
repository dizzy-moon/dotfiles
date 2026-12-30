return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "ibhagwan/fzf-lua",
      "saghen/blink.cmp",
    },
    config = function()
      local caps = require("blink-cmp").get_lsp_capabilities(nil, true)

      vim.lsp.config("lua_ls", {
        cmd = { "lua-language-server" },
        filetypes = { "lua" },
        root_markers = {
          ".luarc.json",
          ".luarc.jsonc",
          ".luacheckrc",
          ".stylua.toml",
          ".git",
        },
        capabilities = caps,
        settings = {
          Lua = {
            runtime = {
              version = "LuaJIT",
              path = { "lua/?.lua", "lua/?/init.lua" },
            },
            workspace = {
              checkThirdParty = false,
              library = {
                vim.env.VIMRUNTIME,
                "${3rd}/luv/library",
              },
            },
            telemetry = { enable = false },
            codeLens = { enable = true },
            hint = { enable = true, semicolon = "Disable" },
            hover = { enable = true },
          },
        },
      })

      vim.lsp.config("luau_lsp", {
        cmd = {
          "luau-lsp",
          "lsp",
          "--definitions:@noctalia=/home/moon/.config/noctalia/resources/noctalia.d.luau",
        },
        filetypes = { "luau" },
        root_markers = { ".luaurc", ".git" },
        settings = {
          ["luau-lsp"] = {
            platform = {
              type = "standard",
            },
          },
        },
      })

      vim.lsp.config["rust_analyzer"] = {
        cmd = { "rust-analyzer" },
        filetypes = { "rust" },
        root_markers = { "Cargo.toml", "rust-project.json", ".git" },
        capabilities = caps,
        settings = {
          ["rust-analyzer"] = {
            cargo = { allFeatures = true },
            formatting = {
              command = { "rustfmt" },
            },
          },
        },
      }

      vim.lsp.config["clangd"] = {
        cmd = {
          "clangd",
          -- '--background-index',
          -- '--clang-tidy',
          -- '--header-insertion=never',
          -- '--completion-style=detailed',
          -- '--query-driver=/nix/store/*-gcc-*/bin/gcc*,/nix/store/*-clang-*/bin/clang*,/run/current-system/sw/bin/cc*',
        },
        filetypes = { "c", "cpp" },
        root_markers = { "compile_commands.json", ".clangd", "Makefile", ".git" },
        capabilities = caps,
        -- init_options = {
        --     fallbackFlags = { '-std=c23' }, -- Default to C23
        -- },
      }

      vim.lsp.config["gopls"] = {
        cmd = { "gopls" },
        filetypes = { "go", "gomod", "gowork", "gotmpl" },
        root_markers = { "go.mod", "go.work", ".git" },
        capabilities = caps,
        settings = {
          gopls = {
            analyses = {
              unusedparams = false,
              ST1003 = false,
              ST1000 = false,
            },
            staticcheck = true,
          },
        },
      }

      vim.lsp.config["kotlin_lsp"] = {
        cmd = { "intellij-server", "--stdio" },
        filetypes = { "kotlin" },
        root_markers = {
          "settings.gradle", -- Gradle (multi-project)
          "settings.gradle.kts", -- Gradle (multi-project)
          "pom.xml", -- Maven
          "build.gradle", -- Gradle
          "workspace.json", -- Used to integrate your own build system
          "gradlew",
        },
        capabilities = caps,
      }

      vim.api.nvim_create_autocmd("LspProgress", {
        group = vim.api.nvim_create_augroup("dzm-lsp-progress", { clear = true }),
        ---@param ev {data: {client_id: integer, params: lsp.ProgressParams}}
        callback = function(ev)
          local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
          vim.notify(vim.lsp.status(), vim.log.levels.INFO, {
            id = "lsp_progress",
            title = "LSP Progress",
            opts = function(notif)
              notif.icon = ev.data.params.value.kind == "end" and " "
                or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
            end,
          })
        end,
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("dzm-lsp-attach", { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc, mode)
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end
          local toggleInlayHints = function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
          end

          map("grn", vim.lsp.buf.rename, "Rename", "n")
          map("grh", toggleInlayHints, "Toggle Inlay [H]ints", "n")
          local fzf = require("fzf-lua")
          map("grD", fzf.lsp_declarations, "Declarations", "n")
          map("gra", fzf.lsp_code_actions, "Code Actions", "n")
          map("grr", fzf.lsp_references, "References", "n")
          map("gri", fzf.lsp_implementations, "Implementations", "n")
          map("grd", fzf.lsp_definitions, "Definitions", "n")
          map("grs", fzf.lsp_document_symbols, "Document Symbols", "n")
          map("grS", fzf.lsp_live_workspace_symbols, "Workspace Symbols", "n")
          map("grt", fzf.lsp_typedefs, "Type Definitions", "n")
          map("grf", fzf.lsp_finder, "Lsp Finder", "n")
          map("grg", fzf.lsp_document_diagnostics, "Diagnostics", "n")

          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
            local highlight_group_name = "dzm-lsp-highlight"
            local highlight_augroup = vim.api.nvim_create_augroup(highlight_group_name, { clear = false })
            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })
            vim.api.nvim_create_autocmd("LspDetach", {
              group = vim.api.nvim_create_augroup("dzm-lsp-detach", { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds({ group = highlight_group_name, buffer = event2.buf })
              end,
            })
          end
        end,
      })

      vim.diagnostic.config({
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
        underline = { severity = vim.diagnostic.severity.ERROR },
        signs = vim.g.have_nerd_font and {
          text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN] = "󰀪 ",
            [vim.diagnostic.severity.INFO] = "󰋽 ",
            [vim.diagnostic.severity.HINT] = "󰌶 ",
          },
        } or {},
        virtual_text = {
          source = "if_many",
          spacing = 2,
          format = function(diagnostic)
            local diagnostic_message = {
              [vim.diagnostic.severity.ERROR] = diagnostic.message,
              [vim.diagnostic.severity.WARN] = diagnostic.message,
              [vim.diagnostic.severity.INFO] = diagnostic.message,
              [vim.diagnostic.severity.HINT] = diagnostic.message,
            }
            return diagnostic_message[diagnostic.severity]
          end,
        },
      })

      vim.filetype.add({
        extension = {
          h = "c",
        },
      })
    end,
  },
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = {
      ui = {
        icons = { package_installed = "✓", package_pending = "➜", package_uninstalled = "✗" },
      },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "asm_lsp",
        "basedpyright",
        "clangd",
        "gopls",
        "lua_ls",
        "luau_lsp",
        "marksman",
        "ruff",
        "rust_analyzer",
        "stylua",
        "tombi",
        "yamlls",
        "awk_ls",
        "kotlin_lsp",
      },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "selene",
        "mbake",
        "impl",
        "jsonlint",
        "gotests",
        "goimports",
        "delve",
        "local-lua-debugger-vscode",
        "ktlint",
      },
    },
  },
}
