{ ... }:
{
  flake.modules.nixos.printy =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      tmcAutotune = pkgs.fetchFromGitHub {
        owner = "andrewmcgr";
        repo = "klipper_tmc_autotune";
        rev = "f9954b9612b3ede4223539df6707cf6e19337475";
        hash = "sha256-s6KzgodxVG6JEZOXpzSB/0YU/GQk+j4oOmPtlfNbPu4=";
      };
    in
    {
      services.klipper = {
        enable = true;
        package =
          (pkgs.unstable-small.klipper.override {
            extraPythonPackages = ps: [
              (pkgs.local.cartographer3d-plugin.override { python3Packages = ps; })
            ];
          }).overrideAttrs
            (oldAttrs: {
              postInstall = (oldAttrs.postInstall or "") + ''
                cp ${tmcAutotune}/*.{py,cfg} $out/lib/klipper/extras/
                echo "from cartographer.extra import *" > $out/lib/klipper/extras/cartographer.py
              '';
            });
        mutableConfig = true;
        configFile = ./configs/printer.cfg;
        configDir = config.services.moonraker.stateDir + "/config";
        user = config.services.moonraker.user;
        group = config.services.moonraker.group;

        # Used only for completeness of the config
        firmwares = {
          btt-octopus = {
            enable = false;
            configFile = ./configs/btt-octopus-firmware.cfg;
          };

          btt-sb2209-rp2040 = {
            enable = false;
            configFile = ./configs/btt-sb2209-rp2040-firmware.cfg;
          };
        };
      };

      systemd.network = {
        enable = lib.mkForce true;
        wait-online.enable = false;
        networks."can" = {
          networkConfig = {
            Description = "Default CANBus network";
          };
          linkConfig = {
            RequiredForOnline = "no";
            Unmanaged = "yes";
          };
          matchConfig = {
            Name = "can*";
          };
          extraConfig = /* ini */ ''
            [CAN]
            BitRate=1M
          '';
        };
      };

      systemd.services."setup-can0" = {
        description = "Configure can0 interface";
        after = [ "network-pre.target" ];
        wants = [ "network-pre.target" ];
        wantedBy = [ "multi-user.target" ];

        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
          ExecStart = [
            "${pkgs.iproute2}/bin/ip link set can0 up type can bitrate 1000000"
          ];
          ExecStop = "${pkgs.iproute2}/bin/ip link set can0 down";
        };
      };

      services.udev.extraRules = /* udev */ ''
        SUBSYSTEM=="net", ACTION=="change|add", KERNEL=="can*"  ATTR{tx_queue_len}="128"
      '';
    };
}
