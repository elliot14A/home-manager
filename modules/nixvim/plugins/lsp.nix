{ pkgs, ... }:
{
  programs.nixvim = {
    extraPackages = with pkgs; [
      biome
      prettier
      stylua
      nixfmt
      rustfmt
      ruff
      ocamlformat
      gotools
      gofumpt
      golangci-lint
      delve
      python3Packages.debugpy
    ];

    diagnostic = {
      settings = {
        virtual_text = {
          spacing = 2;
          prefix = "*";
        };
        underline = true;
        severity_sort = true;
        update_in_insert = false;
        float = {
          border = "rounded";
          source = true;
          header = "";
        };
        signs = {
          text = {
            "__rawKey__vim.diagnostic.severity.ERROR" = "E";
            "__rawKey__vim.diagnostic.severity.WARN" = "W";
            "__rawKey__vim.diagnostic.severity.INFO" = "I";
            "__rawKey__vim.diagnostic.severity.HINT" = "H";
          };
        };
      };
    };

    plugins = {
      lsp = {
        enable = true;
        servers = {
          rust_analyzer = {
            enable = true;
            installCargo = false;
            installRustc = false;
            settings = {
              rust-analyzer = {
                cargo.allFeatures = true;
                checkOnSave = true;
                check.command = "clippy";
                inlayHints = {
                  parameterHints.enable = true;
                  typeHints.enable = true;
                };
              };
            };
          };
          nixd = {
            enable = true;
          };
          gopls = {
            enable = true;
            settings = {
              gopls = {
                gofumpt = true;
                staticcheck = true;
                analyses = {
                  ST1000 = false;
                };
              };
            };
          };
          ts_ls = {
            enable = true;
            settings =
              let
                inlayHints = {
                  includeInlayParameterNameHints = "literal";
                  includeInlayParameterNameHintsWhenArgumentMatchesName = false;
                  includeInlayFunctionParameterTypeHints = true;
                  includeInlayVariableTypeHints = false;
                  includeInlayPropertyDeclarationTypeHints = true;
                  includeInlayFunctionLikeReturnTypeHints = true;
                  includeInlayEnumMemberValueHints = true;
                };
              in
              {
                typescript = { inherit inlayHints; };
                javascript = { inherit inlayHints; };
              };
          };
          html.enable = true;
          cssls.enable = true;
          tailwindcss = {
            enable = true;
            filetypes = [
              "html"
              "css"
              "less"
              "postcss"
              "sass"
              "scss"
              "javascriptreact"
              "typescriptreact"
              "svelte"
              "vue"
              "astro"
              "templ"
            ];
          };
          basedpyright = {
            enable = true;
            settings = {
              basedpyright = {
                analysis = {
                  typeCheckingMode = "standard";
                  autoImportCompletions = true;
                  inlayHints = {
                    variableTypes = true;
                    functionReturnTypes = true;
                    callArgumentNames = true;
                  };
                };
              };
            };
          };
          ruff = {
            enable = true;
            onAttach.function = ''
              client.server_capabilities.hoverProvider = false
            '';
          };
          taplo.enable = true;
          # Merlin (inside ocaml-lsp) refuses to read .cmt/.cmi artifacts built by a
          # different compiler version, so a globally pinned server breaks whenever a
          # project's compiler differs. package = null keeps the lspconfig wiring but
          # resolves the binary from PATH -- i.e. from the project's nix devShell.
          ocamllsp = {
            enable = true;
            package = null;
          };
        };
        keymaps = {
          silent = true;
          diagnostic = {
            "<leader>j" = "goto_next";
            "<leader>k" = "goto_prev";
            "<leader>ld" = "open_float";
          };
          lspBuf = {
            gd = "definition";
            gD = "declaration";
            K = "hover";
            gi = "implementation";
            "<C-k>" = "signature_help";
            "<leader>lr" = "rename";
            "<leader>la" = "code_action";
            gr = "references";
          };
        };
      };

      conform-nvim = {
        enable = true;
        settings = {
          default_format_opts = {
            lsp_format = "fallback";
          };
          format_on_save = {
            lsp_format = "fallback";
            timeout_ms = 500;
          };
          formatters_by_ft =
            let
              js = {
                __unkeyed-1 = "biome";
                __unkeyed-2 = "prettier";
                stop_after_first = true;
              };
            in
            {
              lua = [ "stylua" ];
              nix = [ "nixfmt" ];
              javascript = js;
              typescript = js;
              javascriptreact = js;
              typescriptreact = js;
              json = js;
              html = [ "prettier" ];
              css = [ "prettier" ];
              python = [
                "ruff_organize_imports"
                "ruff_format"
              ];
              rust = [ "rustfmt" ];
              go = [
                "goimports"
                "gofumpt"
              ];
              ocaml = [ "ocamlformat" ];
            };
          # ocamlformat errors out unless the project has an .ocamlformat file,
          # so skip it (and fall back to ocamllsp) when there isn't one.
          formatters.ocamlformat.condition.__raw = ''
            function(_, ctx)
              return vim.fs.find(".ocamlformat", { upward = true, path = ctx.dirname })[1] ~= nil
            end
          '';
        };
      };

      lint = {
        enable = true;
        lintersByFt = {
          go = [ "golangcilint" ];
        };
      };

      venv-selector = {
        enable = true;
        settings.options = {
          notify_user_on_venv_activation = true;
        };
      };

      dap.enable = true;
      dap-ui.enable = true;
      dap-python = {
        enable = true;
      };

      neotest = {
        enable = true;
        adapters.python = {
          enable = true;
          settings.runner = "pytest";
        };
      };

      trouble = {
        enable = true;
        settings.focus = true;
      };

      which-key = {
        enable = true;
        settings.spec = [
          {
            __unkeyed-1 = "<leader>l";
            group = "LSP";
          }
          {
            __unkeyed-1 = "<leader>f";
            group = "Find";
          }
          {
            __unkeyed-1 = "<leader>t";
            group = "Terminal";
          }
          {
            __unkeyed-1 = "<leader>x";
            group = "Diagnostics";
          }
        ];
      };

      fidget.enable = true;
    };

    keymaps = [
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>lf";
        action.__raw = ''function() require("conform").format({ async = true, lsp_format = "fallback" }) end'';
        options.desc = "Format buffer";
      }
      {
        mode = "n";
        key = "<leader>lh";
        action.__raw = "function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 }) end";
        options.desc = "Toggle inlay hints";
      }
      {
        mode = "n";
        key = "<leader>ls";
        action = "<cmd>Telescope lsp_document_symbols<cr>";
        options.desc = "Document symbols";
      }
      {
        mode = "n";
        key = "<leader>lS";
        action = "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>";
        options.desc = "Workspace symbols";
      }
      {
        mode = "n";
        key = "<leader>xx";
        action = "<cmd>Trouble diagnostics toggle<cr>";
        options.desc = "Workspace diagnostics";
      }
      {
        mode = "n";
        key = "<leader>xb";
        action = "<cmd>Trouble diagnostics toggle filter.buf=0<cr>";
        options.desc = "Buffer diagnostics";
      }
      {
        mode = "n";
        key = "<leader>xq";
        action = "<cmd>Trouble qflist toggle<cr>";
        options.desc = "Quickfix list";
      }
    ];
  };
}
