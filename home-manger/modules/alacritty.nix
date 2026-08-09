{
  programs.alacritty = {
    enable = true;
    settings = {
      env = {
        "EDITOR" = "nvim";
        "SHELL" = "fish";
      };
    };
  };
}
