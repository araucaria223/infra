let
  config = import ./default.nix;
  checks = config.checks.x86_64-linux;
  kernel = config.nixosConfigurations.lookfar.config.boot.kernelPackages.kernel;
in {
  # `nix build -f ./ci-actions.nix all` builds every check.
  # nix-build/nix build -f have always accepted a list of derivations
  # as an attribute value; this is the standard "release file" pattern.
  all = builtins.attrValues checks;

  # Derivations to seed into nixbuild.net before the build step.
  # Exposed as derivations so `nix build --print-out-paths` can pull
  # the exact store paths (and substitute from lantian + cache.nixos.org
  # on the way) instead of hard-coding `k.outPath` extraction in bash.
  seedDrvs = map (o: kernel.${o}) kernel.outputs;
}
