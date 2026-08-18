{
  programs.fish = {
    enable = true;
    shellAliases = {
        "spf" = "superfile";
        "home-rebuild" = "home-manager switch --flake ~/nix";
        "rebuild" = "sudo nixos-rebuild switch --flake ~/nix";
        "flake-update" = "cd ~/nix && sudo nix flake update";
    };
    functions = {
      fish_greeting = {
        body = "";
      };
    };
  };
}
