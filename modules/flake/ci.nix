{
  self,
  lib,
  ...
}: {
  perSystem = {
    self',
    system,
    ...
  }: let
    excludePackages = [];
    hosts = lib.filterAttrs (_: h: h.pkgs.stdenv.hostPlatform.system == system) self.nixosConfigurations;
  in {
    checks =
      lib.mapAttrs' (n: h: lib.nameValuePair "nixos-${n}" h.config.system.build.toplevel) hosts
      // lib.mapAttrs' (n: p: lib.nameValuePair "pkg-${n}" p) (removeAttrs self'.packages excludePackages);
  };
}

