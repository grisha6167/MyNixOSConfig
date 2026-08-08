{ pkgs, ... }: 
{
  programs.lazyvim = {
    enable = true;
    installCoreDependencies = true;

    extraPackages = with pkgs; [
      nixd
      alejandra
    ];
  };
}
