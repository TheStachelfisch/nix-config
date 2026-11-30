{
  inputs,
  ...
}:
let
  # Speedup kernel compile times
  crossRpi4 = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.nixos-hardware.nixosModules.raspberry-pi-4
      {
        nixpkgs.buildPlatform = "x86_64-linux";
        nixpkgs.hostPlatform = "aarch64-linux";
      }
    ];
  };
in
{
  flake.modules.nixos.printy =
    {
      pkgs,
      lib,
      ...
    }:
    {
      imports = with inputs.self.modules.nixos; [
        system-server

        networkmanager
        iot-wifi-5g
      ];

      hardware.raspberry-pi = {
        firmware = {
          enable = true;
          uboot.enable = true;
        };
        "4" = {
          apply-overlays-dtmerge.enable = true;
        };
      };

      boot.plymouth = {
        theme = "hexagon_dots";
        themePackages = with pkgs; [
          (adi1090x-plymouth-themes.override {
            selected_themes = [ "hexagon_dots" ];
          })
        ];
      };

      boot.kernelPackages = lib.mkForce crossRpi4.config.boot.kernelPackages;

      networking.firewall.allowedTCPPorts = [
        80
        443
      ];

      networking.networkmanager.wifi.powersave = lib.mkForce false;
      boot.extraModprobeConfig = ''
        options brcmfmac roamoff=1
        options cfg80211 ieee80211_regdom="DE"
      '';
      hardware.firmware = with pkgs; [
        wireless-regdb
      ];

      networking.hostName = "printy";
    };
}
