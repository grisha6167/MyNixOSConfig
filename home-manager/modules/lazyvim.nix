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
        };
        dotnet = {
          enable = true;
          installDependencies = true;
        };
      };
    };
    extraPackages = with pkgs; [
      alejandra
      nixd
      statix
    ];
  };
}
