{ ... }:
{
  flake.modules.nixos.iot-wifi-24g = { config, ... }: {
    networking.networkmanager = {
      ensureProfiles = {
        environmentFiles = [ config.sops.secrets.wireless.path ];
        profiles = {
          home-wifi = {
            connection = {
              id = "$SSID_IOT_24G";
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
              band = "bg";
              mode = "infrastructure";
              ssid = "$SSID_IOT_24G";
            };
            wifi-security = {
              auth-alg = "open";
              key-mgmt = "wpa-psk";
              psk = "$PSK_IOT_24G";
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
