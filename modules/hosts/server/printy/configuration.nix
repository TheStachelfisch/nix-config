{
  inputs,
  ...
}:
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
        home-wifi
      ];

      hardware.raspberry-pi = {
        firmware = {
          enable = true;
          uboot.enable = true;
        };
        "4" = {
          fkms-3d.enable = true;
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

      networking.firewall.allowedTCPPorts = [
        80
        443
      ];

      networking.networkmanager.wifi.powersave = lib.mkForce false;

      networking.hostName = "printy";
    };
}
