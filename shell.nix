let
  pins = import ./.tack;
  pkgs = import pins.nixpkgs {};
in
  pkgs.mkShellNoCC {
    packages = [pkgs.tack pkgs.git pkgs.nvd pkgs.nh];
  }
