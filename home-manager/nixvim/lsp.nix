{
  programs.nixvim.lsp = {
    servers = {
      nixd.enable = true;
      lua_ls.enable = true;
      roslyn_ls.enable = true;
      pyright.enable = true;
    };
  };
}
