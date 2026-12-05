{
  imports = [ ./blink-cmp.nix ./treesitter.nix ./snacks.nix ];
  programs.nixvim.plugins = {
    which-key.enable = true;
    nvim-autopairs.enable = true;
    ts-comments.enable = true;
    bufferline.enable = true;
    lspconfig.enable = true;
    lualine.enable = true;
    treesitter-context.enable = true;
  };
}

