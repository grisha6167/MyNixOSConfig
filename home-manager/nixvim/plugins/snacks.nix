{
  programs.nixvim.plugins.snacks = {
    enable = true;
    settings = {
      bigfile.enabled = true;
      notifier.enabled = true;
      explorer.enabled = true;
      picker.enabled = true;
      input.enabled = true;
      terminal.enabled = true;
      terminal.win.height = 0.2;
    };
  };
}
