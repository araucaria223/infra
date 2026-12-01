{
  withSystem,
  inputs,
  self,
  ...
}: {
  perSystem = {
    system,
    lib,
    config,
    ...
  }: {
    imports = [self.modules.generic.library];
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) config.library.allowedUnfreePackages;

      overlays = [
        (final: prev: {
          obsidian = prev.obsidian.override {
            electron = final.electron_44-bin.overrideAttrs (
              _finalAttrs: let
                version = "44.11.4";
                tags = {
                  x86_64-linux = "linux-x64";
                  armv7l-linux = "linux-armv7l";
                  aarch64-linux = "linux-arm64";
                  aarch64-darwin = "darwin-arm64";
                };
                tag = tags.${final.stdenv.hostPlatform.system};
              in {
                src = final.fetchurl {
                  url = "https://github.com/electron/electron/releases/download/v${version}/electron-v${version}-${tag}.zip";
                  hash = "sha256-C0zwxA2YXXIFo3NBA7pwi1emxjIef54VzjzjJsjIZOY=";
                };
              }
            );
          };
        })
      ];
    };
  };

  flake.modules.nixos.unfree = {config, ...}: {
    nixpkgs.pkgs = withSystem config.nixpkgs.hostPlatform.system (
      {pkgs, ...}: pkgs
    );
  };
}
