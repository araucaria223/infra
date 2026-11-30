{
  flake.wrappers.nh = {wlib, ...}: {
    imports = [wlib.wrapperModules.nh];

    env = {
      NH_FILE = "/home/araucaria/Projects/infra/default.nix";
      NH_ATTRP = "nixosConfigurations.lookfar";
    };
  };
}
