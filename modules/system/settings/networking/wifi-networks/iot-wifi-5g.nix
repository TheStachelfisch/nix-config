{ ... }:
{
  flake.modules.nixos.iot-wifi-5g = { config, ... }: {
    networking.networkmanager = {
      ensureProfiles = {
        environmentFiles = [ config.sops.secrets.wireless.path ];
        profiles = {
          home-wifi = {
            connection = {
              id = "$SSID_IOT_5G";
              type = "wifi";
            };
            ipv4 = {
              method = "auto";
            };
            ipv6 = {
              addr-gen-mode = "default";
              method = "auto";
            };
            wifi = {
              mode = "infrastructure";
              ssid = "$SSID_IOT_5G";
            };
            wifi-security = {
              auth-alg = "open";
              key-mgmt = "wpa-psk";
              psk = "$PSK_IOT_5G";
            };
          };
        };
      };
    };

    sops.secrets.wireless = {
      neededForUsers = true;
    };
  };
}
