{ ... }:
{
  flake.modules.nixos.printy =
    {
      ...
    }:
    {
      services.moonraker = {
        enable = true;
        analysis.enable = true;
        allowSystemControl = true;
        settings = {
          authorization = {
            trusted_clients = [
              "100.64.0.0/10"
              "10.0.0.0/24"
              "localhost"
            ];
          };
          octoprint_compat = { };
          file_manager = { };
          machine = {
            validate_service = false;
          };
          # "power printer" = {
          #   type = "homeassistant";
          #   on_when_job_queued = true;
          #   locked_while_printing = true;
          #   bound_services = "klipper";
          #   address = "homeassistant.thestachelfisch.dev";
          #   protocol = "https";
          #   port = "443";
          #   token = "\{secrets.homeassistant.token\}";
          #   device = "switch.voron_3d_drucker";
          # };
        };
      };
    };
}
