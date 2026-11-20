{ ... }:
{
  flake.modules.nixos.printy =
    {
      config,
      ...
    }:
    {
      services.mainsail = {
        enable = true;
        hostName = config.networking.hostName;
        nginx = {
          # useACMEHost = "thestachelfisch.dev";
          kTLS = true;
        };
      };

      # For large gcode files
      services.nginx.clientMaxBodySize = "100m";
    };
}
