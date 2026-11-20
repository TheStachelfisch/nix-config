{ ... }:
{
  flake.modules.nixos.printy =
    {
      config,
      pkgs,
      ...
    }:
    {
      services.cage = {
        enable = true;
        user = config.services.moonraker.user;
        extraArguments = [ "-d" ];
        program = "${pkgs.klipperscreen}/bin/KlipperScreen -c /etc/klipperscreen/KlipperScreen.conf -l /var/log/KlipperScreen/KlipperScreen.log";
      };
    };
}
