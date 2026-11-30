{
  flake.modules.nixos.nixbuild = {
    programs.ssh.extraConfig = ''
      Host eu.nixbuild.net
      PubkeyAcceptedKeyTypes ssh-ed25519
      ServerAliveInterval 60
      IdentityFile /etc/ssh/ssh_host_ed25519_key
    '';

    programs.ssh.knownHosts = {
      nixbuild = {
        hostNames = ["eu.nixbuild.net"];
        publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPIQCZc54poJ8vqawd8TraNryQeJnvH1eLpIDgbiqymM";
      };
    };

    nix = {
      distributedBuilds = true;
      settings = {
        builders-use-substitutes = true;
        substituters = ["ssh-ng://eu.nixbuild.net"];
        trusted-public-keys = ["nixbuild.net/2ZV5QF-1:ciSkju3VX7vzU8T6av0gRa77hhReTk+KPoUBrASVWmI="];
      };
      buildMachines = [
        {
          hostName = "eu.nixbuild.net";
          system = "x86_64-linux";
          maxJobs = 100;
          supportedFeatures = ["benchmark" "big-parallel"];
        }
      ];
    };
  };
}
