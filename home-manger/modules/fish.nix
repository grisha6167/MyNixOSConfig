{
  programs.fish = {
    enable = true;
    shellAliases = {
        "spf" = "superfile";
        "home-rebuild" = "home-manager switch --flake ~/nix";
        "rebuild" = "sudo nixos-rebuild switch --flake ~/nix";
        "flake-update" = "cd ~/nix && sudo nix flake update";
        "home-collect-garbage" = "home-manager remove-generations $(home-manager generations | grep -o 'id [0-9]*' | awk '{print $2}')";
    };
    functions = {
      fish_greeting = {
        body = "";
      };
    };
  };
}
