{ pkgs, ... }: 
{
  programs.lazyvim = {
    enable = false;
    installCoreDependencies = true;
    extras = {
      lang = {
        nix = {
          enable = true;
          installDependencies = true;
        };

        python = {
          enable = true;
          installDependencies = true;
          config = '' 
            return {
              {
                "neovim/nvim-lspconfig",
                opts = {
                  servers = {
                    pyright = {},
                  },
                },
              },
            }
          '';
        };
        dotnet = {
          enable = true;
          installDependencies = true;
          config = ''
            vim.g.autoformat = false

            return {
              "seblyng/roslyn.nvim",

              opts = {},

              config = function()
                vim.lsp.config("roslyn", {
                  cmd = {
                    "Microsoft.CodeAnalysis.LanguageServer",
                    "--stdio",
                  },
                })
              end,
            }
          '';
        };
      };
    };
    extraPackages = with pkgs; [
      alejandra
      nixd
      statix
      pyright
      roslyn
      roslyn-ls
    ];
  };
}
