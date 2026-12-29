{
  programs.bash = {
    enable = true;
    shellAliases =
      let
        flakeDir = "~/nix";
      in
      {
        rb = "sudo nixos-rebuild switch --flake ${flakeDir}#potato";
        upd = "nix flake update ${flakeDir}#potato";
        upg = "sudo nixos-rebuild switch --upgrade --flake ${flakeDir}#potato";

        hms = "home-manager switch --flake ${flakeDir}#alex";
      };
  };
}