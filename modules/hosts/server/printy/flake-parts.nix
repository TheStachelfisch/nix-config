{
  inputs,
  ...
}:
{
  flake.nixosConfigurations = inputs.self.lib.mkNixos {
    system = "aarch64-linux";
    name = "printy";
    channel = "stable";
  };
}
