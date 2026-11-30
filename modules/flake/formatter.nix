{inputs, ...}: {
  imports = [
    inputs.treefmt-nix.flakeModule
  ];

  perSystem.treefmt = {
    projectRootFile = ".tack/pins.toml";

    programs = {
      alejandra.enable = true;
      nixf-diagnose = {
        enable = true;
        variableLookup = true;
        ignore = ["sema-unused-def-lambda-witharg-formal"];
      };

      deadnix = {
        enable = true;
        no-lambda-pattern-names = true;
      };
    };

    settings = {
      global.excludes = [".tack/*"];
      formatter = {
        alejandra.priority = 2;
        nixf-diagnose.priority = 1;
        deadnix.priority = 0;
      };
    };
  };
}
