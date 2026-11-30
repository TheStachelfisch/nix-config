{ inputs, ... }:
{
  flake.modules.nixos.printy =
    {
      lib,
      modulesPath,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
        inputs.nixos-hardware.nixosModules.raspberry-pi-4
      ];

      boot.initrd.availableKernelModules = [ ];
      boot.initrd.kernelModules = [ ];
      boot.kernelModules = [ ];
      boot.extraModulePackages = [ ];

      boot.loader.grub.enable = false;
      boot.loader.generic-extlinux-compatible.enable = true;

      fileSystems."/boot/firmware" = {
        device = "/dev/disk/by-uuid/2178-694E";
        fsType = "vfat";
        options = [ "nofail" ];
      };

      fileSystems."/" = {
        device = "/dev/disk/by-uuid/44444444-4444-4444-8888-888888888888";
        fsType = "ext4";
      };

      zramSwap = {
        enable = true;
        memoryPercent = 50;
      };

      boot.kernel.sysctl = {
        "vm.swappiness" = 150;
        "vm.page-cluster" = 0;
      };

      networking.useDHCP = lib.mkDefault true;
      # networking.interfaces.end0.useDHCP = lib.mkDefault true;
      # networking.interfaces.wlan0.useDHCP = lib.mkDefault true;

      nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
    };
}
