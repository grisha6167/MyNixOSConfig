{ nixpkgs, pkgs, ... }:
{
  imports = [
    ./plugins
    ./lsp.nix
    ./keymap.nix
  ];
  programs.nixvim = {
    enable = true;
    extraPlugins = with pkgs.vimPlugins; [
      friendly-snippets
    ];
    

    colorschemes.catppuccin.enable = true;
    opts = {
      relativenumber = true;
      number = true;
      clipboard = "unnamedplus";

      tabstop = 2;
      shiftwidth = 2;
      softtabstop = 2;
      expandtab = true;
    };
    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };
  };
}
