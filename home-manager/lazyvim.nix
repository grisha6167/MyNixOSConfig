{ pkgs, ... }: 
{
  programs.lazyvim = {
    enable = true;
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
            return {
                "seblyng/roslyn.nvim",
                ---@module 'roslyn.config'
                ---@type RoslynNvimConfig
                opts = {
                    -- your configuration comes here; leave empty for default settings
                },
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
    ];
  };
}
