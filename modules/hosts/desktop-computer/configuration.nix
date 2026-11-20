{
  inputs,
  ...
}:
{
  flake.modules.nixos.nixos-desktop =
    {
      pkgs,
      ...
    }:
    {
      imports = with inputs.self.modules.nixos; [
        system-desktop

        steam
        keyd
        waydroid
        openrgb
        personal-storagebox

        desktop-plasma
      ];

      networking.firewall.allowedTCPPorts = [ 25565 ];
      networking.firewall.allowedUDPPorts = [ 25565 ];

      boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

      services.ollama = {
        enable = true;
        package = pkgs.ollama-vulkan;
      };

      services.open-webui = {
        enable = true;
        openFirewall = true;
        host = "0.0.0.0";
      };

      # TODO: Maybe move into separate module
      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };

      services.udev.extraRules = ''
        # TOPPING Audio USB & WebHID / WebUSB Permissions
        SUBSYSTEM=="usb", ATTR{idVendor}=="152a", MODE="0666", GROUP="users"
        SUBSYSTEM=="rawusb", ATTRS{idVendor}=="152a", MODE="0666", GROUP="users"
        KERNEL=="hidraw*", ATTRS{idVendor}=="152a", MODE="0666", GROUP="users"

        # DJI Mic Mini 2 USB access
        SUBSYSTEM=="usb", ATTRS{idVendor}=="2ca3", ATTRS{idProduct}=="4011", MODE="0666", GROUP="users"
      '';

      networking.hostName = "nixos-desktop";
    };
}
