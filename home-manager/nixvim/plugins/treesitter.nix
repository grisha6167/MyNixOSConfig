{ config, ...}:
{
  programs.nixvim.plugins.treesitter = {
      enable = true;
      highlight.enable = true;
      indent.enable = true;
      grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars;[
        bash
        c_sharp
        python
        json
        lua
        make
        markdown
        nix
        toml
        xml
        yaml
      ];
    };
}
