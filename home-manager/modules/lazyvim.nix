{ pkgs, ... }: 
{
  programs.lazyvim = {
    enable = true;
    installCoreDependencies = true;
    extras = {
      lang.nix = {
        enable = true;
        installDependencies = true;
      };
      lang.python = {
        enable = true;
        installDependencies = true;
      };
    };
    config  = {
      keymaps = ''
        vim.keymap.set("n", "<A-v>", "<C-v>", { desc = "Visual Block Mode" })
      '';
    };
    extraPackages = with pkgs; [
      alejandra
      nixd
      statix
    ];
  };
}
