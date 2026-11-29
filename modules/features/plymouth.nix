{moduleWithSystem, ...}: {
  flake-file.inputs.plymouth-themes.url = "github:DanielTallon/nix-packages";

  flake.modules.nixos.plymouth = moduleWithSystem ({inputs', ...}: {...}: {
    boot = {
      plymouth = {
        enable = true;
        theme = "nixos-chase";
        themePackages = [inputs'.plymouth-themes.packages.plymouth-nixos-chase];
      };

      consoleLogLevel = 0;
      kernelParams = [
        "quiet"
        "rd.udev.log_level=3"
        "rd.systemd.show_status=auto"
      ];

      loader.timeout = 1;
    };

    systemd.services = {
      systemd-udev-settle.enable = false;
      NetworkManager-wait-online.enable = false;
    };
  });
}
