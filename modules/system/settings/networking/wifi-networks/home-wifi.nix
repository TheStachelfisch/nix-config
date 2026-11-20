{ ... }:
{
  flake.modules.nixos.home-wifi = { config, ... }: {
    networking.networkmanager = {
      ensureProfiles = {
        environmentFiles = [ config.sops.secrets.wireless.path ];
        profiles = {
          home-wifi = {
            connection = {
              id = "$SSID_HOME";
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
              ssid = "$SSID_HOME";
            };
            wifi-security = {
              auth-alg = "open";
              key-mgmt = "wpa-psk";
              psk = "$PSK_HOME";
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
