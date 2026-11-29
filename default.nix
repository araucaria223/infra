let
  tack = import ./.tack;
  pins =
    if builtins.isFunction tack
    then tack {}
    else tack;

  inputs = removeAttrs pins (builtins.filter
    (n: builtins.match "[_$].*" n != null)
    (builtins.attrNames pins));

  src = builtins.path {
    path = ./.;
    name = "source";
    filter = path: _: let
      b = baseNameOf path;
    in
      b != ".git" && builtins.match "result.*" b == null;
  };

  self =
    outputs
    // {
      _type = "flake";
      outPath = src;
      inherit inputs outputs;
    };

  outputs = inputs.flake-parts.lib.mkFlake {
    inputs = inputs // {inherit self;};
    moduleLocation = "${src}/default.nix";
  } (inputs.import-tree ./modules);
in
  outputs
