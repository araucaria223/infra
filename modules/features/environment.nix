{
  self,
  inputs,
  ...
}: {
  flake.modules.nixos.environment = {pkgs, ...}: {
    imports = [
      self.modules.nixos.ssh
      self.modules.nixos.run0
      inputs.nix-index-database.nixosModules.nix-index
    ];

    programs.nix-index-database.comma.enable = true;
    programs.tack.enable = true;
    programs.nix-ld.enable = true;

    nixpkgs.flake = {
      setNixPath = false;
      setFlakeRegistry = false;
    };

    nix = {
      channel.enable = false;
      nixPath = ["nixpkgs=${inputs.nixpkgs}"];

      settings = {
        nix-path = ["nixpkgs=${inputs.nixpkgs}"];
        experimental-features = ["nix-command"];
      };
    };

    environment.systemPackages = [
      pkgs.devenv
      pkgs.nix-output-monitor
    ];
  };
}
